#!/usr/bin/env python3
# Copyright 2027 Paul Maddern (paul@arcadegeek.co.uk)
import sys
import os
import argparse
import re
from collections import OrderedDict

try:
    from skoolkit.snapshot import get_snapshot
    from skoolkit import tap2sna
except ImportError:
    SKOOLKIT_HOME = os.environ.get('SKOOLKIT_HOME')
    if not SKOOLKIT_HOME:
        sys.stderr.write('SKOOLKIT_HOME is not set; aborting\n')
        sys.exit(1)
    if not os.path.isdir(SKOOLKIT_HOME):
        sys.stderr.write('SKOOLKIT_HOME={}; directory not found\n'.format(SKOOLKIT_HOME))
        sys.exit(1)
    sys.path.insert(0, SKOOLKIT_HOME)
    from skoolkit.snapshot import get_snapshot
    from skoolkit import tap2sna

TRASHMAN_HOME = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BUILD_DIR = '{}/sources'.format(TRASHMAN_HOME)
TRASHMAN_Z80 = '{}/Trashman.z80'.format(TRASHMAN_HOME)

LEVELS = 0xB073
LEVEL_COUNT = 7
TRASHMAN_ATTRIBUTES = 0x10A
HOUSES = 0x11D
HOUSE_LENGTH = 12
FONT = 0xE417

