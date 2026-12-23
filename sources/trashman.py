# Copyright 2026 Paul Maddern (paul@arcadegeek.co.uk)
"""HtmlWriter for Trashman.

Pictures of the streets, title-case headers on the game index, and working links
between the hexadecimal and decimal versions of the "Source Code Remnants" page.
"""

from skoolkit.graphics import Frame, Udg
from skoolkit.skoolhtml import HtmlWriter, T_LAYOUT


class TrashmanHtmlWriter(HtmlWriter):
    """Draw the streets by running the game's own code, and fix up some pages."""

    STREETS = 7
    LEVELS = 0xB073
    NAME = 0x10
    PLAYER_ONE_LEVEL = 0xAB81
    HOUSE_COUNT = 0xC27A
    TILES = 0x7080
    ATTRIBUTES = 0x7840
    FONT = 0xE417
    STACK = 0x7FE1
    COLUMNS = 32
    VIEW_ROWS = 20
    # Each view has four rows of the next houses, twelve rows of the current
    # houses, then four rows of the previous houses.
    HOUSE_ROWS = 12
    EDGE_ROWS = 4
    MAP_GAP = 4
    MAP_TITLE_ROWS = 3
    MAP_TITLE = 0x47

    def init(self):
        self.streets = {}

    def init_page(self, skoolkit, game):
        # SkoolKit's tools/publish.py sets 'Path', but it only converts the
        # address in the file name for the pages of the main disassembly.
        HtmlWriter.init_page(self, skoolkit, game)
        if 'Path' in skoolkit and skoolkit['page_id'].startswith('sourcecode-Asm'):
            folder, name = skoolkit['Path'].rsplit('/', 1)
            address = name[:-len('.html')]
            if game['alt_base'] == 'decimal':
                address = str(int(address, 16))
            else:
                address = '{:04X}'.format(int(address))
            skoolkit['Path'] = '{}/{}.html'.format(folder, address)

    def format_template(self, name, fields):
        if name == T_LAYOUT and self._get_page_id() == 'GameIndex':
            for section in fields['sections']:
                if section['header'] == 'Other code':
                    section['header'] = 'Other Code'
        return HtmlWriter.format_template(self, name, fields)

    def _run(self, start, stop):
        self.expand('#SIM(start=%d,stop=%d,sp=%d,ix=$C36E)'
                    % (start, stop, self.STACK), '')

    def _view(self):
        """Read the street view which the game has built at $7080."""
        rows = []
        for y in range(self.VIEW_ROWS):
            row = []
            for x in range(self.COLUMNS):
                tile = self.TILES + (y * self.COLUMNS + x) * 2
                # Bit 7 of the address is only used to protect a tile.
                address = (self.snapshot[tile]
                           + (self.snapshot[tile + 1] | 0x80) * 256)
                attr = self.snapshot[self.ATTRIBUTES + y * self.COLUMNS + x]
                row.append(Udg(attr & 0x7F,
                               self.snapshot[address:address + 8]))
            rows.append(row)
        return rows

    def _street(self, number):
        """The rows of a street (from 1), with its start at the bottom."""
        if number not in self.streets:
            self.push_snapshot()
            self._run(0xA97A, 0xA99E)
            self.snapshot[self.PLAYER_ONE_LEVEL] = (number - 1) * 2
            self._run(0xA944, 0xA979)
            # Both of these stop after adding the bins and the parked cars, but
            # before adding anything which moves.
            self._run(0xB0A1, 0xB60C)
            views = [self._view()]
            for _ in range(self.snapshot[self.HOUSE_COUNT] // 2 - 1):
                self._run(0xB591, 0xB60C)
                views.append(self._view())
            self.pop_snapshot()
            end = self.EDGE_ROWS + self.HOUSE_ROWS
            rows = views[-1][:self.EDGE_ROWS]
            for view in reversed(views):
                rows += view[self.EDGE_ROWS:end]
            self.streets[number] = rows + views[0][end:]
        return self.streets[number]

    def _street_name(self, number):
        entry = self.LEVELS + (number - 1) * 2
        address = (self.snapshot[entry] + self.snapshot[entry + 1] * 256
                   + self.NAME)
        name = ''
        while self.snapshot[address] < 0x80:
            name += chr(self.snapshot[address])
            address += 1
        return name.strip()

    def _title(self, text):
        """A row of text in the game's font, as wide as a street."""
        row = []
        for char in text.center(self.COLUMNS):
            address = self.FONT + (ord(char) - 32) * 8
            row.append(Udg(self.MAP_TITLE,
                           self.snapshot[address:address + 8], [255] * 8))
        return row

    def _blank(self, width):
        """See-through tiles, as black ones look like part of the road."""
        return [Udg(self.MAP_TITLE, [0] * 8, [255] * 8) for _ in range(width)]

    def draw_street(self, cwd, number):
        """#CALL(draw_street(number)) - draw a street (from 1)."""
        return self.handle_image(
            Frame(self._street(number), 2),
            '{ImagePath}/locations/street-%d' % number, cwd,
            self._street_name(number))

    def draw_street_map(self, cwd):
        """#CALL(draw_street_map()) - draw all of the streets side by side."""
        streets = [self._street(n) for n in range(1, self.STREETS + 1)]
        height = max(len(s) for s in streets) + self.MAP_TITLE_ROWS
        udgs = [[] for _ in range(height)]
        for number, street in enumerate(streets, 1):
            top = height - len(street)
            for y, row in enumerate(udgs):
                if number > 1:
                    row += self._blank(self.MAP_GAP)
                if y >= top:
                    row += street[y - top]
                elif y == top - 2:
                    row += self._title(self._street_name(number))
                else:
                    row += self._blank(self.COLUMNS)
        return self.handle_image(Frame(udgs, mask=1, alpha=0),
                                 '{ImagePath}/street-map', cwd,
                                 'Map of the streets')