# The levels are all laid out in the same way. Each <xxx> is an offset from the
# start of the level, in hex.
LEVEL = """\
b <000> Data: Level {number}
@ <000> label=Data_Level{word}
D <000> "{name}". This is copied to #R$C270 when the street starts.
W <000>,$02 Number of bins: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$100).
  <002>,$02 Time available.
W <004>,$02 Points for each bin.
  <006>,$01 Street scroll position.
W <007>,$02 Current street section.
  <009>,$01 Street end.
  <00A>,$01 Number of houses.
W <00B>,$02 Dustcart waiting time.
W <00D>,$02 Dustcart wait counter.
  <00F>,$01 First stop for the dustcart.
T <010>,$0E,$0D:$01 Street name:
. #FONT$E417,attr=$30,chars=0({text})({image})
  <01E>,$02,$01 Trashman's movement delay.
  <020>,$03,$01 Slowdown and drunk counters.
N <023> #MAP((#PC-<023>)/$0D)(Car,4:Dustcart,5:Bike,6:Bike) (see #R$C293).
  <023>,$01 Position: #ROW(#PC).
W <024>,$02 Screen buffer address (column #N(#PEEK(#PC)&$1F)).
  <026>,$01 Visible height: #N(#PEEK(#PC)).
  <027>,$01 Width: #N(#PEEK(#PC)).
W <028>,$02 Attribute buffer address (column #N(#PEEK(#PC)&$1F)).
  <02A>,$01 Moving #IF(#PEEK(#PC)&$80)(down,up), pixel offset
. #N(#PEEK(#PC)&$07).
  <02B>,$01 Speed: #N(#PEEK(#PC)).
W <02C>,$02 #R(#PEEK(#PC)+#PEEK(#PC+$01)*$100):
. #OBJECT(#PC)
  <02E>,$01 Off the top of the screen from row #N(#PEEK(#PC)).
  <02F>,$01 Full height: #N(#PEEK(#PC)).
L <023>,$0D,$07
N <07E> Parked car #N((#PC-<07E>)/$0D+$01) (see #R$C2EE).
  <07E>,$01 Position: #ROW(#PC).
W <07F>,$02 Screen buffer address (column #N(#PEEK(#PC)&$1F)).
  <081>,$01 Visible height: #N(#PEEK(#PC)).
  <082>,$01 Width: #N(#PEEK(#PC)).
W <083>,$02 Attribute buffer address (column #N(#PEEK(#PC)&$1F)).
  <085>,$01 Direction and pixel offset (not used).
  <086>,$01 Speed (not used).
W <087>,$02 #R(#PEEK(#PC)+#PEEK(#PC+$01)*$100):
. #OBJECT(#PC)
  <089>,$01 Off the top of the screen from row #N(#PEEK(#PC)).
  <08A>,$01 Full height: #N(#PEEK(#PC)).
L <07E>,$0D,$08
N <0E6> The dog's previous drawing data (see #R$C356).
  <0E6>,$01 Row: #N(#PEEK(#PC)).
W <0E7>,$02 Screen buffer address.
  <0E9>,$01 Height of the sprite: #N(#PEEK(#PC)).
  <0EA>,$01 Width of the sprite: #N(#PEEK(#PC)).
W <0EB>,$02 Attribute buffer address.
N <0ED> The dog's current data (see #R$C35D). #R$B677 replaces the row, the
. position and the flags when the street is first drawn.
  <0ED>,$01 Row: #N(#PEEK(#PC)).
W <0EE>,$02 Screen buffer address.
  <0F0>,$01 Height of the sprite: #N(#PEEK(#PC)).
  <0F1>,$01 Width of the sprite: #N(#PEEK(#PC)).
W <0F2>,$02 Attribute buffer address.
W <0F4>,$02 #R$C935: #SPRITE($C935,$02,$02)(dog-right)
W <0F6>,$02 Position: #POSITION(#PC).
  <0F8>,$01 Colour: #INK(#PEEK(#PC)).
  <0F9>,$01 Direction and flags: facing right.
W <0FA>,$02 Animation table: #R$C555.
  <0FC>,$01 Length of each column of the sprite: #N(#PEEK(#PC)) bytes.
  <0FD>,$01 Flags: none.
N <0FE> Trashman's previous drawing data (see #R$C36E).
  <0FE>,$01 Row: #N(#PEEK(#PC)).
W <0FF>,$02 Screen buffer address.
  <101>,$01 Height of the sprite: #N(#PEEK(#PC)).
  <102>,$01 Width of the sprite: #N(#PEEK(#PC)).
W <103>,$02 Attribute buffer address.
N <105> Trashman's current data (see #R$C375). #R$B8A6 works out the sprite and
. the two buffer addresses again before he's drawn{drawn_note}
  <105>,$01 Row: #N(#PEEK(#PC)).
W <106>,$02 Screen buffer address.
  <108>,$01 Height of the sprite: #N(#PEEK(#PC)).
  <109>,$01 Width of the sprite: #N(#PEEK(#PC)).
W <10A>,$02 Attribute buffer address.{address_note}
W <10C>,$02 #R$C6A5: #SPRITE($C6A5,$01,$02)(trashman-up)
W <10E>,$02 Position: #POSITION(#PC).
  <110>,$01 Colour: #INK(#PEEK(#PC)).
  <111>,$01 Direction and flags: facing up, not carrying a bin.
W <112>,$02 Animation table: #R$C495.
  <114>,$01 Length of each column of the sprite: #N(#PEEK(#PC)) bytes.
  <115>,$01 Flags: none.
  <116>,$01 More flags (see #R$C386): none.
N <117> The rest of the counters and flags (see #R$C387 onwards).
  <117>,$01 Dog movement delay.
  <118>,$01 Message timer.
  <119>,$01 Offer flags.
W <11A>,$02 Offer pointer.
  <11C>,$01 Traffic wrap position.
N <11D> The houses along the street (see #R$C38D).{houses_note}
W <11D>,$02 Picture: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$100).
W <11F>,$02 Bin: #POSITION(#PC).
W <121>,$02 Bin tile: #BIN(#PC)
W <123>,$02 Gate: #POSITION(#PC).
  <125>,$01 Row of the gap for the dog: #N(#PEEK(#PC)&$1F).
  <126>,$01 Flags:
. #MAP(#PEEK(#PC))(unknown,0:none,32:there's a dog,192:no bin to collect).
W <127>,$02 Front door: #POSITION(#PC).
L <11D>,$0C,${houses:02X},$02{spare}
"""

LEVEL_WORDS = ('One', 'Two', 'Three', 'Four', 'Five', 'Six', 'Seven')

# Mistakes in the original game, which are described along with the houses.
HOUSE_NOTES = {
    5: """ The front door of the last
. one isn't a real position, but only the bottom of this house is ever on the
. screen.""",
    7: """ The second one has a mistake
. in the original game: the address of its bin tile is #N$C848 when it should be
. #N($8C48), so this points into the middle of #R$C595. It never shows, as only
. the top of this house can be seen at the start of the street."""
}

# The title, label and image name for each message.
MESSAGES = {
    0xCD3E: ('One for the road?',
             'OneForTheRoad', 'one-for-the-road'),
    0xCD56: ("You're supposed to empty the bin",
             'SupposedToEmptyTheBin', 'empty-the-bin'),
    0xCD86: ('Come in for a quick pint',
             'QuickPint', 'quick-pint'),
    0xCDA6: ("Well, milk's better for you",
             'BetterForYou', 'milk'),
    0xCDC3: ("Fancy a swift 'arf?",
             'SwiftArf', 'swift-arf'),
    0xCDDD: ('Last time I saw Trashman',
             'LastTimeISawTrashman', 'saw-trashman'),
    0xCE17: ("Hic! *%&#'@ Hic!",
             'HicHic', 'hic'),
    0xCE28: ('Would you like a Quick Byte?',
             'QuickByte', 'quick-byte'),
    0xCE4E: ('Good grief!',
             'GoodGrief', 'good-grief'),
    0xCE67: ("Come here, I've got something for you",
             'GotSomethingForYou', 'got-something'),
    0xCE96: ("I didn't mean you to eat it",
             'DidntMeanYouToEatIt', 'eat-it'),
    0xCEB3: ("Trashman. Try today's special",
             'TodaysSpecial', 'todays-special'),
    0xCEEB: ('But some like fried egg floating in a sea of grease',
             'FriedEgg', 'fried-egg'),
    0xCF1F: ('Wolfing that lot down like that will slow you down',
             'WolfingThatLotDown', 'wolfing'),
    0xCF59: ("Help! My pet llama's running amok upstairs",
             'LlamaRunningAmok', 'llama'),
    0xCF8D: ('That was an awesome experience',
             'AwesomeExperience', 'awesome-experience'),
    0xCFAD: ('Want a tip?',
             'WantATip', 'tip'),
    0xCFBE: ('Keep off the grass',
             'KeepOffTheGrass', 'keep-off-the-grass'),
    0xCFF9: ('Want a quick game of Scrabble?',
             'GameOfScrabble', 'scrabble'),
    0xD01F: ('O.K. I give in. TRASHMAN is a proper name',
             'ProperName', 'give-in'),
    0xD04C: ('Could you look at my T.V.?',
             'LookAtMyTV', 'tv'),
    0xD06C: ('I meant mend it, not watch it',
             'MeantMendIt', 'mend-it'),
    0xD08B: ('Take this thing away. My son is obsessed with it',
             'TakeThisThingAway', 'take-away'),
    0xD0C2: ("No one will ever believe I've picked up a Spectrum",
             'PickedUpASpectrum', 'believe'),
    0xD0F8: ("D'you want a quick game of Space Invaders?",
             'GameOfSpaceInvaders', 'quick-game'),
    0xD127: ('Get out! Zapping the cat is not part of the game',
             'ZappingTheCat', 'get-out'),
    0xD159: ("Can you help with an anagram? It's I, ENIGMA",
             'HelpWithAnAnagram', 'anagram'),
    0xD18F: ("I'm no good at anagrams. I can't even imagine the answer",
             'NoGoodAtAnagrams', 'no-good-anagrams'),
    0xD1C8: ('Could you have a look at my COMMODORE 64?',
             'LookAtMyCommodore64', 'look-at-my'),
    0xD1FB: ('Sorry, but I think the elephant got there first',
             'ElephantGotThereFirst', 'elephant'),
    0xD22C: ('Do you want a copy of 3D Monster Maze?',
             'CopyOf3DMonsterMaze', 'monster'),
    0xD257: ('What on earth did you expect? An original!',
             'ExpectAnOriginal', 'earth'),
    0xD284: ('Come and see our new puppy',
             'NewPuppy', 'puppy'),
    0xD2A9: ('We had our old dog put down when the last Trashman bit him',
             'OldDogPutDown', 'put-down'),
    0xD2E4: ("Do you think I'm a megalomaniac?",
             'Megalomaniac', 'megalomaniac'),
    0xD309: ("Just give me a ZX81, and I'll control the world",
             'ControlTheWorld', 'zx81'),
    0xD33C: ('Do you want to play some games on my Spectrum?',
             'PlayGamesOnMySpectrum', 'play-games'),
    0xD371: ('That game was Virgin on the impossible !!!!',
             'VirginOnTheImpossible', 'virgin'),
    0xD3A1: ('Have you seen that delinquent son of mine?',
             'DelinquentSon', 'delinquent'),
    0xD3D3: ("Yes,you're right. You could call him a Maniac Minor",
             'ManiacMinor', 'right'),
    0xD407: ('Come and look at my Spectrum with 4 megabyte memory',
             'FourMegabyteMemory', 'spectrum'),
    0xD444: ("Only trouble is, I've forgotten what I wanted it for",
             'ForgottenWhatFor', 'forgotten'),
    0xD47A: ('Help!! The curtains are on fire!',
             'CurtainsOnFire', 'curtains'),
    0xD49F: ('A tongue of flame came out of my Dragon',
             'TongueOfFlame', 'tongue'),
    0xD4C7: ("Oh dear, what shall I do? My husband's been taken away",
             'HusbandTakenAway', 'shall-i-do'),
    0xD506: ('He was a Schizoid',
             'Schizoid', 'schizoid'),
    0xD519: ('Do you want a tip?',
             'DoYouWantATip', 'want-tip'),
    0xD531: ("That's got Trashman worried. I'm his tax inspector",
             'TaxInspector', 'worried'),
    0xD564: ('Give us a hand mate',
             'GiveUsAHand', 'hand'),
    0xD57E: ('That was NOT funny. Applauding while everything collapsed',
             'NotFunny', 'not-funny'),
    0xD5BA: ('Please help find my little doggy woggy',
             'LittleDoggyWoggy', 'doggy'),
    0xD5E6: ("You've been a great help. At least I know where he's been",
             'GreatHelp', 'great-help'),
    0xD624: ('Are you the chimney sweep?',
             'ChimneySweep', 'chimney-sweep'),
    0xD644: ('Sorry, but you must admit you do have the same complexion',
             'SameComplexion', 'admit'),
    0xD67E: ('Hallo Trashman. Your move this week, I think?',
             'YourMoveThisWeek', 'hallo'),
    0xD6B2: ('You know, it might be quicker playing chess with a computer',
             'ChessWithAComputer', 'quicker'),
    0xD6F1: ('Come and see the computer my Auntie gave me',
             'ComputerFromAuntie', 'computer'),
    0xD726: ('Oh good! I thought I might need a licence for it',
             'NeedALicence', 'oh-good'),
    0xD758: ('Hey, Bilbo, help me solve this adventure',
             'SolveThisAdventure', 'bilbo'),
    0xD789: ("You're no help. HOPPIT!",
             'NoHelp', 'no-help'),
    0xD7A1: ("Help me! Sophie's drowning. Can you revive her?",
             'SophiesDrowning', 'drowning'),
    0xD7D6: ("If you hadn't laughed, the gold-fish might still be alive",
             'GoldFishStillAlive', 'laughed'),
}


class Trashman:
    def __init__(self, snapshot):
        self.snapshot = snapshot

    def address(self, addr):
        return self.snapshot[addr] + self.snapshot[addr + 0x01] * 0x100

    def get_levels(self):
        starts = [self.address(LEVELS + i * 2) for i in range(LEVEL_COUNT)]
        starts.append(FONT)
        blocks = []
        for number, (start, end) in enumerate(zip(starts, starts[1:]), 1):
            houses, spare = divmod(end - start - HOUSES, HOUSE_LENGTH)
            name = ''.join(chr(b) for b in self.snapshot[start + 16:start + 29])
            fields = {
                'number': number,
                'word': LEVEL_WORDS[number - 1],
                'name': name.strip(),
                'text': name,
                'image': name.strip().lower().replace(' ', '-'),
                'drawn_note': '.',
                'address_note': '',
                'houses': houses,
                'houses_note': HOUSE_NOTES.get(number, ''),
                'spare': ''
            }
            address = self.address(start + TRASHMAN_ATTRIBUTES)
            if not 0x5800 <= address < 0x5B00:
                # Bits 3-4 of the high byte are the screen third.
                attributes = (0x5800 + (address // 0x800 % 4) * 0x100
                              + address % 0x100)
                fields['drawn_note'] = ", so the mistake doesn't\n. matter."
                fields['address_note'] = (
                    '\n. #N${:04X} (screen buffer) is a mistake, and should be'
                    '\n. #N${:04X} (attribute buffer).'.format(
                        address, attributes)
                )
            if spare:
                fields['spare'] = '\n  ${:04X},${:02X} Unused.'.format(
                    end - spare, spare)
            blocks.append(re.sub(
                '<([0-9A-F]{3})>',
                lambda m: '${:04X}'.format(start + int(m.group(1), 16)),
                LEVEL.format(**fields)))
        return '\n'.join(blocks)

    def get_bonus(self):
        lines = []
        addr = 0xCD3E
        while addr <= 0xD810:
            start = addr
            while self.snapshot[addr] != 0x80:
                addr += 0x01
            text = ''.join(chr(b) for b in self.snapshot[start:addr])
            addr += 0x01
            title, label, image = MESSAGES[start]
            rows = [text[i:i + 0x20] for i in range(0, len(text), 0x20)]
            lengths = ','.join('${:02X}'.format(len(row)) for row in rows)
            lines.append('t ${:04X} Messaging: {}'.format(start, title))
            lines.append('@ ${:04X} label=Messaging_{}'.format(start, label))
            prefix = '  ${:04X},${:02X},{}:$01 '.format(
                start, addr - start, lengths)
            font = '#FONT$E417,attr=$30,chars=0({})({})'
            if len(rows) == 1:
                lines.append(prefix + font.format(text, image))
            else:
                lines.append(prefix + '#TABLE(default)')
                for i, row in enumerate(rows, 1):
                    name = '{}-{}'.format(image, i)
                    lines.append('. {{ {} }}'.format(font.format(row, name)))
                lines.append('. TABLE#')
            lines.append('')
        return '\n'.join(lines)


def run(subcommand):
    if not os.path.isdir(BUILD_DIR):
        os.mkdir(BUILD_DIR)
    if not os.path.isfile(TRASHMAN_Z80):
        tap2sna.main(('-d', TRASHMAN_HOME, '@{}/trashman.t2s'.format(TRASHMAN_HOME)))
    trashman = Trashman(get_snapshot(TRASHMAN_Z80))
    ctlfile = '{}/{}.ctl'.format(BUILD_DIR, subcommand)
    with open(ctlfile, 'wt') as f:
        f.write(getattr(trashman, methods[subcommand][0])())


###############################################################################
# Begin
###############################################################################
methods = OrderedDict((
    ('bonus', ('get_bonus', 'Bonus Messaging (52542-55312)')),
    ('levels', ('get_levels', 'Level data (55315-58390)')),
))
subcommands = '\n'.join('  {} - {}'.format(k, v[1]) for k, v in methods.items())
parser = argparse.ArgumentParser(
    usage='%(prog)s SUBCOMMAND',
    description="Produce a ctl file snippet for \"Trashman\". SUBCOMMAND must be one of:\n\n{}".format(
        subcommands),
    formatter_class=argparse.RawTextHelpFormatter,
    add_help=False
)
parser.add_argument('subcommand', help=argparse.SUPPRESS, nargs='?')
namespace, unknown_args = parser.parse_known_args()
if unknown_args or namespace.subcommand not in methods:
    parser.exit(2, parser.format_help())
run(namespace.subcommand)
