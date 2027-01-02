; Copyright New Generation Software 1984, 2027 ArcadeGeek LTD.
; Label naming is loosely based on Action_ActionName_SubAction e.g.
; Print_HighScore_Loop.

> $4000 @start
> $4000 @org=$4000
> $4000 @set-handle-unsupported-macros=1
> $4000 @expand=#DEF(#POKE()(anchor,text) #LINK(Pokes#$anchor)($text))
> $4000 @expand=#DEF(#COLOUR(id)#LET(ink=$id&$07)#IF({ink}>=$00)(INK:#MAP({ink})(UNKNOWN,$00:BLACK,$01:BLUE,$02:RED,$03:MAGENTA,$04:GREEN,$05:CYAN,$06:YELLOW,$07:WHITE)), #LET(paper=$id>>$03&$07)#IF({paper}>=$00)(PAPER:#MAP({paper})(UNKNOWN,$00:BLACK,$01:BLUE,$02:RED,$03:MAGENTA,$04:GREEN,$05:CYAN,$06:YELLOW,$07:WHITE))#LET(bright=$id&$40)#IF({bright}>$00)( (BRIGHT))#LET(flash=$id&$80)#IF({flash}>$00)( (FLASH: ON)))
> $4000 @expand=#DEF1(#SKOOLKID(addr,anchor=0)(name)#HTML(<a rel="noopener nofollow" href="https://skoolkit.ca/disassemblies/rom/#IF({{mode[base]}}==16)(hex/)asm/#IF({{mode[base]}}==16)(#EVAL({addr},16,4),#EVAL({addr})).html#IF({anchor})(#CHR(35)#IF({{mode[base]}}==16)(#EVAL({anchor},16,4),#EVAL({anchor})))">){name}#HTML(</a>))
> $4000 @expand=#DEF(#SPRITE(addr,w,h)(name)#UDGARRAY#($w,attr=$07,scale=$04,step=$02,mask=$02(#FOR($00,$h-$01)//r/#EVAL($addr+$01+r*$10)-#EVAL($addr+$01+r*$10+($w-$01)*$h*$10)-#EVAL($h*$10):#EVAL($addr+r*$10)-#EVAL($addr+r*$10+($w-$01)*$h*$10)-#EVAL($h*$10)/;//)($name)))
> $4000 @expand=#DEF(#PICTURE(addr,w,h)(name)#UDGARRAY#($w(#FOR($00,$w*$h-$01)//n/#EVAL(#PEEK($addr+n*$02)+#PEEK($addr+n*$02+$01)*$100),#EVAL(#PEEK($addr+$w*$h*$02+n)&$7F)/;//)($name)))
> $4000 @expand=#DEF(#INK(id)#LET(bright=$id&$40)#LET(flash=$id&$80)#LET(ink=$id&$07)#IF({ink}>=$00)(#MAP({ink})(UNKNOWN,$00:BLACK,$01:BLUE,$02:RED,$03:MAGENTA,$04:GREEN,$05:CYAN,$06:YELLOW,$07:WHITE))#IF({bright}>$00)( (BRIGHT))#IF({flash}>$00)( (FLASH: ON)))
> $4000 @expand=#DEF(#POSITION(addr)#LET(pos=#PEEK($addr)+#PEEK($addr+$01)*$100-$7840)#IF({pos}>=$00)//column #N({pos}&$1F), row #N({pos}>>$05)/none//)
> $4000 @expand=#DEF(#ROW(addr)#LET(row=#PEEK($addr))#IF({row}<$80)//row #N({row})/#N($100-{row}) rows below the playarea//)
> $4000 @expand=#DEF(#OBJECT(addr)#PICTURE(#EVAL(#PEEK($addr)+#PEEK($addr+$01)*$100),#EVAL(#PEEK($addr-$05)),#EVAL(#PEEK($addr+$03)))(object-#EVAL(#PEEK($addr)+#PEEK($addr+$01)*$100)))
> $4000 @expand=#DEF(#BIN(addr)#LET(bin=#PEEK($addr)+#PEEK($addr+$01)*$100)#IF({bin}==$00)(none)#IF({bin}>$00&&{bin}<$9000)(#R(#PEEK($addr)+#PEEK($addr+$01)*$100): )#IF({bin}>$00)(#UDG({bin})))
b $4000 Loading Screen
@ $4000 label=Loading
D $4000 The picture which is shown while the game loads.
N $4000 #UDGTABLE
. { =h Trashman Loading Screen }
. { #SCR$02(loading) }
. UDGTABLE#
  $4000,$1800,$20 Pixels.
  $5800,$0300,$20 Attributes.

i $5B00

u $5CF0
@ $5CF0 org=$5CF0
D $5CF0 What's left of the BASIC loader, along with a tape header for
. "TRASHMAN", which is #R$E840. The game doesn't use any of this.
B $5CF0,$A1,$10
S $5D91,$12EF

b $7080 Shadow Buffer: Tile Addresses
@ $7080 label=ShadowBuffer_Tiles
D $7080 The view of the street is put together here before it's drawn. There are
. #N$14 rows of #N$20 tiles, and each one is the address of its graphics.
  $7080,$0500,$40

u $7580
S $7580,$02C0

b $7840 Shadow Buffer: Attributes
@ $7840 label=ShadowBuffer_Attributes
D $7840 The attributes to go with #R$7080. Everything which moves around the
. street uses an address in here as its position.
  $7840,$0280,$20

b $7AC0 Stack Space
@ $7AC0 label=Stack_Space
D $7AC0 The stack starts at #R$7FF3 and grows down from there. The rest of this
. is blank.
S $7AC0,$052D
N $7FED These are left over from loading the game (see #R$E840). The first two
. are return addresses inside of the loader.
W $7FED,$04,$02
N $7FF1 The first two bytes of the game's own data. The loader finishes with the
. stack pointing here, so when it returns it starts the game.
W $7FF1,$02 #R(#PEEK(#PC)+#PEEK(#PC+$01)*$100).
S $7FF3,$0D

b $8000 Graphics: House Tiles
@ $8000 label=Graphics_HouseTiles
D $8000 The tiles which make up the pictures of the houses, starting with
. #R$8868.
  $8000,$08 #UDG(#PC)
L $8000,$08,$80

b $8400 Graphics: Mirrored House Tiles
@ $8400 label=Graphics_MirroredHouseTiles
D $8400 These match the tiles at #R$8000, and most of them are the same but
. flipped from left to right. #R$B2A4 swaps to these for the houses on the right
. side of the street.
  $8400,$08 #UDG(#PC)
L $8400,$08,$80

b $8800 Graphics: Householders
@ $8800 label=Graphics_Householders
D $8800 A householder standing at an open front door is #N$0800 bytes further on
. than the closed door which it replaces, and is two tiles high.
  $8800,$08 #UDG(#PC)
L $8800,$08,$08
  $8840,$08 #UDG(#PC)

b $8848 Graphics: Bins
@ $8848 label=Graphics_Bin_PathBottomEdge
D $8848 The bins for the left side of the street. Each one is a tile of the
. path with a bin on it, and is #N$0800 bytes further on than the plain version
. of the same tile. #R$BA37 and #R$BA58 swap between the two when Trashman takes
. a bin or puts it back.
  $8848,$08 On the bottom edge of a path: #UDG(#PC)
@ $8850 label=Graphics_Bin_Path
  $8850,$08 In the middle of a path: #UDG(#PC)
@ $8858 label=Graphics_Bin_PathSide
  $8858,$08 On the right edge of a path (not used): #UDG(#PC)
@ $8860 label=Graphics_Bin_PathCorner
  $8860,$08 In the bottom right corner of a path (not used): #UDG(#PC)

b $8868 Graphics: Long House
@ $8868 label=Graphics_LongHouse
D $8868 A house with two roofs, one behind the other.
N $8868 #PICTURE($8868,$10,$0C)(long-house)
W $8868,$0180,$20 Tile addresses.
  $89E8,$C0,$10 Attributes.
W $8AA8,$02 Offers: #R$CCDE.

u $8AAA
S $8AAA,$0156

b $8C00 Graphics: Mirrored Householders
@ $8C00 label=Graphics_MirroredHouseholders
D $8C00 These match the tiles at #R$8800, for the right side of the street.
  $8C00,$08 #UDG(#PC)
L $8C00,$08,$09

b $8C48 Graphics: Mirrored Bins
@ $8C48 label=Graphics_MirroredBin_PathBottomEdge
D $8C48 These match the tiles at #R$8848, for the right side of the street.
  $8C48,$08 On the bottom edge of a path: #UDG(#PC)
@ $8C50 label=Graphics_MirroredBin_Path
  $8C50,$08 In the middle of a path: #UDG(#PC)
@ $8C58 label=Graphics_MirroredBin_PathSide
  $8C58,$08 On the left edge of a path (not used): #UDG(#PC)
@ $8C60 label=Graphics_MirroredBin_PathCorner
  $8C60,$08 In the bottom left corner of a path (not used): #UDG(#PC)

b $8C68 Graphics: House With Side Porch
@ $8C68 label=Graphics_HouseWithSidePorch
D $8C68 A tall house, with the front door around the side.
N $8C68 #PICTURE($8C68,$10,$0C)(house-side-porch)
W $8C68,$0180,$20 Tile addresses.
  $8DE8,$C0,$10 Attributes.
W $8EA8,$02 Offers: #R$CC7E.

b $8EAA Graphics: Wide House With Verge
@ $8EAA label=Graphics_WideHouseWithVerge
D $8EAA The same house as #R$99F2, but with grass beside the pavement.
N $8EAA #PICTURE($8EAA,$10,$0C)(wide-house-verge)
W $8EAA,$0180,$20 Tile addresses.
  $902A,$C0,$10 Attributes.
W $90EA,$02 Offers: #R$CC9E.

b $90EC Graphics: House With Greenhouse
@ $90EC label=Graphics_HouseWithGreenhouse
D $90EC A small house, with a greenhouse in the garden.
N $90EC #PICTURE($90EC,$10,$0C)(house-greenhouse)
W $90EC,$0180,$20 Tile addresses.
  $926C,$C0,$10 Attributes.
W $932C,$02 Offers: #R$CCBE.

b $932E Graphics: Cafe
@ $932E label=Graphics_Cafe
D $932E The cafe, where Trashman can eat too quickly (see #R$BC70).
N $932E #PICTURE($932E,$10,$0C)(cafe)
W $932E,$0180,$20 Tile addresses.
  $94AE,$C0,$10 Attributes.
W $956E,$02 Offers: #R$CD1E.

b $9570 Graphics: House With Hedge
@ $9570 label=Graphics_HouseWithHedge
D $9570 A house with a hedge between the garden and the pavement.
N $9570 #PICTURE($9570,$10,$0C)(house-hedge)
W $9570,$0180,$20 Tile addresses.
  $96F0,$C0,$10 Attributes.
W $97B0,$02 Offers: #R$CC3E.

b $97B2 Graphics: Open Ground
@ $97B2 label=Graphics_OpenGround
D $97B2 Grass and bushes, which are used where there isn't a house. Nobody lives
. here, so there are no offers.
N $97B2 #PICTURE($97B2,$10,$0C)(open-ground)
W $97B2,$0180,$20 Tile addresses.
  $9932,$C0,$10 Attributes.

b $99F2 Graphics: Wide House
@ $99F2 label=Graphics_WideHouse
D $99F2 A wide house, with a path along the front of the garden.
N $99F2 #PICTURE($99F2,$10,$0C)(wide-house)
W $99F2,$0180,$20 Tile addresses.
  $9B72,$C0,$10 Attributes.
W $9C32,$02 Offers: #R$CC5E.

b $9C34 Graphics: Pub
@ $9C34 label=Graphics_Pub
D $9C34 The pub, along with its car park. Trashman can get drunk here (see
. #R$BC83).
N $9C34 #PICTURE($9C34,$10,$0C)(pub)
W $9C34,$0180,$20 Tile addresses.
  $9DB4,$C0,$10 Attributes.
W $9E74,$02 Offers: #R$CCFE.

u $9E76
D $9E76 Part of the assembly language source for the game's own code, left
. behind from when it was written. See
. #LINK(sourcecode-Index)(Source Code Remnants) for how each piece matches the
. finished game.
T $9E76,$09,$08:n$01
T $9E7F,$0E,$0D:n$01
T $9E8D,$04,$03:n$01
T $9E91,$0C,$0B:n$01
T $9E9D,$01

c $9E9E Interrupt Routine
@ $9E9E label=Interrupt_Routine
D $9E9E Runs at the start of every frame, and flags this in #R$CC3D so that the
. rest of the game can stay in time.
  $9E9E,$01 Disable interrupts.
  $9E9F,$01 Stash #REGhl on the stack.
  $9EA0,$05 Set bit 7 of *#R$CC3D.
  $9EA5,$01 Restore #REGhl from the stack.
  $9EA6,$01 Enable interrupts.
  $9EA7,$02 Return.

u $9EA9
D $9EA9 More of the same as #R$9E76. The interrupt routine was placed over the
. middle of it.
T $9EA9,$0A,$09:n$01
T $9EB3,$07,$06:n$01
T $9EBA,$0E,$0D:n$01
T $9EC8,$07,$06:n$01
T $9ECF,$07,$06:n$01
T $9ED6,$05,$04:n$01
T $9EDB,$0B,$0A:n$01
T $9EE6,$0E,$0D:n$01
T $9EF4,$04,$03:n$01
T $9EF8,$08

b $9F00 Table: Interrupt Vectors
@ $9F00 label=Table_InterruptVectors
D $9F00 The game uses interrupt mode 2 with #REGi set to #N$9F. Every byte in
. this table is #N($9E), so the address is always #R$9E9E.
  $9F00,$0102,$10

u $A002
D $A002 Another piece of the source code (see #R$9E76).
T $A002,$06

b $A008 Graphics: Pavement Bikes
@ $A008 label=Graphics_PavementBikes
D $A008 Each frame has its own tiles, followed by their addresses and
. attributes. #R$BD27 swaps between the two frames. There's some more of the
. source code from #R$9E76 in the gaps.
N $A008 #UDGTABLE(default,centre,centre)
. { =h First Frame | =h Second Frame }
. { #PICTURE($A030,$01,$04)(bike-up-kerb-1)
. | #PICTURE($A070,$01,$04)(bike-up-kerb-2) }
. { #PICTURE($A0A8,$01,$04)(bike-up-1)
. | #PICTURE($A0E8,$01,$04)(bike-up-2) }
. { #PICTURE($A128,$01,$04)(bike-down-kerb-1)
. | #PICTURE($A168,$01,$04)(bike-down-kerb-2) }
. { #PICTURE($A1A8,$01,$04)(bike-down-1)
. | #PICTURE($A1E8,$01,$04)(bike-down-2) }
. UDGTABLE#
N $A008 Going up the street, beside the kerb (first frame).
  $A008,$08 #UDG(#PC)
L $A008,$08,$05,$02
@ $A030 label=Graphics_Bike_UpKerb_FirstFrame
W $A030,$08,$02 Tile addresses.
  $A038,$04 Attributes.
T $A03C,$06,$05:n$01
T $A042,$06
N $A048 Going up the street, beside the kerb (second frame).
  $A048,$08 #UDG(#PC)
L $A048,$08,$05,$02
@ $A070 label=Graphics_Bike_UpKerb_SecondFrame
W $A070,$08,$02 Tile addresses.
  $A078,$04 Attributes.
T $A07C,$03,$02:n$01
T $A07F,$01
N $A080 Going up the street (first frame).
  $A080,$08 #UDG(#PC)
L $A080,$08,$05,$02
@ $A0A8 label=Graphics_Bike_Up_FirstFrame
W $A0A8,$08,$02 Tile addresses.
  $A0B0,$04 Attributes.
T $A0B4,$07,$06:n$01
T $A0BB,$05
N $A0C0 Going up the street (second frame).
  $A0C0,$08 #UDG(#PC)
L $A0C0,$08,$05,$02
@ $A0E8 label=Graphics_Bike_Up_SecondFrame
W $A0E8,$08,$02 Tile addresses.
  $A0F0,$04 Attributes.
T $A0F4,$08,$07:n$01
T $A0FC,$04
N $A100 Going down the street, beside the kerb (first frame).
  $A100,$08 #UDG(#PC)
L $A100,$08,$05,$02
@ $A128 label=Graphics_Bike_DownKerb_FirstFrame
W $A128,$08,$02 Tile addresses.
  $A130,$04 Attributes.
T $A134,$06,$05:n$01
T $A13A,$06
N $A140 Going down the street, beside the kerb (second frame).
  $A140,$08 #UDG(#PC)
L $A140,$08,$05,$02
@ $A168 label=Graphics_Bike_DownKerb_SecondFrame
W $A168,$08,$02 Tile addresses.
  $A170,$04 Attributes.
T $A174,$08,$07:n$01
T $A17C,$04
N $A180 Going down the street (first frame).
  $A180,$08 #UDG(#PC)
L $A180,$08,$05,$02
@ $A1A8 label=Graphics_Bike_Down_FirstFrame
W $A1A8,$08,$02 Tile addresses.
  $A1B0,$04 Attributes.
T $A1B4,$08,$07:n$01
T $A1BC,$04
N $A1C0 Going down the street (second frame).
  $A1C0,$08 #UDG(#PC)
L $A1C0,$08,$05,$02
@ $A1E8 label=Graphics_Bike_Down_SecondFrame
W $A1E8,$08,$02 Tile addresses.
  $A1F0,$04 Attributes.
T $A1F4,$03,$02:n$01
T $A1F7,$07,$06:n$01
T $A1FE,$02

b $A200 Graphics: Vehicle Tiles
@ $A200 label=Graphics_VehicleTiles
D $A200 The tiles for the cars, starting with #R$A498, and for the dustcart at
. #R$A56A.
  $A200,$08 #UDG(#PC)
L $A200,$08,$53

b $A498 Graphics: Cars
@ $A498 label=Graphics_PurpleCar
D $A498 The cars, which are used both for the traffic and for the parked cars.
. Each one has the addresses of its tiles, followed by their attributes.
N $A498 #PICTURE($A498,$02,$05)(purple-car)
W $A498,$14,$04 Tile addresses.
  $A4AC,$0A,$02 Attributes.
N $A4B6 #PICTURE($A4B6,$02,$05)(yellow-car)
@ $A4B6 label=Graphics_YellowCar
W $A4B6,$14,$04 Tile addresses.
  $A4CA,$0A,$02 Attributes.
N $A4D4 #PICTURE($A4D4,$02,$05)(white-car)
@ $A4D4 label=Graphics_WhiteCar
W $A4D4,$14,$04 Tile addresses.
  $A4E8,$0A,$02 Attributes.
N $A4F2 #PICTURE($A4F2,$02,$05)(red-car)
@ $A4F2 label=Graphics_RedCar
W $A4F2,$14,$04 Tile addresses.
  $A506,$0A,$02 Attributes.
N $A510 #PICTURE($A510,$02,$05)(cyan-car)
@ $A510 label=Graphics_CyanCar
W $A510,$14,$04 Tile addresses.
  $A524,$0A,$02 Attributes.
N $A52E #PICTURE($A52E,$02,$05)(small-yellow-car)
@ $A52E label=Graphics_SmallYellowCar
W $A52E,$14,$04 Tile addresses.
  $A542,$0A,$02 Attributes.
N $A54C #PICTURE($A54C,$02,$05)(red-car-left)
@ $A54C label=Graphics_RedCar_Left
W $A54C,$14,$04 Tile addresses.
  $A560,$0A,$02 Attributes.

b $A56A Graphics: Dustcart
@ $A56A label=Graphics_Dustcart
D $A56A The addresses of the dustcart's tiles, followed by their attributes.
. This is one row taller than the cars at #R$A498.
N $A56A #PICTURE($A56A,$02,$06)(dustcart)
W $A56A,$18,$04 Tile addresses.
  $A582,$0C,$02 Attributes.

u $A58E
B $A58E,$02

c $A590 Game Entry Point
@ $A590 label=GameEntryPoint
D $A590 Sets up the interrupts, then runs everything outside of the streets
. themselves: the menus, starting each street, and what happens when it's over.
  $A590,$05 Write #N$00 to *#R$CC3D.
  $A595,$04 Set the interrupt vector page to #N$9F (see #R$9F00).
  $A599,$02 Set interrupt mode 2.
  $A59B,$01 Enable interrupts.
N $A59C Set a random number to start from, which can't be zero.
  $A59C,$02 Fetch the contents of the memory refresh register.
  $A59E,$02,b$01 Set bit 7, so that the random number is between #N$80 and
. #N$FF.
  $A5A0,$03 Write the result to *#R$C1E5.
N $A5A3 Start a new game from the control selection menu.
@ $A5A3 label=Game_Loop
  $A5A3,$03 Call #R$A740.
  $A5A6,$03 Call #R$A77E.
  $A5A9,$03 Call #R$A675.
  $A5AC,$03 Call #R$A740.
  $A5AF,$03 Call #R$A77E.
  $A5B2,$03 Call #R$A97A.
  $A5B5,$03 Call #R$A6D5.
  $A5B8,$03 Call #R$A77E.
N $A5BB Play a street with the active player.
@ $A5BB label=New_Level
  $A5BB,$03 Call #R$A944.
  $A5BE,$03 Call #R$A89B.
  $A5C1,$03 Call #R$A7F5.
  $A5C4,$03 Call #R$B0A1.
N $A5C7 The street has ended, so check why.
  $A5C7,$03 Fetch *#R$B008.
  $A5CA,$04 Jump to #R$A61D if the time ran out.
  $A5CE,$06 Add the time left to the score, by calling #R$CB22 with #R$C272.
N $A5D4 Was Trashman killed (see #POKE(immunity,Immunity))?
  $A5D4,$03 Fetch *#R$B008.
  $A5D7,$05 Jump to #R$A667 if Trashman was killed.
N $A5DC The street is finished, so has the player completed the game?
  $A5DC,$04 Point #REGhl at the active player's level, using *#R$AB7E.
  $A5E0,$05 Jump to #R$A5F7 if this was the last street (#N$0C).
  $A5E5,$02 Move on to the next street. Each level counts as two, as this is the
. offset into #R$B073.
  $A5E7,$03 Call #R$A99F.
  $A5EA,$03 Call #R$A7F5.
N $A5ED Give the other player a turn, if there is one. Otherwise, switch back
. again and keep going.
@ $A5ED label=Switch_Players
  $A5ED,$03 Call #R$A9D4.
  $A5F0,$02 Jump to #R$A5BB if the other player is still in play.
  $A5F2,$03 Call #R$A9D4.
  $A5F5,$02 Jump to #R$A5BB.
N $A5F7 The game is complete, so take this player out of play.
@ $A5F7 label=Game_Complete
  $A5F7,$03 Point #REGhl at #R$AB8A.
  $A5FA,$04 Jump to #R$A602 if 2UP is active.
  $A5FE,$02 Clear the "1UP in play" flag.
  $A600,$02 Jump to #R$A604.
N $A602 2UP completed the game.
@ $A602 label=Game_Complete_2UP
  $A602,$02 Clear the "2UP in play" flag.
N $A604 Either way, the game is over for this player, so save their score and
. award the diploma.
@ $A604 label=Game_Complete_Diploma
  $A604,$03 Call #R$A9C5.
  $A607,$03 Call #R$AAA9.
  $A60A,$03 Call #R$AB12.
  $A60D,$03 Call #R$A7F5.
  $A610,$03 Call #R$AA69.
  $A613,$03 Call #R$A7F5.
  $A616,$03 Call #R$A9D4.
  $A619,$02 Jump to #R$A5BB if the other player is still in play.
  $A61B,$02 Jump to #R$A5A3.

c $A61D Handler: Time Out
@ $A61D label=Handler_TimeOut
D $A61D Running out of time is the only way to lose a life. The player is fired
. once they've lost all of them.
N $A61D See #POKE(infinite_lives,Infinite Lives).
  $A61D,$04 Decrease the active player's lives by one, using *#R$AB7E.
  $A621,$01 Fetch the number of lives left.
N $A622 This is why #R$A97D can't be altered on its own to set higher starting
. lives.
  $A622,$02,b$01 Keep only bits 0-1.
  $A624,$02 Jump to #R$A62E if there are no lives left.
  $A626,$03 Call #R$A9EF.
  $A629,$03 Call #R$A7F5.
  $A62C,$02 Jump to #R$A5ED.

c $A62E Handler: Fired
@ $A62E label=Handler_Fired
D $A62E Ends the game for the active player.
  $A62E,$03 Call #R$A9C5.
  $A631,$03 Call #R$AAA9.
  $A634,$03 Call #R$AA33.
  $A637,$03 Call #R$A7F5.
N $A63A Take the active player out of play.
@ $A63A label=Handler_Fired_PlayerCheck
  $A63A,$03 Point #REGhl at #R$AB8A.
  $A63D,$04 Jump to #R$A645 if 2UP is active.
  $A641,$02 Clear the "1UP in play" flag.
  $A643,$02 Jump to #R$A647.
N $A645 It's 2UP's game which has ended.
@ $A645 label=Handler_Fired_2UP
  $A645,$02 Clear the "2UP in play" flag.
N $A647 Both players join back up here. If this score made the High Score table
. then show it straight away.
@ $A647 label=Handler_Fired_HighScoreCheck
  $A647,$04 Jump to #R$A659 if the score is on the High Score table.
  $A64B,$03 Call #R$A9D4.
  $A64E,$03 Jump to #R$A5BB if the other player is still in play.
  $A651,$03 Call #R$AA69.
  $A654,$03 Call #R$A7F5.
  $A657,$02 Jump to #R$A672.
N $A659 There's a new high score, so show the table before the other player has
. their turn.
@ $A659 label=Handler_Fired_HighScore
  $A659,$03 Call #R$AA69.
  $A65C,$03 Call #R$A7F5.
  $A65F,$03 Call #R$A9D4.
  $A662,$03 Jump to #R$A5BB if the other player is still in play.
  $A665,$02 Jump to #R$A672.
N $A667 Trashman is killed in action. This ends the game for the active player,
. however many lives they have left.
@ $A667 label=Game_Over_Dead
  $A667,$03 Call #R$A9C5.
  $A66A,$03 Call #R$AAA9.
  $A66D,$03 Call #R$A8D4.
  $A670,$02 Jump to #R$A63A.
N $A672 Nobody is left in play, so start again from the menu.
@ $A672 label=Game_Over_Restart
  $A672,$03 Jump back to #R$A5A3.

c $A675 Select Controls
@ $A675 label=Select_Controls
D $A675 Prints the control selection menu, and waits for a choice.
N $A675 Print "Please select method of control".
  $A675,$09 Using #R$B081 print #R$AB8B at #N$4820 (screen buffer).
N $A67E Print "1 : Keyboard ( cursor keys )".
  $A67E,$09 Using #R$B081 print #R$ABAB at #N$4861 (screen buffer).
N $A687 Print "2 : Kempston joystick".
  $A687,$09 Using #R$B081 print #R$ABC8 at #N$4881 (screen buffer).
N $A690 Print "3 : Interface 2".
  $A690,$09 Using #R$B081 print #R$ABDE at #N$48A1 (screen buffer).
N $A699 Print "4 : Cursor key type joysticks".
  $A699,$09 Using #R$B081 print #R$ABEE at #N$48C1 (screen buffer).
N $A6A2 Wait for one of the keys to be pressed. The cursor joysticks use the
. same routine as the keyboard.
  $A6A2,$03 Set the port to read from.
@ $A6A5 label=Select_Controls_Loop
  $A6A5,$02 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$F7 | 1 | 2 | 3 | 4 | 5 }
. TABLE#
  $A6A7,$02 Test whether "1" is being pressed.
  $A6A9,$03 Point #REGhl at #R$B6BF.
  $A6AC,$02 Jump to #R$A6C0 if "1" is being pressed.
  $A6AE,$04 Jump to #R$A6C0 if "4" is being pressed.
  $A6B2,$03 Point #REGhl at #R$B6E5.
  $A6B5,$04 Jump to #R$A6C0 if "2" is being pressed.
  $A6B9,$03 Point #REGhl at #R$B703.
  $A6BC,$04 Jump back to #R$A6A5 if "3" isn't being pressed.
N $A6C0 #HTML(The controller routine is written as the target address for a
. <code>CALL</code> operation at #R$B6BB.)
@ $A6C0 label=Select_Controls_WriteControl
  $A6C0,$03 Write the controller routine to *#R$B6BB(#N$B6BC).
  $A6C3,$03 Call #R$A7FB.
  $A6C6,$01 Return.

c $A6C7 Quit Name Entry
@ $A6C7 label=Quit_NameEntry
D $A6C7 Goes back to the menu if "SPACE" is pressed while a name is being
. entered.
  $A6C7,$05 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$7F | SPACE | FULL-STOP | M | N | B }
. TABLE#
  $A6CC,$03 Return if "SPACE" is not being pressed.
N $A6CF This misses the return address for #R$A6D5, so two bytes of the stack
. are lost each time.
  $A6CF,$03 Discard the last three values from the stack.
  $A6D2,$03 Jump to #R$A5A3.

c $A6D5 Get Players' Names
@ $A6D5 label=Player_Name
D $A6D5 Prints the job advert and asks for the players' names.
  $A6D5,$09 Using #R$B081 print #R$AC0C at #N$4828 (screen buffer).
  $A6DE,$08 Underline the title, using #R$A895 for #N$10 characters.
  $A6E6,$09 Using #R$B081 print #R$AC8F at #N$48C0 (screen buffer).
  $A6EF,$05 Underline the first letter of the name.
  $A6F4,$05 Make 1UP active.
  $A6F9,$06 Call #R$A78C for the name at #R$ACA6.
  $A6FF,$03 Call #R$A7FB.
N $A702 Are there any more applicants?
  $A702,$09 Using #R$B081 print #R$ACD1 at #N$48C0 (screen buffer).
  $A70B,$06 Call #R$A884 with *#R$AB8A.
  $A711,$03 Call #R$A859.
  $A714,$03 Call #R$A7FB.
  $A717,$03 Point #REGhl at #R$AB8A.
  $A71A,$02 Set the "1UP in play" flag.
  $A71C,$03 Return if this isn't a two player game.
N $A71F There's a second player, so ask for their name too.
  $A71F,$02 Make 2UP active.
  $A721,$09 Using #R$B081 print #R$ACB0 at #N$48C0 (screen buffer).
  $A72A,$05 Underline the first letter of the name.
  $A72F,$06 Call #R$A78C for the name at #R$ACC7.
  $A735,$03 Call #R$A7FB.
  $A738,$05 Make 1UP active again.
  $A73D,$02 Set the "2UP in play" flag.
  $A73F,$01 Return.

c $A740 Blank The Middle Of The Attribute Buffer
@ $A740 label=Blank_MiddleAttributeBuffer
D $A740 Sets the middle third of the screen to #COLOUR($30), and the border to
. match.
  $A740,$0D Write #COLOUR$30 to #N$0100 bytes from #N$5900 (attribute buffer).
  $A74D,$04 Set the border colour to #INK$06.
  $A751,$01 Return.

c $A752 Prepare News Flash Screen
@ $A752 label=Prepare_AttributeBuffer
D $A752 Sets the middle third of the screen to #COLOUR($07), and the border to
. #INK($00), for the news flash.
  $A752,$0D Write #COLOUR$07 to #N$0100 bytes from #N$5900 (attribute buffer).
  $A75F,$04 Set the border colour to #INK$00.
  $A763,$02 Use #COLOUR$00 for the lines at the top and the bottom.
N $A765 Colour the top two lines and the bottom two lines. #R$A8D4 also uses
. this to put them back to normal.
@ $A765 label=Colour_TopAndBottomLines
  $A765,$0C Write the colour to #N$40 bytes from #N$5800 (attribute buffer).
  $A771,$0C Write the colour to #N$40 bytes from #N$5AC0 (attribute buffer).
  $A77D,$01 Return.

c $A77E Blank The Middle Of The Screen
@ $A77E label=Blank_MiddleScreenBuffer
D $A77E Clears the middle third of the screen.
  $A77E,$0D Write #N$00 to #N$0800 bytes from #N$4800 (screen buffer).
  $A78B,$01 Return.

c $A78C Controller: Name Selection
@ $A78C label=Controller_NameSelect
D $A78C Lets the player enter a name. Up and down change the current letter, and
. fire moves on to the next one.
R $A78C HL Either #R$ACA6 or #R$ACC7
  $A78C,$03 Fetch *#R$AB8A.
  $A78F,$02,b$01 Keep only bits 4-7.
  $A791,$02,b$01 Set the letter counter to #N$08.
  $A793,$03 Write the result back to *#R$AB8A.
N $A796 Nothing has been pressed, so there's no sound to make.
@ $A796 label=Handler_NameSelect_Loop
  $A796,$05 Write #N$00 to *#R$CC3D.
N $A79B Pause for #N$0A frames. If a sound has been requested, then it only
. plays for the first of these.
@ $A79B label=Handler_NameSelect_Pause
  $A79B,$01 Stash the letter pointer on the stack.
  $A79C,$02 Set a counter for #N$0A frames.
@ $A79E label=Handler_NameSelect_Pause_Loop
  $A79E,$03 Call #R$CB9C.
  $A7A1,$05 Write #N$00 to *#R$CC3D.
  $A7A6,$02 Decrease the frame counter by one and loop back to #R$A79E until the
. pause is over.
N $A7A8 Request a tone for the next pause. This is cancelled at #R$A796 if
. nothing gets pressed.
N $A7A8 #HTML(#AUDIO0(change-letter.wav)(#INCLUDE(ChangeLetter)))
  $A7A8,$02 Set bit 0 of *#R$CC3D.
  $A7AA,$06 Write #N($0080,$04,$04) to *#R$CC3B.
  $A7B0,$03 Call #R$A6C7.
  $A7B3,$01 Restore the letter pointer from the stack.
  $A7B4,$03 Call #R$B6BB.
  $A7B7,$01 Fetch the control response.
  $A7B8,$04 Jump to #R$A80C if "up" was pressed.
  $A7BC,$04 Jump to #R$A818 if "down" was pressed.
  $A7C0,$04 Jump to #R$A796 if "fire" wasn't pressed.
N $A7C4 Move on to the next letter.
  $A7C4,$01 Stash the letter pointer on the stack.
  $A7C5,$06 Write #N($0040,$04,$04) to *#R$CC3B for a higher tone.
  $A7CB,$04 Decrease the letter counter in *#R$AB8A by one.
  $A7CF,$05 Jump to #R$A7DF if all of the letters are done.
  $A7D4,$03 Call #R$A83A.
  $A7D7,$03 Call #R$A7EB.
  $A7DA,$01 Restore the letter pointer from the stack.
  $A7DB,$01 Move to the next letter of the name.
  $A7DC,$01 Wait for the next frame.
  $A7DD,$02 Jump to #R$A79B.
N $A7DF The name is finished.
@ $A7DF label=Handler_NameSelect_Finish
  $A7DF,$01 Restore the letter pointer from the stack.
  $A7E0,$01 Return.

c $A7E1 Handler: Press "Fire" To Continue
@ $A7E1 label=Handler_Press_Fire
D $A7E1 Waits for "fire" to be pressed.
  $A7E1,$01 Wait for the next frame.
  $A7E2,$03 Call #R$B6BB.
  $A7E5,$05 Jump back to #R$A7E1 if "fire" isn't being pressed.
  $A7EA,$01 Return.

c $A7EB Handler: Debounce Controls
@ $A7EB label=Handler_Debounce_Controls
D $A7EB Waits for the player to let go of the controls.
  $A7EB,$01 Wait for the next frame.
  $A7EC,$03 Call #R$B6BB.
  $A7EF,$05 Jump back to #R$A7EB until the control response is #N$C0
. ("no action").
  $A7F4,$01 Return.

c $A7F5 Press Fire
@ $A7F5 label=Press_Fire
D $A7F5 Waits for "fire" to be pressed, then plays a tone.
  $A7F5,$03 Call #R$A7EB.
  $A7F8,$03 Call #R$A7E1.
N $A7FB Play a tone to show that the player has chosen something.
N $A7FB #HTML(#AUDIO0(select.wav)(#INCLUDE(Select)))
@ $A7FB label=Play_SelectTone
  $A7FB,$03 Set the pitch to #N($0040,$04,$04).
N $A7FE The pitch is already in #REGbc when starting from here.
@ $A7FE label=Play_SelectTone_Pitch
  $A7FE,$04 Write the pitch to *#R$CC3B.
  $A802,$01 Wait for the next frame.
  $A803,$05 Write #N$01 to *#R$CC3D.
  $A808,$03 Call #R$CB9C.
  $A80B,$01 Return.

c $A80C Handler: Player Name Selection
@ $A80C label=Handler_NameSelect_Up
D $A80C Changes the current letter of the name. The letters run from A to Z,
. with a space between Z and A.
R $A80C HL Pointer to the current letter of the name
N $A80C The player pressed "up".
  $A80C,$01 Fetch the current letter.
  $A80D,$04 Jump to #R$A824 if this is #N$20 (ASCII "space").
  $A811,$04 Jump to #R$A828 if this is #N$5A (ASCII "Z").
  $A815,$01 Move up to the next letter.
  $A816,$02 Jump to #R$A82E.
N $A818 The player pressed "down".
@ $A818 label=Handler_NameSelect_Down
  $A818,$01 Fetch the current letter.
  $A819,$04 Jump to #R$A82C if this is #N$20 (ASCII "space").
  $A81D,$04 Jump to #R$A828 if this is #N$41 (ASCII "A").
  $A821,$01 Move down to the previous letter.
  $A822,$02 Jump to #R$A82E.
N $A824 Going up from a space starts again from "A".
@ $A824 label=Handler_NameSelect_BackTo_A
  $A824,$02,c$01 Set the letter to #N$41 (ASCII "A").
  $A826,$02 Jump to #R$A82E.
N $A828 The space comes after "Z" going up, and after "A" going down.
@ $A828 label=Handler_NameSelect_Space
  $A828,$02,c$01 Set the letter to #N$20 (ASCII "space").
  $A82A,$02 Jump to #R$A82E.
N $A82C Going down from a space carries on from "Z".
@ $A82C label=Handler_NameSelect_BackTo_Z
  $A82C,$02,c$01 Set the letter to #N$5A (ASCII "Z").
@ $A82E label=Handler_NameSelect_Write
  $A82E,$01 Store the letter in the name.
  $A82F,$01 Stash the letter pointer on the stack.
  $A830,$06 Call #R$A83A with #R$AB8A.
  $A836,$01 Restore the letter pointer from the stack.
  $A837,$03 Jump to #R$A79B.

c $A83A Display Player Name
@ $A83A label=Display_PlayerName
D $A83A Prints the name being entered, and underlines the current letter.
R $A83A HL Pointer to #R$AB8A
  $A83A,$02 Test whether 2UP is active.
  $A83C,$03 Point #REGhl at #R$ACA6.
  $A83F,$02 Jump to #R$A844 if 1UP is active.
  $A841,$03 Point #REGhl at #R$ACC7 instead.
@ $A844 label=Display_PlayerName_Print
  $A844,$06 Using #R$B081 print the name at #N$48D7 (screen buffer).
N $A84A The letter counter counts down, so take it away from the end of the
. name.
  $A84A,$03 Fetch *#R$AB8A.
  $A84D,$02,b$01 Keep only bits 0-3 (the letter counter).
  $A84F,$07 Subtract this from #N$4FDF (screen buffer).
  $A856,$02 Underline the letter.
  $A858,$01 Return.

c $A859 Controller: Yes/No
@ $A859 label=Controller_Yes_No
D $A859 Swaps between "NO" and "YES" when up or down is pressed, until "fire" is
. pressed.
  $A859,$03 Call #R$A7EB.
@ $A85C label=Controller_Yes_No_Loop
  $A85C,$02 Set a counter for a pause of #N$0A frames.
@ $A85E label=Controller_Yes_No_Pause
  $A85E,$01 Wait for the next frame.
  $A85F,$02 Decrease the frame counter by one and loop back to #R$A85E until the
. pause is over.
  $A861,$03 Call #R$B6BB.
  $A864,$01 Fetch the control response.
  $A865,$04 Jump to #R$A872 if "up" was pressed.
  $A869,$04 Jump to #R$A872 if "down" was pressed.
  $A86D,$04 Jump to #R$A85C if "fire" wasn't pressed.
  $A871,$01 Return.
N $A872 Change the answer.
@ $A872 label=Controller_Yes_No_Action
M $A872,$07 Flip the "two player game" flag in *#R$AB8A.
  $A872,$03 Point #REGhl at #R$AB8A.
  $A875,$02,b$01 Set a mask for bit 5.
  $A877,$02 Flip the flag, and store the result.
  $A879,$03 Call #R$A884.
  $A87C,$06 Call #R$A7FE with a pitch of #N($0080,$04,$04).
  $A882,$02 Jump to #R$A859.

c $A884 Handler: Print Yes/No
@ $A884 label=Handler_Yes_No
D $A884 Prints the current answer to whether there are any more applicants.
R $A884 A The game flags (see #R$AB8A)
  $A884,$02 Test whether this is a two player game.
  $A886,$03 Point #REGhl at #R$ACF2.
  $A889,$02 Jump to #R$A88E if this is a one player game.
  $A88B,$03 Point #REGhl at #R$ACF6 instead.
@ $A88E label=Handler_Yes_No_Write
  $A88E,$06 Using #R$B081 print the answer at #N$48DA (screen buffer).
  $A894,$01 Return.

c $A895 Draw Underline
@ $A895 label=Draw_Underline
D $A895 Draws a solid line, which is used for underlining titles.
R $A895 B Number of characters to underline
R $A895 HL Screen buffer address
  $A895,$02 Draw the line across this character.
  $A897,$01 Move right one character.
  $A898,$02 Decrease the character counter by one and loop back to #R$A895 until
. the line is finished.
  $A89A,$01 Return.

c $A89B Handler: Street Introduction
@ $A89B label=Handler_StreetIntroduction
D $A89B Tells the active player which street is next, and how many bins it has.
  $A89B,$03 Call #R$A77E.
N $A89E Print "Trashman ".
  $A89E,$09 Using #R$B081 print #R$ACFA at #N$4840 (screen buffer).
  $A8A7,$05 Test whether 2UP is active.
  $A8AC,$03 Point #REGhl at #R$ACA6.
  $A8AF,$02 Jump to #R$A8B4 if 1UP is active.
  $A8B1,$03 Point #REGhl at #R$ACC7 instead.
@ $A8B4 label=Handler_StreetIntroduction_PrintName
  $A8B4,$03 Call #R$B081.
  $A8B7,$01 Move back over the ")" from the end of the name.
N $A8B8 Print " go and collect".
  $A8B8,$06 Using #R$B081 print #R$AD04.
N $A8BE Print the number of bins to collect.
  $A8BE,$09 Using #R$B081 print *#R$C270 at #N$4880 (screen buffer).
N $A8C7 Print " bins from ".
  $A8C7,$06 Using #R$B081 print #R$AD14.
N $A8CD Print the current street name.
  $A8CD,$06 Using #R$B081 print #R$C280.
  $A8D3,$01 Return.

c $A8D4 Handler: News Flash
@ $A8D4 label=Handler_NewsFlash
D $A8D4 Reports that Trashman has been killed.
  $A8D4,$03 Call #R$A77E.
  $A8D7,$03 Call #R$A752.
N $A8DA Print "NEWS FLASH".
  $A8DA,$09 Using #R$B081 print #R$AD20 at #N$482B (screen buffer).
  $A8E3,$08 Underline the title, using #R$A895 for #N$0A characters.
N $A8EB Print "Trashman killed in ".
  $A8EB,$09 Using #R$B081 print #R$AD2B at #N$4860 (screen buffer).
N $A8F4 Print the current street name.
  $A8F4,$06 Using #R$B081 print #R$C280.
N $A8FA Print "Nominee for TRASHMAN of the YEAR" if the score is on the High
. Score table.
  $A8FA,$03 Set the print position to #N$4880 (screen buffer).
  $A8FD,$03 Point #REGhl at #R$AD3F.
  $A900,$03 Fetch *#R$AB8A.
  $A903,$05 Call #R$B081 if the score is on the High Score table.
N $A908 Print "Fred Scrunge, (".
  $A908,$06 Using #R$B081 print #R$AD60.
  $A90E,$03 Point #REGhl at #R$ACA6.
  $A911,$03 Fetch *#R$AB8A.
  $A914,$04 Jump to #R$A91B if 1UP is active.
  $A918,$03 Point #REGhl at #R$ACC7 instead.
@ $A91B label=Handler_NewsFlash_Write
  $A91B,$03 Call #R$B081.
N $A91E Print "), leaves".
  $A91E,$03 Point #REGhl at #R$AD70.
  $A921,$01 Move back over the ")" from the end of the name.
  $A922,$03 Call #R$B081.
N $A925 Print "wife, 3 kids, and        pts.".
  $A925,$06 Using #R$B081 print #R$AD7A.
N $A92B The score goes in the gap which was left in the middle of this.
  $A92B,$06 Move the screen position back by #N$0B characters.
  $A931,$03 Call #R$CB19.
  $A934,$03 Call #R$A7F5.
N $A937 Put the colours back to normal.
  $A937,$03 Call #R$A740.
  $A93A,$05 Call #R$A765 with #COLOUR$30.
  $A93F,$04 Set the border colour to #INK$06.
  $A943,$01 Return.

c $A944 Initialise Street
@ $A944 label=Initialise_Street
D $A944 Sets everything up for the active player's next street.
  $A944,$05 Fetch the active player's level, using *#R$AB7E.
  $A949,$09 Copy the active player's score to #R$CB96.
  $A952,$01 Copy the level into #REGe.
N $A953 From level #N$0A onwards, returning a bin can wake up the dog.
  $A953,$05 Write #N$00 to *#R$BA69(#N$BA6A).
  $A958,$04 Jump to #R$A95E if the level is lower than #N$0A.
  $A95C,$02 Write #N$08 to *#R$BA69(#N$BA6A).
N $A95E Use the level as an offset into the table of levels.
@ $A95E label=Initialise_Street_FindLevel
  $A95E,$08 Point #REGix at the entry in #R$B073 for this level.
  $A966,$06 Fetch the address of the level data.
  $A96C,$08 Copy #N$0217 bytes of level data to #R$C270.
  $A974,$05 Write #N$00 to *#R$B008.
  $A979,$01 Return.

c $A97A Initialise New Game
@ $A97A label=Initialise_NewGame
D $A97A Resets both of the players.
  $A97A,$03 Point #REGhl at #R$AB80.
  $A97D,$03 Set the starting lives to #N$03.
  $A980,$03 Set the starting level to #N$00.
  $A983,$09 Set the starting score to zero.
  $A98C,$02 Point #REGde at the lives for 2UP (#R$AB85).
  $A98E,$06 Make 1UP active, by writing #R$AB80 to *#R$AB7E.
  $A994,$05 Copy the same values to 2UP.
  $A999,$05 Write #N$00 to *#R$AB8A.
  $A99E,$01 Return.

c $A99F Print Street Finished
@ $A99F label=Print_StreetFinished
D $A99F Congratulates the active player on finishing a street.
  $A99F,$03 Call #R$A77E.
  $A9A2,$03 Call #R$A740.
N $A9A5 Print " Good days work  there, Trashman".
  $A9A5,$09 Using #R$B081 print #R$AD98 at #N$4840 (screen buffer).
  $A9AE,$05 Test whether 2UP is active.
  $A9B3,$03 Point #REGhl at #R$ACA6.
  $A9B6,$02 Jump to #R$A9BB if 1UP is active.
  $A9B8,$03 Point #REGhl at #R$ACC7 instead.
@ $A9BB label=Print_StreetFinished_Print
  $A9BB,$03 Call #R$B081.
  $A9BE,$01 Move back over the ")" from the end of the name.
N $A9BF Print the "Tomorrow we've another street for you." messaging.
  $A9BF,$06 Using #R$B081 print #R$ADB9.
N $A9C5 Save the score, so that it's kept while the other player has their turn.
@ $A9C5 label=Copy_ActiveScore
  $A9C5,$06 Point #REGde at the active player's score, using *#R$AB7E.
  $A9CB,$08 Copy #N($0003,$04,$04) bytes from #R$CB96.
  $A9D3,$01 Return.

c $A9D4 Switch Players
@ $A9D4 label=Handler_SwitchPlayers
D $A9D4 Makes the other player active.
R $A9D4 O:F The carry flag is set if this player is still in play
  $A9D4,$03 Fetch *#R$AB8A.
  $A9D7,$02,b$01 Flip bit 4 (the active player).
  $A9D9,$03 Write the result back to *#R$AB8A.
  $A9DC,$03 Point #REGhl at #R$AB80.
  $A9DF,$04 Jump to #R$A9E6 if 1UP is now active.
  $A9E3,$03 Point #REGhl at #R$AB85 instead.
@ $A9E6 label=Handler_SwitchPlayers_Write
  $A9E6,$03 Write this to *#R$AB7E.
  $A9E9,$01 Move the "2UP in play" flag into the carry flag.
  $A9EA,$03 Return if 2UP is now active.
  $A9ED,$01 Move the "1UP in play" flag into the carry flag instead.
  $A9EE,$01 Return.

c $A9EF Print Slow Warning
@ $A9EF label=Print_SlowWarning
D $A9EF Warns the active player that they're too slow, and how many more times
. this can happen before they're fired.
  $A9EF,$03 Call #R$A77E.
  $A9F2,$03 Call #R$A740.
N $A9F5 Print "Trashman ".
  $A9F5,$09 Using #R$B081 print #R$ACFA at #N$4840 (screen buffer).
  $A9FE,$05 Test whether 2UP is active.
  $AA03,$03 Point #REGhl at #R$ACA6.
  $AA06,$02 Jump to #R$AA0B if 1UP is active.
  $AA08,$03 Point #REGhl at #R$ACC7 instead.
@ $AA0B label=Print_SlowWarning_Name
  $AA0B,$03 Call #R$B081.
  $AA0E,$01 Move back over the ")" from the end of the name.
N $AA0F Print ", you're  slow. We've had complaints  about your activities in ".
  $AA0F,$06 Using #R$B081 print #R$AE33.
N $AA15 Print the street name.
  $AA15,$06 Using #R$B081 print #R$C280.
N $AA1B This assumes that the default number of lives is being used. As it only
. tests bit 0, any poke like #POKE(infinite_lives,Infinite Lives) will make this
. behave oddly.
  $AA1B,$05 Test bit 0 of the active player's lives, using *#R$AB7E.
  $AA20,$03 Point #REGhl at #R$B009.
  $AA23,$02 Jump to #R$AA28 if this is the last life.
  $AA25,$03 Point #REGhl at #R$B013 instead.
@ $AA28 label=Print_SlowWarning_Times
  $AA28,$03 Call #R$B081.
N $AA2B Print " more and you're fired.".
  $AA2B,$06 Using #R$B081 print #R$AE71.
  $AA31,$01 Return.
N $AA32 Nothing reaches this.
  $AA32,$01 Return.

c $AA33 Print Fired Message
@ $AA33 label=Print_FiredMessage
D $AA33 Tells the active player that they've been fired.
  $AA33,$03 Call #R$A77E.
  $AA36,$03 Call #R$A740.
N $AA39 Print "YOU'RE FIRED!".
  $AA39,$09 Using #R$B081 print #R$AE89 at #N$482A (screen buffer).
  $AA42,$08 Underline the title, using #R$A895 for #N$0C characters.
N $AA4A Print " GO!  Take your ".
  $AA4A,$09 Using #R$B081 print #R$AEEC at #N$4860 (screen buffer).
N $AA53 Print the active player's score.
  $AA53,$03 Call #R$AB73.
N $AA56 Print " Pts  withyou.  ".
  $AA56,$06 Using #R$B081 print #R$AEFD.
  $AA5C,$06 Return if the score isn't on the High Score table.
N $AA62 Print the "nominated for TRASHMAN OF THE YEAR" messaging.
  $AA62,$06 Using #R$B081 print #R$AE97.
  $AA68,$01 Return.

c $AA69 Print High Score Table
@ $AA69 label=Print_HighScoreTable
D $AA69 Prints the four high scores, along with who got them.
  $AA69,$03 Call #R$A77E.
  $AA6C,$03 Call #R$A740.
N $AA6F Print "TRASHMAN OF THE YEAR NOMINATIONS".
  $AA6F,$09 Using #R$B081 print #R$AE07 at #N$4820 (screen buffer).
  $AA78,$08 Underline the title, using #R$A895 for #N$20 characters.
  $AA80,$03 Set the print position to #N$4865 (screen buffer).
  $AA83,$03 Point #REGhl at #R$B043.
  $AA86,$02 Set a counter for the four high scores.
@ $AA88 label=Print_HighScoreTable_Loop
  $AA88,$01 Stash the high score counter on the stack.
N $AA89 Print the player's name for this position.
  $AA89,$03 Call #R$B081.
N $AA8C Scores are stored with the lowest digits first, so start at the last
. byte and work backwards.
  $AA8C,$04 Point #REGhl at the last byte of the score.
  $AA90,$01 Stash this on the stack.
  $AA91,$03 Move right by three characters.
  $AA94,$05 Call #R$CAB3 for the #N$03 bytes of the score.
N $AA99 Print " pts.".
  $AA99,$06 Using #R$B081 print #R$AE28.
  $AA9F,$04 Move to the start of the next line of the table.
  $AAA3,$02 Restore the score pointer from the stack, and move on to the next
. entry.
  $AAA5,$01 Restore the high score counter from the stack.
  $AAA6,$02 Decrease the high score counter by one and loop back to #R$AA88
. until all four have been printed.
  $AAA8,$01 Return.

c $AAA9 Add High Score
@ $AAA9 label=Add_HighScore
D $AAA9 Adds the active player to the High Score table if their score is good
. enough. Each entry is a name and its terminator, followed by three bytes for
. the score.
  $AAA9,$04 Point #REGix at #R$B043.
  $AAAD,$02 Set a counter for the four high scores.
N $AAAF Compare the two scores, starting with the highest digits.
@ $AAAF label=Add_HighScore_CheckLoop
  $AAAF,$07 Point #REGhl at the last byte of the active player's score, using
. *#R$AB7E.
  $AAB6,$01 Fetch the highest digits of the active player's score.
  $AAB7,$05 Jump to #R$AAC9 if they're the same as this entry, or higher.
@ $AABC label=Add_HighScore_NextEntry
  $AABC,$05 Move to the next entry (each one is #N$0C bytes long).
  $AAC1,$02 Decrease the entry counter by one and loop back to #R$AAAF until all
. four have been checked.
N $AAC3 The score wasn't high enough.
  $AAC3,$05 Clear the "on High Score table" flag in *#R$AB8A.
  $AAC8,$01 Return.
N $AAC9 The highest digits are the same or better. Keep going until there's a
. difference.
@ $AAC9 label=Add_HighScore_CheckDigits
  $AAC9,$02 Jump to #R$AADD if the active player's score is higher.
  $AACB,$02 Fetch the middle digits of the active player's score.
  $AACD,$05 Jump to #R$AABC if they're lower than this entry.
  $AAD2,$02 Jump to #R$AADD if they're higher than this entry.
  $AAD4,$02 Fetch the lowest digits of the active player's score.
  $AAD6,$05 Jump to #R$AABC if they're lower than this entry.
  $AADB,$02 Jump to #R$AABC if both scores are the same.
N $AADD The score belongs here, so move everything below it down by one place.
@ $AADD label=Add_HighScore_MakeRoom
  $AADD,$03 Decrease the entry counter by one and jump to #R$AAEF if this is the
. last place in the table.
  $AAE0,$02 Start with a length of #N$00.
@ $AAE2 label=Add_HighScore_MakeRoom_Loop
  $AAE2,$02 Add the length of one entry (#N$0C bytes).
  $AAE4,$02 Decrease the entry counter by one and loop back to #R$AAE2 until all
. of the entries have been counted.
  $AAE6,$01 Copy the length into #REGc.
  $AAE7,$08 Move the entries down, starting from the end of the table.
N $AAEF Write the new entry.
@ $AAEF label=Add_HighScore_Write
  $AAEF,$03 Point #REGde at the new entry (using the stack).
  $AAF2,$05 Set the "on High Score table" flag in *#R$AB8A.
  $AAF7,$02 Test whether 2UP is active.
  $AAF9,$03 Point #REGhl at #R$ACA6.
  $AAFC,$02 Jump to #R$AB01 if 1UP is active.
  $AAFE,$03 Point #REGhl at #R$ACC7 instead.
@ $AB01 label=Add_HighScore_WriteName
  $AB01,$05 Copy the #N($0008,$04,$04) letters of the name.
  $AB06,$01 Skip the terminator.
  $AB07,$05 Point #REGhl at the active player's score, using *#R$AB7E.
  $AB0C,$05 Copy the #N($0003,$04,$04) bytes of the score.
  $AB11,$01 Return.

c $AB12 Print Diploma
@ $AB12 label=Print_Diploma
D $AB12 Awards a diploma to the active player for completing the game.
  $AB12,$03 Call #R$A740.
  $AB15,$03 Call #R$A77E.
N $AB18 Print "ACADEMY OF TRASHMEN DIPLOMA".
  $AB18,$09 Using #R$B081 print #R$AF0E at #N$4822 (screen buffer).
  $AB21,$08 Underline the title, using #R$A895 for #N$1B characters.
N $AB29 Print "This is to certify that ".
  $AB29,$09 Using #R$B081 print #R$AF2A at #N$4860 (screen buffer).
  $AB32,$05 Test whether 2UP is active.
  $AB37,$03 Point #REGhl at #R$ACA6.
  $AB3A,$02 Jump to #R$AB3F if 1UP is active.
  $AB3C,$03 Point #REGhl at #R$ACC7 instead.
@ $AB3F label=Print_Diploma_Name
  $AB3F,$03 Call #R$B081.
N $AB42 Print "has    completed  a  course   in TRASHMANSHIP , and may  go forth
. to rid the world of trash.".
  $AB42,$09 Using #R$B081 print #R$AF43 at #N$4880 (screen buffer).
  $AB4B,$03 Call #R$A7F5.
  $AB4E,$03 Call #R$A77E.
N $AB51 Print "Your score was ".
  $AB51,$09 Using #R$B081 print #R$AF9E at #N$4842 (screen buffer).
  $AB5A,$03 Call #R$AB73.
N $AB5D Print " pts.".
  $AB5D,$06 Using #R$B081 print #R$AE28.
  $AB63,$06 Return if the score isn't on the High Score table.
N $AB69 Print "Your  success  has  given you  a well earned  nomination  for the
. TRASHMAN OF THE YEAR.".
  $AB69,$09 Using #R$B081 print #R$AFAE at #N$4880 (screen buffer).
  $AB72,$01 Return.
N $AB73 Print the active player's score.
@ $AB73 label=Print_ActiveScore
  $AB73,$05 Point #REGhl at the last byte of #R$CB96, which has the highest
. digits.
  $AB78,$05 Call #R$CAB3 for the #N$03 bytes of the score.
  $AB7D,$01 Return.

g $AB7E Pointer To Active Player
@ $AB7E label=Active_Player
D $AB7E Points at the lives for whichever player is active, either #R$AB80 or
. #R$AB85.
W $AB7E,$02
N $AB80 1UP. The level goes up in twos, and the score is stored with the
. lowest digits first.
@ $AB80 label=1UP_Lives
  $AB80,$01 Lives.
@ $AB81 label=1UP_Level
  $AB81,$01 Level.
@ $AB82 label=1UP_Score
  $AB82,$03 Score.
N $AB85 2UP.
@ $AB85 label=2UP_Lives
  $AB85,$01 Lives.
@ $AB86 label=2UP_Level
  $AB86,$01 Level.
@ $AB87 label=2UP_Score
  $AB87,$03 Score.

g $AB8A Game Flags
@ $AB8A label=Game_Flags
D $AB8A #TABLE(default,centre,centre,centre,centre)
. { =h,c4 Bits }
. { =h 0 | =h 1 | =h 2 | =h 3 }
. { On High Score table/ Name entry | Name entry | Name entry | Name entry }
. { =h 4 | =h 5 | =h 6 | =h 7 }
. { Active player | Two player game | 1UP In-Play | 2UP In-Play }
. TABLE#
. Bits 0-3 are the letter counter while a name is being entered.
  $AB8A,$01

t $AB8B Messaging: Selection Screen
@ $AB8B label=Messaging_SelectControl
D $AB8B Each string uses #N$80 as a terminator (bit 7 is set).
  $AB8B,$20,$1F:$01 #FONT$E417,attr=$30,chars=$00(Please select method of control)(select-01)
@ $ABAB label=Messaging_SelectKeyboard
  $ABAB,$1D,$1C:$01 #FONT$E417,attr=$30,chars=$00(1 : Keyboard ( cursor keys ))(select-02)
@ $ABC8 label=Messaging_SelectKempston
  $ABC8,$16,$15:$01 #FONT$E417,attr=$30,chars=$00(2 : Kempston joystick)(select-03)
@ $ABDE label=Messaging_SelectInterface2
  $ABDE,$10,$0F:$01 #FONT$E417,attr=$30,chars=$00(3 : Interface 2)(select-04)
@ $ABEE label=Messaging_SelectCursor
  $ABEE,$1E,$1D:$01 #FONT$E417,attr=$30,chars=$00(4 : Cursor key type joysticks)(select-05)

t $AC0C Messaging: Situation Vacant
@ $AC0C label=Messaging_SituationVacant
  $AC0C,$83,$10,$14,$14,$20,$20,$0A:$01 #TABLE(default,centre)
. { #FONT$E417,attr=$30,chars=$00(SITUATION VACANT)(situation-vacant-1) }
. { #FONT$E417,attr=$30,chars=$00(                    )(situation-vacant-2) }
. { #FONT$E417,attr=$30,chars=$00(                    )(situation-vacant-2) }
. { #FONT$E417,attr=$30,chars=$00(Trashman required: must be alert)(situation-vacant-3) }
. { #FONT$E417,attr=$30,chars=$00(nimble footed, and able to  hold)(situation-vacant-4) }
. { #FONT$E417,attr=$30,chars=$00(his drink.)(situation-vacant-5) }
. TABLE#

t $AC8F Messaging: Enter Applicants Name
@ $AC8F label=Messaging_EnterName1UP
  $AC8F,$17 #FONT$E417,attr=$30,chars=$00(Enter applicants name &#40;)(applicant-name)
@ $ACA6 label=Name_1UP
  $ACA6,$08 1UP's name.
  $ACAE,$02,$01:$01 #FONT$E417,attr=$30,chars=$00(&#41;)(close-bracket)
@ $ACB0 label=Messaging_EnterName2UP
  $ACB0,$17 #FONT$E417,attr=$30,chars=$00(Enter applicants name &#40;)(applicant-name)
@ $ACC7 label=Name_2UP
  $ACC7,$08 2UP's name.
  $ACCF,$02,$01:$01 #FONT$E417,attr=$30,chars=$00(&#41;)(close-bracket)
@ $ACD1 label=Messaging_AnyMoreApplicants
  $ACD1,$21,$20:$01 #FONT$E417,attr=$30,chars=$00(Any more applicants             )(more-applicants)
@ $ACF2 label=Messaging_No
  $ACF2,$04,$03:$01 #FONT$E417,attr=$30,chars=$00(NO )(no)
@ $ACF6 label=Messaging_Yes
  $ACF6,$04,$03:$01 #FONT$E417,attr=$30,chars=$00(YES)(yes)

t $ACFA Messaging: Street Introduction
@ $ACFA label=Messaging_Trashman
  $ACFA,$0A,$09:$01 #FONT$E417,attr=$30,chars=$00(Trashman )(trashman)
@ $AD04 label=Messaging_GoCollect
  $AD04,$10,$0F:$01 #FONT$E417,attr=$30,chars=$00( go and collect)(go-collect)
@ $AD14 label=Messaging_BinsFrom
  $AD14,$0C,$0B:$01 #FONT$E417,attr=$30,chars=$00( bins from )(bins-from)

t $AD20 Messaging: News Flash
@ $AD20 label=Messaging_NewsFlash_Title
  $AD20,$0B,$0A:$01 #FONT$E417,attr=$30,chars=$00(NEWS FLASH)(news-flash)
@ $AD2B label=Messaging_NewsFlash_TrashmanKilled
  $AD2B,$14,$13:$01 #FONT$E417,attr=$30,chars=$00(Trashman killed in )(trashman-killed)
@ $AD3F label=Messaging_NewsFlash_Nominee
  $AD3F,$21,$20:$01 #FONT$E417,attr=$30,chars=$00(Nominee for TRASHMAN of the YEAR)(nominee)
@ $AD60 label=Messaging_NewsFlash_FredScrunge
  $AD60,$10,$0F:$01 #FONT$E417,attr=$30,chars=$00(Fred Scrunge, &#40;)(fred-scrunge)
@ $AD70 label=Messaging_NewsFlash_Leaves
  $AD70,$0A,$09:$01 #FONT$E417,attr=$30,chars=$00(&#41;, leaves)(leaves)
@ $AD7A label=Messaging_NewsFlash_Family
  $AD7A,$1E,$1D:$01 #FONT$E417,attr=$30,chars=$00(wife, 3 kids, and        pts.)(wife)

t $AD98 Messaging: Finished Street
@ $AD98 label=Messaging_FinishedStreet_GoodDaysWork
  $AD98,$21,$20:$01 #FONT$E417,attr=$30,chars=$00( Good days work  there, Trashman)(good-days)
@ $ADB9 label=Messaging_FinishedStreet_Tomorrow
  $ADB9,$4E,$18,$20,$15:$01 #TABLE(default,centre)
. { #FONT$E417,attr=$30,chars=$00(. Tomorrow we've another)(another-street-1) }
. { #FONT$E417,attr=$30,chars=$00(street for you.  Let's  see  how)(another-street-2) }
. { #FONT$E417,attr=$30,chars=$00(you fair on that one.)(another-street-3) }
. TABLE#

t $AE07 Messaging: Trashman Of The Year Nominations
@ $AE07 label=Messaging_Nominations
  $AE07,$21,$20:$01 #FONT$E417,attr=$30,chars=$00(TRASHMAN OF THE YEAR NOMINATIONS)(nominations)
@ $AE28 label=Messaging_Pts
  $AE28,$06,$05:$01 #FONT$E417,attr=$30,chars=$00( pts.)(pts)
N $AE2E Nothing uses these spaces.
  $AE2E,$05,$04:$01 #FONT$E417,attr=$30,chars=$00(    )(four-spaces)

t $AE33 Messaging: Slow Warning
@ $AE33 label=Messaging_SlowWarning_TooSlow
  $AE33,$3E,$0F,$20,$0E:$01 #TABLE(default,centre)
. { #FONT$E417,attr=$30,chars=$00(, you're  slow.)(complaints-1) }
. { #FONT$E417,attr=$30,chars=$00(We've had complaints  about your)(complaints-2) }
. { #FONT$E417,attr=$30,chars=$00(activities in )(complaints-3) }
. TABLE#
@ $AE71 label=Messaging_SlowWarning_More
  $AE71,$18,$17:$01 #FONT$E417,attr=$30,chars=$00( more and you're fired.)(more)

t $AE89 Messaging: YOU'RE FIRED!
@ $AE89 label=Messaging_Fired
  $AE89,$0E,$0D:$01 #FONT$E417,attr=$30,chars=$00(YOU'RE FIRED!)(fired)

t $AE97 Messaging: Trashman Of The Year
@ $AE97 label=Messaging_TrashmanOfTheYear
  $AE97,$55,$1A,$20,$1A:$01 #TABLE(default,centre)
. { #FONT$E417,attr=$30,chars=$00(&#40; for  some  unaccountable)(trashman-of-the-year-1) }
. { #FONT$E417,attr=$30,chars=$00(reason, you have been  nominated)(trashman-of-the-year-2) }
. { #FONT$E417,attr=$30,chars=$00(for TRASHMAN OF THE YEAR &#41;)(trashman-of-the-year-3) }
. TABLE#

t $AEEC Messaging: Go! Take Your Pts With You
@ $AEEC label=Messaging_Go
  $AEEC,$11,$10:$01 #FONT$E417,attr=$30,chars=$00( GO!  Take your )(go-1)
@ $AEFD label=Messaging_PtsWithYou
  $AEFD,$11,$10:$01 #FONT$E417,attr=$30,chars=$00( Pts  withyou.  )(go-2)

t $AF0E Messaging: Academy Of Trashmen Diploma
@ $AF0E label=Messaging_TrashmenDiploma
  $AF0E,$1C,$1B:$01 #FONT$E417,attr=$30,chars=$00(ACADEMY OF TRASHMEN DIPLOMA)(diploma)

t $AF2A Messaging: This Is To Certify
@ $AF2A label=Messaging_Diploma_Certify
  $AF2A,$19,$18:$01 #FONT$E417,attr=$30,chars=$00(This is to certify that )(certify-line-1)
@ $AF43 label=Messaging_Diploma_Completed
  $AF43,$20 #FONT$E417,attr=$30,chars=$00(has    completed  a  course   in)(certify-line-2)
  $AF63,$20 #FONT$E417,attr=$30,chars=$00(TRASHMANSHIP , and may  go forth)(certify-line-3)
  $AF83,$1B,$1A:$01 #FONT$E417,attr=$30,chars=$00(to rid the world of trash.)(certify-line-4)
@ $AF9E label=Messaging_Diploma_YourScore
  $AF9E,$10,$0F:$01 #FONT$E417,attr=$30,chars=$00(Your score was )(certify-line-5)
@ $AFAE label=Messaging_Diploma_Nomination
  $AFAE,$20 #FONT$E417,attr=$30,chars=$00(Your  success  has  given you  a)(certify-line-6)
  $AFCE,$20 #FONT$E417,attr=$30,chars=$00(well earned  nomination  for the)(certify-line-7)
  $AFEE,$1A,$19:$01 #FONT$E417,attr=$30,chars=$00(    TRASHMAN OF THE YEAR.)(certify-line-8)

g $B008 Game Over Flag
@ $B008 label=GameOver_Flag
D $B008 A flag to indicate if the game is still in-play, or what the reason for
. death is.
. #TABLE(default,centre,centre)
. { =h Value | =h Meaning }
. { #N$00 | Not "Game Over" }
. { Bit 0 set | Trashman has been killed }
. { Bit 1 set | The street is complete }
. { Bit 2 set | Out of time }
. TABLE#
  $B008,$01

t $B009 Messaging: Once
@ $B009 label=Messaging_Once
  $B009,$0A,$09:$01 #FONT$E417,attr=$30,chars=$00(.    Once)(once)

t $B013 Messaging: Twice
@ $B013 label=Messaging_Twice
  $B013,$0B,$0A:$01 #FONT$E417,attr=$30,chars=$00(.    Twice)(twice)

t $B01E Messaging: Number Of Bins To Collect
@ $B01E label=Messaging_Five
  $B01E,$05,$04:$01 #FONT$E417,attr=$30,chars=$00(five)(five)
@ $B023 label=Messaging_Six
  $B023,$04,$03:$01 #FONT$E417,attr=$30,chars=$00(six)(six)
@ $B027 label=Messaging_Seven
  $B027,$06,$05:$01 #FONT$E417,attr=$30,chars=$00(seven)(seven)
@ $B02D label=Messaging_Eight
  $B02D,$06,$05:$01 #FONT$E417,attr=$30,chars=$00(eight)(eight)
@ $B033 label=Messaging_Nine
  $B033,$05,$04:$01 #FONT$E417,attr=$30,chars=$00(nine)(nine)
@ $B038 label=Messaging_Ten
  $B038,$04,$03:$01 #FONT$E417,attr=$30,chars=$00(ten)(ten)
@ $B03C label=Messaging_Twelve
  $B03C,$07,$06:$01 #FONT$E417,attr=$30,chars=$00(twelve)(twelve)

g $B043 High Score Table
@ $B043 label=Table_HighScore
D $B043 The best score is first. Each score is stored with its lowest digits
. first.
T $B043,$09,$08:$01 Name.
  $B04C,$03,$01 Score.
L $B043,$0C,$04

w $B073 Table: Levels
@ $B073 label=Table_Levels
D $B073 Points to the data for each level.
  $B073,$02 Level #EVAL($01+(#PC-$B073)/$02):
. #R(#PEEK(#PC)+#PEEK(#PC+$01)*$100).
L $B073,$02,$07

c $B081 Print String
@ $B081 label=Print_String
D $B081 Prints a message in the game's own font. Bit 7 is set at the end of each
. message.
R $B081 DE Screen buffer address
R $B081 HL Pointer to the message
R $B081 O:DE Screen buffer address after the message
  $B081,$01 Fetch the first letter of the message.
@ $B082 label=Print_String_Loop
  $B082,$02 Stash the screen address and the message pointer on the stack.
N $B084 The font starts at #N$20 (ASCII "space"), so its base address is #N$0100
. bytes earlier than #R$E417.
  $B084,$0B Point #REGhl at the font graphics for this letter.
  $B08F,$02 Set a counter for the #N$08 pixel lines in a letter.
@ $B091 label=Print_String_Copy
  $B091,$02 Copy one pixel line of the letter to the screen.
  $B093,$01 Move on to the next pixel line of the letter.
  $B094,$01 Move down one pixel line on the screen.
  $B095,$02 Decrease the line counter by one and loop back to #R$B091 until the
. letter is printed.
  $B097,$02 Restore the message pointer and the screen address from the stack.
  $B099,$01 Move right one character.
  $B09A,$02 Fetch the next letter of the message.
  $B09C,$03 Return if this is the end of the message.
  $B09F,$02 Jump to #R$B082.

c $B0A1 Start Game
@ $B0A1 label=Start_Game
D $B0A1 Plays one street. This returns when it's been finished, when the time
. has run out, or when Trashman has been killed.
N $B0A1 The first thing to happen is scrolling forward to the first pair of
. houses, so start one section before #R$C38D.
  $B0A1,$0A Write the address #N$18 bytes before #R$C38D to *#R$C277.
  $B0AB,$03 Call #R$B0EA.
  $B0AE,$03 Call #R$BB36.
  $B0B1,$04 Point #REGix at #R$C36E.
  $B0B5,$03 Fetch Trashman's direction and flags.
  $B0B8,$03 Call #R$B591.
N $B0BB This runs once for every frame, as #R$CB9C waits for the next one.
@ $B0BB label=Street_Loop
  $B0BB,$03 Call #R$CB9C.
  $B0BE,$03 Call #R$B44A.
  $B0C1,$03 Call #R$BCB7.
  $B0C4,$03 Call #R$B416.
  $B0C7,$03 Call #R$B3F0.
  $B0CA,$03 Call #R$CB0A.
  $B0CD,$03 Call #R$BF50.
  $B0D0,$03 Call #R$B724.
  $B0D3,$03 Call #R$BFEC.
  $B0D6,$03 Call #R$BD48.
  $B0D9,$03 Call #R$BD0D.
  $B0DC,$03 Call #R$BADD.
  $B0DF,$03 Call #R$BD89.
  $B0E2,$03 Call #R$BB73.
  $B0E5,$03 Call #R$B12B.
  $B0E8,$02 Jump to #R$B0BB.

c $B0EA Create Play Window
@ $B0EA label=Play_Window
D $B0EA Clears the screen, and prints the headings around the edge of it.
N $B0EA #PUSHS #SIM(start=$A5AC,stop=$A5B5)#SIM(start=$A5B8,stop=$A5BE)
. #SIM(start=$B0EA,stop=$B122)
. #UDGTABLE
. { #SCR$02(play-window) }
. UDGTABLE# #POPS
  $B0EA,$0D Write #N$00 to #N$1800 bytes from #N$4000 (screen buffer).
  $B0F7,$06 Call #R$B123 for the top two lines at #N$5800 (attribute buffer).
  $B0FD,$06 Call #R$B123 for the bottom two lines at #N$5AC0 (attribute buffer).
  $B103,$04 Set the border colour to #INK$06.
N $B107 Print "Score".
  $B107,$09 Using #R$B081 print #R$C1F5 at #N$4001 (screen buffer).
N $B110 Print "Bonus".
  $B110,$09 Using #R$B081 print #R$C1EF at #N$401A (screen buffer).
N $B119 Print the street name.
  $B119,$09 Using #R$B081 print #R$C280 at #N$4009 (screen buffer).
  $B122,$01 Return.

c $B123 Paint Background Yellow
@ $B123 label=Paint_Yellow
D $B123 Paints two whole lines #COLOUR$30.
R $B123 HL Attribute buffer address
  $B123,$02 Set a counter for the #N$40 character blocks in two lines.
@ $B125 label=Paint_Yellow_Loop
  $B125,$02 Write #COLOUR$30 to this character block.
  $B127,$01 Move right one character block.
  $B128,$02 Decrease the counter by one and loop back to #R$B125 until both
. lines are painted.
  $B12A,$01 Return.

c $B12B Update Time
@ $B12B label=Update_Time
D $B12B Takes a unit off the time left every #N$19 calls, or on every other call
. while Trashman is walking on the grass.
  $B12B,$04 Decrease *#R$B146 by one.
  $B12F,$03 Fetch *#R$C386.
  $B132,$02 Jump to #R$B140 if the counter isn't zero.
  $B134,$02 Test whether Trashman is on the grass.
  $B136,$02 Reset the counter to #N$02.
  $B138,$02 Jump to #R$B13C if Trashman is on the grass.
  $B13A,$02 Reset the counter to #N$19 instead.
@ $B13C label=Update_Time_Tick
  $B13C,$03 Call #R$CB40.
  $B13F,$01 Return.
N $B140 The counter is still running, but don't wait for it on the grass.
@ $B140 label=Update_Time_TestGrass
  $B140,$03 Return if Trashman isn't on the grass.
  $B143,$02 Set the counter to #N($01), so that it runs out on the next call.
  $B145,$01 Return.

g $B146 Timer Display Counter
@ $B146 label=Timer_DisplayCounter
D $B146 Counts down to when the next unit is taken off the time (see #R$B12B).
  $B146,$01

c $B147 Copy House Attributes
@ $B147 label=Copy_HouseAttributes
D $B147 Copies the attributes for the houses on screen into the shadow buffer.
. There are #N$14 rows: the bottom of the next section of the street, all of
. this section, then the top of the previous section. Each picture has #N$0180
. bytes of tile addresses, followed by #N$10 attributes for each of its #N$0C
. rows.
N $B147 Copy the left side of the street.
  $B147,$04 Point #REGix at the current section of the street (*#R$C277).
  $B14B,$06 Fetch the address of the next picture.
  $B151,$04 Point at the attributes for its last four rows.
  $B155,$03 Point #REGde at #R$7840.
  $B158,$03 Set the size to #N$04 rows of #N$10 columns.
  $B15B,$03 Call #R$B1B2.
  $B15E,$06 Fetch the address of the current picture.
  $B164,$04 Point at its attributes.
  $B168,$03 Set the size to #N$0C rows of #N$10 columns.
  $B16B,$03 Call #R$B1B2.
  $B16E,$06 Fetch the address of the previous picture.
  $B174,$04 Point at its attributes.
  $B178,$03 Set the size to #N$04 rows of #N$10 columns.
  $B17B,$03 Call #R$B1B2.
N $B17E Copy the right side of the street, starting from the right-hand edge of
. the screen.
  $B17E,$06 Fetch the address of the next picture.
  $B184,$04 Point at the attributes for its last four rows.
  $B188,$03 Point #REGde at #R$7840(#N$785F).
  $B18B,$03 Set the size to #N$04 rows of #N$10 columns.
  $B18E,$03 Call #R$B1C3.
  $B191,$06 Fetch the address of the current picture.
  $B197,$04 Point at its attributes.
  $B19B,$03 Set the size to #N$0C rows of #N$10 columns.
  $B19E,$03 Call #R$B1C3.
  $B1A1,$06 Fetch the address of the previous picture.
  $B1A7,$04 Point at its attributes.
  $B1AB,$03 Set the size to #N$04 rows of #N$10 columns.
  $B1AE,$03 Call #R$B1C3.
  $B1B1,$01 Return.

c $B1B2 Copy Attributes
@ $B1B2 label=Copy_Attributes
D $B1B2 Copies a block of attributes into the shadow buffer.
R $B1B2 B Number of rows
R $B1B2 C Number of columns
R $B1B2 DE Destination in the shadow buffer
R $B1B2 HL Source data
  $B1B2,$02 Stash the size and the destination on the stack.
  $B1B4,$04 Copy one row of attributes.
  $B1B8,$01 Point #REGde at the next row of source data (via #REGhl).
  $B1B9,$01 Restore the start of this row from the stack.
  $B1BA,$04 Move down one row in the shadow buffer.
  $B1BE,$01 Switch the source and destination pointers back.
  $B1BF,$01 Restore the size from the stack.
  $B1C0,$02 Decrease the row counter by one and loop back to #R$B1B2 until every
. row is copied.
  $B1C2,$01 Return.

c $B1C3 Copy Mirrored Attributes
@ $B1C3 label=Copy_MirroredAttributes
D $B1C3 Copies a block of attributes into the shadow buffer, but flipped from
. left to right.
R $B1C3 B Number of rows
R $B1C3 C Number of columns
R $B1C3 DE Right-hand end of the destination in the shadow buffer
R $B1C3 HL Source data
  $B1C3,$02 Stash the size and the destination on the stack.
@ $B1C5 label=Copy_MirroredAttributes_Loop
  $B1C5,$02 Copy one attribute.
  $B1C7,$01 Move left one column in the shadow buffer.
  $B1C8,$01 Move on to the next attribute in the source data.
  $B1C9,$03 Decrease the column counter by one and jump back to #R$B1C5 until
. the row is done.
  $B1CC,$01 Point #REGde at the next row of source data (via #REGhl).
  $B1CD,$01 Restore the end of this row from the stack.
  $B1CE,$04 Move down one row in the shadow buffer.
  $B1D2,$01 Switch the source and destination pointers back.
  $B1D3,$01 Restore the size from the stack.
  $B1D4,$02 Decrease the row counter by one and loop back to #R$B1C3 until every
. row is copied.
  $B1D6,$01 Return.

c $B1D7 Place Bin
@ $B1D7 label=Place_Bin
D $B1D7 Adds a house's bin to the shadow buffer, unless Trashman has taken it.
R $B1D7 IX Pointer to the bin's position, in the data for the house
  $B1D7,$06 Fetch the position of the bin.
  $B1DD,$02 Jump to #R$B1F2.
N $B1DF This is used for the next section of the street, which is #N$0C rows
. further up. The bin might not be on the screen yet.
@ $B1DF label=Place_NextBin
  $B1DF,$06 Fetch the position of the bin.
  $B1E5,$04 Move this up by #N$0C rows.
  $B1E9,$01 Stash the position on the stack.
  $B1EA,$06 Compare it with the top of the playarea.
  $B1F0,$01 Restore the position from the stack.
  $B1F1,$01 Return if the bin is above the top of the playarea.
@ $B1F2 label=Place_Bin_TestTaken
  $B1F2,$05 Return if the bin has been taken.
  $B1F7,$04 Move down one row, as the bin is on the ground.
  $B1FB,$03 Call #R$C144.
  $B1FE,$09 Write the address of the bin tile.
  $B207,$01 Return.

c $B208 Copy House Tiles
@ $B208 label=Copy_HouseTiles
D $B208 Copies the tile addresses for the houses on screen into the shadow
. buffer, and adds the bins. The rows are the same as for #R$B147.
N $B208 Copy the left side of the street.
  $B208,$04 Point #REGix at the current section of the street (*#R$C277).
  $B20C,$06 Fetch the address of the next picture.
  $B212,$04 Point at its last four rows.
  $B216,$03 Point #REGde at #R$7080.
  $B219,$03 Set the size to #N$04 rows of #N$20 bytes.
  $B21C,$03 Call #R$B293.
  $B21F,$02 Stash the street pointer on the stack.
  $B221,$05 Point #REGix at the bin for the next house.
  $B226,$03 Call #R$B1DF.
  $B229,$02 Restore the street pointer from the stack.
  $B22B,$06 Fetch the address of the current picture.
  $B231,$03 Set the size to #N$0C rows of #N$20 bytes.
  $B234,$03 Call #R$B293.
  $B237,$02 Stash the street pointer on the stack.
  $B239,$05 Point #REGix at the bin for the current house.
  $B23E,$03 Call #R$B1D7.
  $B241,$02 Restore the street pointer from the stack.
  $B243,$06 Fetch the address of the previous picture.
  $B249,$03 Set the size to #N$04 rows of #N$20 bytes.
  $B24C,$03 Call #R$B293.
N $B24F Copy the right side of the street, starting from the right-hand edge of
. the screen.
  $B24F,$06 Fetch the address of the next picture.
  $B255,$04 Point at its last four rows.
  $B259,$03 Point #REGde at #R$7080(#N$70BF).
  $B25C,$03 Set the size to #N$04 rows of #N$10 tiles.
  $B25F,$03 Call #R$B2A4.
  $B262,$02 Stash the street pointer on the stack.
  $B264,$05 Point #REGix at the bin for the next house.
  $B269,$03 Call #R$B1DF.
  $B26C,$02 Restore the street pointer from the stack.
  $B26E,$06 Fetch the address of the current picture.
  $B274,$03 Set the size to #N$0C rows of #N$10 tiles.
  $B277,$03 Call #R$B2A4.
  $B27A,$02 Stash the street pointer on the stack.
  $B27C,$05 Point #REGix at the bin for the current house.
  $B281,$03 Call #R$B1D7.
  $B284,$02 Restore the street pointer from the stack.
  $B286,$06 Fetch the address of the previous picture.
  $B28C,$03 Set the size to #N$04 rows of #N$10 tiles.
  $B28F,$03 Call #R$B2A4.
  $B292,$01 Return.

c $B293 Copy Playarea
@ $B293 label=Copy_Playarea
D $B293 Copies a block of tile addresses into the shadow buffer. Each tile is a
. two-byte address, so a row of the shadow buffer is #N$40 bytes long.
R $B293 B Number of rows
R $B293 C Number of bytes in each row
R $B293 DE Destination in the shadow buffer
R $B293 HL Source data
  $B293,$02 Stash the size and the destination on the stack.
  $B295,$04 Copy one row of tile addresses.
  $B299,$01 Point #REGde at the next row of source data (via #REGhl).
  $B29A,$01 Restore the start of this row from the stack.
  $B29B,$04 Move down one row in the shadow buffer.
  $B29F,$01 Switch the source and destination pointers back.
  $B2A0,$01 Restore the size from the stack.
  $B2A1,$02 Decrease the row counter by one and loop back to #R$B293 until every
. row is copied.
  $B2A3,$01 Return.

c $B2A4 Copy Mirrored Playarea
@ $B2A4 label=Copy_MirroredPlayarea
D $B2A4 Copies a block of tile addresses into the shadow buffer, but flipped
. from left to right. This lets the houses on both sides of the street share the
. same data. Each row is written backwards, and the tiles are swapped for the
. mirrored versions which are #N$0400 bytes further on.
R $B2A4 B Number of rows
R $B2A4 C Number of tiles in each row
R $B2A4 DE Right-hand end of the destination in the shadow buffer
R $B2A4 HL Source data
  $B2A4,$02 Stash the size and the destination on the stack.
@ $B2A6 label=Copy_MirroredPlayarea_Loop
  $B2A6,$02 Fetch the high byte of the tile address.
  $B2A8,$02,b$01 Flip bit 2 to use the mirrored version of the tile.
  $B2AA,$01 Store the high byte.
  $B2AB,$04 Copy the low byte of the tile address.
  $B2AF,$02 Move on to the next tile in the source data.
  $B2B1,$01 Move left to the previous tile in the shadow buffer.
  $B2B2,$03 Decrease the tile counter by one and jump back to #R$B2A6 until the
. row is done.
  $B2B5,$01 Point #REGde at the next row of source data (via #REGhl).
  $B2B6,$01 Restore the end of this row from the stack.
  $B2B7,$04 Move down one row in the shadow buffer.
  $B2BB,$01 Switch the source and destination pointers back.
  $B2BC,$01 Restore the size from the stack.
  $B2BD,$02 Decrease the row counter by one and loop back to #R$B2A4 until every
. row is copied.
  $B2BF,$01 Return.

c $B2C0 Restore Background Attributes
@ $B2C0 label=Restore_BackgroundAttributes
D $B2C0 Removes a character's colours from where it was last drawn, by copying
. the attributes of the street back from the shadow buffer.
R $B2C0 IX Pointer to the character's data
E $B2C0 Continue on to #R$B2D1.
  $B2C0,$06 Fetch the previous attribute buffer address.
  $B2C6,$06 Fetch the previous width and height.
  $B2CC,$03 Point #REGix at the attribute buffer address (using the stack).
  $B2CF,$02 Set bit 5 of #REGh to change the source to a shadow buffer address.

c $B2D1 Copy Attributes To Screen
@ $B2D1 label=Copy_AttributesToScreen
D $B2D1 Copies a block of attributes from the shadow buffer to the screen, one
. column at a time.
R $B2D1 B Height
R $B2D1 C Width
R $B2D1 HL Source in the shadow buffer
R $B2D1 IX Destination in the attribute buffer
  $B2D1,$03 Set the distance to the next row of attributes to
. #N($0020,$04,$04).
  $B2D4,$04 Stash the source, the destination and the size on the stack.
@ $B2D8 label=Copy_AttributesToScreen_Loop
M $B2D8,$06 Copy this attribute without bit 7, which marks an obstacle.
  $B2D8,$01 Fetch the attribute.
  $B2D9,$02,b$01 Keep only bits 0-6.
  $B2DB,$03 Write the result to the screen.
  $B2DE,$03 Move both of the pointers down one row.
  $B2E1,$02 Decrease the row counter by one and loop back to #R$B2D8 until the
. column is done.
  $B2E3,$04 Restore the size, the destination and the source from the stack.
  $B2E7,$03 Move both of the pointers right one column.
  $B2EA,$03 Decrease the column counter by one and jump back to #R$B2D1 until
. every column is done.
  $B2ED,$01 Return.

c $B2EE Draw Street Object Attributes
@ $B2EE label=Draw_StreetObjectAttributes
D $B2EE Colours one of the objects from #R$C293, leaving out any block which is
. protected by #R$BADD.
R $B2EE IX Pointer to the object's data
  $B2EE,$06 Fetch the object's attribute buffer address.
  $B2F4,$06 Fetch the object's width and height.
  $B2FA,$03 Point #REGix at the attribute buffer address (using the stack).
  $B2FD,$02 Set bit 5 of #REGh to change the source to a shadow buffer address.
@ $B2FF label=Draw_StreetObjectAttributes_Column_Loop
  $B2FF,$03 Set the distance to the next row of attributes to
. #N($0020,$04,$04).
  $B302,$04 Stash the source, the destination and the size on the stack.
@ $B306 label=Draw_StreetObjectAttributes_Row_Loop
  $B306,$01 Fetch the attribute.
  $B307,$04 Jump to #R$B312 if this block is protected.
  $B30B,$02,b$01 Keep only bits 0-5 (the INK and PAPER).
  $B30D,$02,b$01 Set bit 6 to make it BRIGHT.
  $B30F,$03 Write the result to the screen.
@ $B312 label=Draw_StreetObjectAttributes_Next
  $B312,$03 Move both of the pointers down one row.
  $B315,$02 Decrease the row counter by one and loop back to #R$B306 until the
. column is done.
  $B317,$04 Restore the size, the destination and the source from the stack.
  $B31B,$03 Move both of the pointers right one column.
  $B31E,$03 Decrease the column counter by one and jump back to #R$B2FF until
. every column is done.
  $B321,$01 Return.

c $B322 Draw Street Object Tiles
@ $B322 label=Draw_StreetObjectTiles
D $B322 Draws the tiles for one of the objects from #R$C293, leaving out any
. block which is protected by #R$BADD.
R $B322 IX Pointer to the object's data
M $B322,$0C Point #REGhl at the object's tile addresses in the shadow buffer.
  $B322,$03 Fetch the low byte of the attribute buffer address.
  $B325,$03 Fetch the high byte of the attribute buffer address.
  $B328,$02,b$01 Keep only bits 0-1.
  $B32A,$02,b$01 Set bits 3-5.
  $B32C,$01 Copy the result into #REGh.
  $B32D,$01 Double the address.
  $B32E,$06 Fetch the object's screen buffer address.
  $B334,$03 Fetch the object's height.
  $B337,$03 Fetch the object's width.
@ $B33A label=Draw_StreetObjectTiles_Column_Loop
  $B33A,$03 Stash the size, the screen address and the tile pointer on the
. stack.
@ $B33D label=Draw_StreetObjectTiles_Row_Loop
  $B33D,$01 Stash the tile pointer on the stack again, for moving down a row.
  $B33E,$03 Fetch the tile address.
  $B341,$04 Jump to #R$B36E if this block is protected.
  $B345,$01 Finish pointing #REGhl at the tile.
  $B346,$02 Set a counter for the #N$08 pixel lines in a tile.
@ $B348 label=Draw_StreetObjectTiles_Tile_Loop
  $B348,$02 Copy one pixel line of the tile to the screen.
  $B34A,$01 Move on to the next pixel line of the tile.
  $B34B,$01 Move down one pixel line on the screen.
  $B34C,$02 Decrease the line counter by one and loop back to #R$B348 until the
. tile is drawn.
@ $B34E label=Draw_StreetObjectTiles_NextRow
  $B34E,$03 Decrease the row counter by one and jump to #R$B364 if the column is
. done.
  $B351,$04 Move the screen address down one row.
  $B355,$02 Jump to #R$B35B if this moved into the next screen third.
  $B357,$04 Go back to the top line of the character block.
@ $B35B label=Draw_StreetObjectTiles_NextTile
  $B35B,$01 Restore the tile pointer from the stack.
  $B35C,$06 Move the tile pointer down one row, keeping the row counter.
  $B362,$02 Jump back to #R$B33D.
N $B364 The column is done, so move on to the next one.
@ $B364 label=Draw_StreetObjectTiles_NextColumn
  $B364,$04 Restore the tile pointer, the screen address and the size from the
. stack.
  $B368,$01 Move the screen address right one column.
  $B369,$02 Move the tile pointer right one tile.
  $B36B,$02 Decrease the column counter by one and loop back to #R$B33A until
. every column is done.
  $B36D,$01 Return.
N $B36E This block is protected, so skip it. The screen address still has to end
. up where it would have been after drawing the tile.
@ $B36E label=Draw_StreetObjectTiles_Skip
  $B36E,$04 Move the screen address down by #N$08 pixel lines.
  $B372,$02 Jump to #R$B34E.

c $B374 Restore Background Tiles
@ $B374 label=Restore_BackgroundTiles
D $B374 Erases a character from where it was last drawn, by drawing the tiles of
. the street over it.
R $B374 IX Pointer to the character's data
E $B374 Continue on to #R$B38C.
M $B374,$0C Point #REGhl at the matching tile addresses in the shadow buffer.
  $B374,$03 Fetch the low byte of the previous attribute buffer address.
  $B377,$03 Fetch the high byte of the previous attribute buffer address.
  $B37A,$02,b$01 Keep only bits 0-1.
  $B37C,$02,b$01 Set bits 3-5.
  $B37E,$01 Copy the result into #REGh.
  $B37F,$01 Double the address.
  $B380,$06 Fetch the previous screen buffer address.
  $B386,$06 Fetch the previous height and width.

c $B38C Copy Tiles To Screen
@ $B38C label=Copy_TilesToScreen
D $B38C Draws a block of tiles from the shadow buffer to the screen, one column
. at a time.
R $B38C B Width
R $B38C C Height
R $B38C DE Destination in the screen buffer
R $B38C HL Pointer to the tile addresses in the shadow buffer
  $B38C,$03 Stash the size, the screen address and the tile pointer on the
. stack.
@ $B38F label=Copy_TilesToScreen_Row_Loop
  $B38F,$01 Stash the tile pointer on the stack again, for moving down a row.
  $B390,$03 Fetch the tile address.
  $B393,$02 Set bit 7 of the address, as #R$BADD might have reset it.
  $B395,$01 Finish pointing #REGhl at the tile.
  $B396,$02 Set a counter for the #N$08 pixel lines in a tile.
@ $B398 label=Copy_TilesToScreen_Tile_Loop
  $B398,$02 Copy one pixel line of the tile to the screen.
  $B39A,$01 Move on to the next pixel line of the tile.
  $B39B,$01 Move down one pixel line on the screen.
  $B39C,$02 Decrease the line counter by one and loop back to #R$B398 until the
. tile is drawn.
  $B39E,$03 Decrease the row counter by one and jump to #R$B3B4 if the column is
. done.
  $B3A1,$04 Move the screen address down one row.
  $B3A5,$02 Jump to #R$B3AB if this moved into the next screen third.
  $B3A7,$04 Go back to the top line of the character block.
@ $B3AB label=Copy_TilesToScreen_NextTile
  $B3AB,$01 Restore the tile pointer from the stack.
  $B3AC,$06 Move the tile pointer down one row, keeping the row counter.
  $B3B2,$02 Jump back to #R$B38F.
N $B3B4 The column is done, so move on to the next one.
@ $B3B4 label=Copy_TilesToScreen_NextColumn
  $B3B4,$04 Restore the tile pointer, the screen address and the size from the
. stack.
  $B3B8,$01 Move the screen address right one column.
  $B3B9,$02 Move the tile pointer right one tile.
  $B3BB,$02 Decrease the column counter by one and loop back to #R$B38C until
. every column is done.
  $B3BD,$01 Return.

c $B3BE Place Parked Cars
@ $B3BE label=Place_ParkedCars
D $B3BE Adds the parked cars to the shadow buffer. They never move, so this is
. only needed when the street has scrolled.
  $B3BE,$04 Point #REGix at #R$C2EE.
  $B3C2,$02 Set a counter for the #N$08 parked cars.
@ $B3C4 label=Place_ParkedCars_Loop
  $B3C4,$01 Stash the car counter on the stack.
  $B3C5,$08 Jump to #R$B3E7 if this car isn't on the screen.
  $B3CD,$03 Call #R$C057.
  $B3D0,$08 Point #REGhl at the car's attributes in the shadow buffer.
  $B3D8,$03 Set the distance to the next row to #N($001F,$04,$04), which is
. one row less the column moved across.
  $B3DB,$03 Fetch the height of the car.
N $B3DE Moving traffic is always drawn BRIGHT, so do the same for the parked
. cars.
@ $B3DE label=Place_ParkedCars_Bright_Loop
  $B3DE,$02 Make the left column BRIGHT.
  $B3E0,$03 Make the right column BRIGHT.
  $B3E3,$01 Move down one row.
  $B3E4,$03 Decrease the row counter by one and jump back to #R$B3DE until the
. whole car is done.
@ $B3E7 label=Place_ParkedCars_Next
  $B3E7,$05 Move to the next car (each object is #N$0D bytes long).
  $B3EC,$01 Restore the car counter from the stack.
  $B3ED,$02 Decrease the car counter by one and loop back to #R$B3C4 until every
. car has been checked.
  $B3EF,$01 Return.

c $B3F0 Draw Street Objects
@ $B3F0 label=Draw_StreetObjects
D $B3F0 Draws the traffic, the dustcart and the pavement bikes.
  $B3F0,$04 Point #REGix at #R$C293.
  $B3F4,$02 Set a counter for the #N$07 street objects.
@ $B3F6 label=Draw_StreetObjects_Loop
  $B3F6,$01 Stash the object counter on the stack.
  $B3F7,$09 Call #R$B409 if this object is on the screen.
  $B400,$05 Move to the next object (each one is #N$0D bytes long).
  $B405,$01 Restore the object counter from the stack.
  $B406,$02 Decrease the object counter by one and loop back to #R$B3F6 until
. every object has been checked.
  $B408,$01 Return.
N $B409 Draw one object.
@ $B409 label=Draw_StreetObject
  $B409,$02 Stash the object pointer on the stack.
  $B40B,$03 Call #R$B2EE.
  $B40E,$02 Restore the object pointer from the stack.
  $B410,$03 Call #R$B322.
  $B413,$02 Set #REGa to #N($17), though nothing uses this.
  $B415,$01 Return.

c $B416 Draw Trashman
@ $B416 label=Draw_Trashman
D $B416 Erases Trashman from where he was, then draws him in his new position.
. If he's just gone into a house, then he's only erased.
  $B416,$04 Point #REGix at #R$C36E.
  $B41A,$06 Jump to #R$B425 if Trashman isn't inside a house.
  $B420,$05 Return if he's already been erased.
@ $B425 label=Draw_Trashman_Erase
  $B425,$04 Clear the "already erased" flag.
  $B429,$03 Call #R$B2C0.
  $B42C,$04 Point #REGix back at #R$C36E.
  $B430,$03 Call #R$B374.
  $B433,$06 Jump to #R$B440 if Trashman is hidden.
  $B439,$03 Call #R$B4B8.
  $B43C,$03 Call #R$B469.
  $B43F,$01 Return.
N $B440 Trashman is hidden, so there's nothing to draw. While he's inside a
. house there's nothing to erase next time either.
@ $B440 label=Draw_Trashman_Hidden
  $B440,$05 Return if Trashman isn't inside a house.
  $B445,$04 Set the "already erased" flag.
  $B449,$01 Return.

c $B44A Draw Dog
@ $B44A label=Draw_Dog
D $B44A Erases the dog from where it was, then draws it in its new position.
  $B44A,$04 Point #REGix at #R$C356.
  $B44E,$05 Return if the dog isn't awake.
  $B453,$03 Call #R$B2C0.
  $B456,$04 Point #REGix back at #R$C356.
  $B45A,$03 Call #R$B374.
  $B45D,$05 Return if the dog is hidden.
  $B462,$03 Call #R$B4B8.
  $B465,$03 Call #R$B469.
  $B468,$01 Return.

c $B469 Draw Character Sprite
@ $B469 label=Draw_CharacterSprite
D $B469 Draws Trashman or the dog on to the screen, one column at a time. Every
. sprite byte is stored as a mask followed by the graphic.
R $B469 IX Pointer to the character's data
  $B469,$06 Fetch the screen buffer address.
  $B46F,$06 Fetch the address of the sprite graphics.
  $B475,$04 Set the row counter to one less than the height, as this marks when
. the bottom row is reached.
  $B479,$03 Fetch the width.
@ $B47C label=Draw_CharacterSprite_Column_Loop
  $B47C,$03 Stash the size, the screen address and the graphics pointer on the
. stack.
@ $B47F label=Draw_CharacterSprite_Row_Loop
  $B47F,$02 Set a counter for the #N$08 pixel lines in a character block.
@ $B481 label=Draw_CharacterSprite_Line_Loop
  $B481,$01 Fetch what's on the screen.
  $B482,$02 Apply the mask.
  $B484,$01 Merge in the graphic.
  $B485,$01 Write the result to the screen.
  $B486,$01 Move on to the next mask.
  $B487,$01 Move down one pixel line on the screen.
  $B488,$02 Decrease the line counter by one and loop back to #R$B481 until the
. character block is done.
  $B48A,$04 Decrease the row counter by one and jump to #R$B4A2 if that was the
. bottom row.
  $B48E,$02 Jump to #R$B496 if the next row isn't the bottom one.
N $B490 The bottom row is next. #R$B4B8 has already worked out whether this
. column should have one, and left the answers at the top of the character's
. flags.
  $B490,$06 Jump to #R$B4A2 if this column doesn't have a bottom row.
@ $B496 label=Draw_CharacterSprite_NextRow
  $B496,$04 Move the screen address down one row.
  $B49A,$02 Jump to #R$B47F if this moved into the next screen third.
  $B49C,$04 Go back to the top line of the character block.
  $B4A0,$02 Jump to #R$B47F.
N $B4A2 The column is done, so move on to the next one.
@ $B4A2 label=Draw_CharacterSprite_NextColumn
  $B4A2,$01 Restore the graphics pointer from the stack.
  $B4A3,$06 Move this on by the length of a sprite column.
  $B4A9,$01 Restore the screen address from the stack.
  $B4AA,$01 Move right one column.
  $B4AB,$01 Restore the size from the stack.
  $B4AC,$02 Decrease the column counter by one and loop back to #R$B47C until
. every column is done.
N $B4AE Move the character's flags back to where they should be.
  $B4AE,$03 Fetch the width.
@ $B4B1 label=Draw_CharacterSprite_RestoreFlags_Loop
  $B4B1,$04 Shift the flags right by one bit.
  $B4B5,$02 Decrease the column counter by one and loop back to #R$B4B1 until
. the flags are restored.
  $B4B7,$01 Return.

c $B4B8 Colour Character
@ $B4B8 label=Colour_Character
D $B4B8 Changes the INK where Trashman or the dog is about to be drawn, but
. keeps the PAPER of the street. The bottom row of each column is left out where
. it's over plain grass, or over PAPER #INK$05. These decisions are passed on to
. #R$B469 in the top bits of the character's flags, one for each column.
R $B4B8 IX Pointer to the character's data
  $B4B8,$03 Fetch the width.
  $B4BB,$06 Fetch the attribute buffer address.
  $B4C1,$03 Set the distance to the next row of attributes to
. #N($0020,$04,$04).
@ $B4C4 label=Colour_Character_Column_Loop
  $B4C4,$01 Stash the attribute buffer address on the stack.
  $B4C5,$04 Set the row counter to one less than the height, as this marks when
. the bottom row is reached.
@ $B4C9 label=Colour_Character_Row_Loop
  $B4C9,$01 Fetch the attribute.
  $B4CA,$02,b$01 Keep only bits 3-6 (the PAPER and BRIGHT).
  $B4CC,$03 Merge in the character's colour.
  $B4CF,$01 Write the result to the screen.
  $B4D0,$01 Move down one row.
  $B4D1,$04 Decrease the row counter by one and jump to #R$B4EE if that was the
. bottom row.
  $B4D5,$02 Jump to #R$B4C9 if the next row isn't the bottom one.
N $B4D7 The bottom row is next, so see what it's over.
  $B4D7,$01 Fetch the attribute.
  $B4D8,$04 Jump to #R$B4E9 if this is plain grass (#COLOUR$20).
  $B4DC,$02,b$01 Keep only bits 0-5 (the INK and PAPER).
  $B4DE,$04 Jump to #R$B4E9 if this is #COLOUR$28.
  $B4E2,$05 Rotate a clear bit into the flags, as this column has a bottom row.
  $B4E7,$02 Jump to #R$B4C9 to colour it.
N $B4E9 The bottom row should be left alone.
@ $B4E9 label=Colour_Character_SkipBottomRow
  $B4E9,$05 Rotate a set bit into the flags, as this column doesn't have a
. bottom row.
@ $B4EE label=Colour_Character_NextColumn
  $B4EE,$01 Restore the attribute buffer address from the stack.
  $B4EF,$01 Move right one column.
  $B4F0,$02 Decrease the column counter by one and loop back to #R$B4C4 until
. every column is done.
N $B4F2 Rotate the new bits around to the top, which also puts the character's
. other flags back where they were.
  $B4F2,$03 Fetch the width.
@ $B4F5 label=Colour_Character_RotateFlags_Loop
  $B4F5,$04 Rotate the flags right by one bit.
  $B4F9,$02 Decrease the column counter by one and loop back to #R$B4F5 until
. there's been one rotation for each column.
  $B4FB,$01 Return.

c $B4FC Scroll Street Back
@ $B4FC label=Scroll_StreetBack
D $B4FC Scrolls the street by #N$0C rows when Trashman gets close to the bottom
. of the screen, which takes him back towards the start of the street.
R $B4FC B Trashman's new direction and flags
R $B4FC IX Pointer to Trashman's data
  $B4FC,$06 Return if Trashman is already at the start of the street (row #N$03
. or lower).
  $B502,$06 Call #R$B64C to go back by two houses (#N$18 bytes).
  $B508,$08 Subtract #N$0C from *#R$C276.
  $B510,$10 Move Trashman's position up by #N$0C rows, so that he stays in the
. same place on the street.
  $B520,$03 Store Trashman's direction and flags.
  $B523,$01 Discard the return address, as this finishes by jumping back into
. the game loop.
  $B524,$03 Call #R$B8A6.
N $B527 The parked cars move up the screen along with the street.
  $B527,$04 Point #REGix at #R$C2EE.
  $B52B,$02 Set a counter for the #N$08 parked cars.
  $B52D,$03 Set the distance to the next car to #N($000D,$04,$04).
@ $B530 label=Scroll_StreetBack_ParkedCars_Loop
  $B530,$08 Add #N$0C to the car's position.
  $B538,$02 Move to the next car.
  $B53A,$02 Decrease the car counter by one and loop back to #R$B530 until every
. car has been moved.
N $B53C So does the traffic. This only runs along a limited stretch of the
. street around the screen, so anything which leaves one end comes back at the
. other.
  $B53C,$04 Point #REGix at #R$C293.
  $B540,$02 Set a counter for the four moving objects.
  $B542,$03 Point #REGhl at #R$C38C.
  $B545,$03 Set the distance to the next object to #N($000D,$04,$04).
@ $B548 label=Scroll_StreetBack_Traffic_Loop
  $B548,$05 Add #N$0C to the object's position.
  $B54D,$03 Jump to #R$B557 if it's still waiting before the start of the
. screen.
  $B550,$04 Jump to #R$B557 if it hasn't gone past the far end (#N$20).
  $B554,$03 Move it to the other end of the stretch.
@ $B557 label=Scroll_StreetBack_Traffic_Store
  $B557,$03 Store the object's new position.
  $B55A,$02 Move to the next object.
  $B55C,$02 Decrease the object counter by one and loop back to #R$B548 until
. all four objects have been moved.
N $B55E The dustcart and the bikes follow on in #R$C293, but they don't wrap.
  $B55E,$02 Set a counter for these three objects.
@ $B560 label=Scroll_StreetBack_Objects_Loop
  $B560,$08 Add #N$0C to the object's position.
  $B568,$02 Move to the next object.
  $B56A,$02 Decrease the object counter by one and loop back to #R$B560 until
. all three objects have been moved.
  $B56C,$03 Jump to #R$B603.

c $B56F Check Street Finished
@ $B56F label=Check_StreetFinished
D $B56F Trashman is trying to leave the end of the street, which he can only do
. when every bin has been emptied and returned.
  $B56F,$04 Point #REGix at #R$C38D.
  $B573,$03 Set the distance to the next house to #N($000C,$04,$04).
  $B576,$04 Set a counter for the number of houses, from *#R$C27A.
@ $B57A label=Check_StreetFinished_Loop
  $B57A,$06 Jump to #R$B58B if this bin hasn't been emptied and returned.
  $B580,$02 Move to the next house.
  $B582,$02 Decrease the house counter by one and loop back to #R$B57A until
. every house has been checked.
N $B584 The street is finished.
  $B584,$01 Discard the return address, so that returning leaves the game loop.
  $B585,$05 Set bit 1 of *#R$B008.
  $B58A,$01 Return.
N $B58B There's still work to do.
@ $B58B label=Check_StreetFinished_BinsRemaining
  $B58B,$06 Using #R$BC9E print #R$C1FB.

c $B591 Scroll Street Forward
@ $B591 label=Scroll_StreetForward
D $B591 Scrolls the street by #N$0C rows when Trashman gets close to the top of
. the screen, which takes him on towards the end of the street. This is also
. used to draw the street when the game starts.
R $B591 B Trashman's new direction and flags
R $B591 IX Pointer to Trashman's data
N $B591 #PUSHS #SIM(start=$A5AC,stop=$A5B5)#SIM(start=$A5B8,stop=$A5BE)
. #SIM(start=$B0A1,stop=$B646)
. #UDGTABLE
. { #SCR$02(gameplay) }
. UDGTABLE# #POPS
  $B591,$08 Jump to #R$B56F if Trashman has passed *#R$C279.
  $B599,$06 Call #R$B64C to move on by two houses (#N$18 bytes).
  $B59F,$08 Add #N$0C to *#R$C276.
  $B5A7,$10 Move Trashman's position down by #N$0C rows, so that he stays in the
. same place on the street.
  $B5B7,$03 Store Trashman's direction and flags.
  $B5BA,$01 Discard the return address, as this finishes by jumping back into
. the game loop.
  $B5BB,$03 Call #R$B8A6.
N $B5BE The parked cars move down the screen along with the street.
  $B5BE,$04 Point #REGix at #R$C2EE.
  $B5C2,$02 Set a counter for the #N$08 parked cars.
  $B5C4,$03 Set the distance to the next car to #N($000D,$04,$04).
@ $B5C7 label=Scroll_StreetForward_ParkedCars_Loop
  $B5C7,$08 Subtract #N$0C from the car's position.
  $B5CF,$02 Move to the next car.
  $B5D1,$02 Decrease the car counter by one and loop back to #R$B5C7 until every
. car has been moved.
N $B5D3 The traffic does too, wrapping around in the same way as at #R$B53C.
  $B5D3,$04 Point #REGix at #R$C293.
  $B5D7,$02 Set a counter for the four moving objects.
  $B5D9,$03 Set the distance to the next object to #N($000D,$04,$04).
  $B5DC,$03 Point #REGhl at #R$C38C.
@ $B5DF label=Scroll_StreetForward_Traffic_Loop
  $B5DF,$05 Subtract #N$0C from the object's position.
  $B5E4,$03 Jump to #R$B5EE if it hasn't gone past the start of the stretch.
  $B5E7,$04 Jump to #R$B5EE if it's still on or near the screen (lower than
. #N$20).
  $B5EB,$03 Move it to the other end of the stretch.
@ $B5EE label=Scroll_StreetForward_Traffic_Store
  $B5EE,$03 Store the object's new position.
  $B5F1,$02 Move to the next object.
  $B5F3,$02 Decrease the object counter by one and loop back to #R$B5DF until
. all four objects have been moved.
N $B5F5 The dustcart and the bikes are next, and they don't wrap.
  $B5F5,$02 Set a counter for these three objects.
@ $B5F7 label=Scroll_StreetForward_Objects_Loop
  $B5F7,$08 Subtract #N$0C from the object's position.
  $B5FF,$02 Move to the next object.
  $B601,$02 Decrease the object counter by one and loop back to #R$B5F7 until
. all three objects have been moved.
N $B603 Everything is in its new position, so build the new view of the street
. in the shadow buffer. #R$B4FC joins in here too.
@ $B603 label=Redraw_Street
  $B603,$03 Call #R$B208.
  $B606,$03 Call #R$B147.
  $B609,$03 Call #R$B3BE.
  $B60C,$04 Point #REGix at #R$C293.
  $B610,$02 Set a counter for the #N$07 street objects.
@ $B612 label=Redraw_Street_Objects_Loop
  $B612,$01 Stash the object counter on the stack.
  $B613,$03 Call #R$C057.
  $B616,$05 Move to the next object (each one is #N$0D bytes long).
  $B61B,$01 Restore the object counter from the stack.
  $B61C,$02 Decrease the object counter by one and loop back to #R$B612 until
. every object has been placed.
  $B61E,$04 Point #REGix at the first bike (#R$C2D4).
  $B622,$03 Call #R$BD27.
  $B625,$05 Move to the second bike.
  $B62A,$03 Call #R$BD27.
N $B62D Copy the finished view to the screen, between the two lines at the top
. and the two lines at the bottom.
  $B62D,$03 Point #REGhl at #R$7080.
  $B630,$03 Set the size to #N$20 columns by #N$14 rows.
  $B633,$03 Set the destination to #N$4040 (screen buffer).
  $B636,$03 Call #R$B38C.
  $B639,$03 Point #REGhl at #R$7840.
  $B63C,$04 Set the destination to #N$5840 (attribute buffer).
  $B640,$03 Set the size to #N$14 rows by #N$20 columns.
  $B643,$03 Call #R$B2D1.
  $B646,$03 Call #R$B416.
  $B649,$03 Jump to #R$B0BB.

c $B64C Change Street Section
@ $B64C label=Change_StreetSection
D $B64C Moves on to a different pair of houses. Any offers are cancelled, and
. the dog is put back in its home for whichever of the new houses has one.
R $B64C DE Distance to move through the street data
  $B64C,$02 Stash #REGix on the stack.
  $B64E,$04 Point #REGix at the current section of the street (*#R$C277).
  $B652,$08 Clear the "bonus is available" flag for both of the old houses.
  $B65A,$08 Set the "close the front door" flag for both of the old houses.
  $B662,$06 Move to the new section of the street, and store this at *#R$C277.
N $B668 Which house is the dog at? If it isn't on the left then use the house on
. the right, even if there isn't a dog there either.
  $B668,$04 Test whether there's a dog at the house on the left.
  $B66C,$02 Set the dog's column to #N$05 (multiplied by eight).
  $B66E,$02 Jump to #R$B677 if there's a dog at the house on the left.
  $B670,$05 Move #REGix on to the house on the right.
  $B675,$02 Set the dog's column to #N$1B (multiplied by eight).
N $B677 Work out the dog's position from this and the row of the gap in the
. garden. The bottom three bits of the row are rotated into the low byte.
@ $B677 label=Place_Dog
  $B677,$03 Fetch the row of the gap.
  $B67A,$01 Keep a copy of this in #REGc.
  $B67B,$03 Rotate bit 0 of the row into the low byte.
  $B67E,$03 Rotate bit 1 of the row into the low byte.
  $B681,$03 Rotate bit 2 of the row into the low byte.
  $B684,$02,b$01 Set bits 5-6 for the high byte of a shadow buffer address.
  $B686,$04 Point #REGix at #R$C356.
  $B68A,$06 Store the dog's position.
  $B690,$04 Set the dog's direction to right.
M $B694,$07 Convert the row, as the dog's rows count upwards.
  $B694,$02 Set a mask for bits 0-4.
  $B696,$01 Apply this to the row of the gap.
  $B697,$04 Subtract the row from #N$15.
  $B69B,$03 Store the dog's row.
  $B69E,$03 Store this as the row of the gap too, at *#R$B918.
N $B6A1 The dog starts off hidden and asleep. Which direction it tries first
. depends on the side of the street that it's on.
  $B6A1,$02 Set the "hidden" and "last tried up or down" flags.
  $B6A3,$02 Set the column of the gap to #N$05.
  $B6A5,$04 Jump to #R$B6AD if the dog is on the left side of the street.
  $B6A9,$02 Set only the "hidden" flag.
  $B6AB,$02 Set the column of the gap to #N$1A.
@ $B6AD label=Place_Dog_Finish
  $B6AD,$03 Store the dog's flags.
  $B6B0,$03 Store the column of the gap at *#R$B917.
  $B6B3,$02 Restore #REGix from the stack.
  $B6B5,$05 Clear the "offer has been made" flag at *#R$C389.
  $B6BA,$01 Return.

c $B6BB Read Controls
@ $B6BB label=Read_Controls
D $B6BB Reads whichever controls were picked from the menu. #R$A6C0 changes the
. address which is called here to one of:
. #TABLE(default,centre)
. { #R$B6BF }
. { #R$B6E5 }
. { #R$B703 }
. TABLE#
R $B6BB O:E Control response
  $B6BB,$03 Call #R$B6BF.
  $B6BE,$01 Return.

c $B6BF Read Keyboard
@ $B6BF label=Read_Keyboard
D $B6BF Reads the cursor keys, which are also used by cursor joysticks. Only one
. action is returned, so the first one to match is used.
. #TABLE(default,centre,centre)
. { =h Response | =h Meaning }
. { #N$00 | Right }
. { #N$08 | Down }
. { #N$10 | Left }
. { #N$18 | Up }
. { #N$80 | Fire }
. { #N$C0 | No action }
. TABLE#
R $B6BF O:E Control response
N $B6BF "Left" is on a different keyboard row to the others.
  $B6BF,$05 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$F7 | 1 | 2 | 3 | 4 | 5 }
. TABLE#
  $B6C4,$02 Set the response to #N$10 ("left").
  $B6C6,$03 Return if "5" (left) is being pressed.
  $B6C9,$05 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$EF | 0 | 9 | 8 | 7 | 6 }
. TABLE#
  $B6CE,$02 Set the response to #N$00 ("right").
  $B6D0,$03 Return if "8" (right) is being pressed.
  $B6D3,$02 Set the response to #N$08 ("down").
  $B6D5,$03 Return if "6" (down) is being pressed.
  $B6D8,$02 Set the response to #N$18 ("up").
  $B6DA,$03 Return if "7" (up) is being pressed.
  $B6DD,$02 Set the response to #N$80 ("fire").
  $B6DF,$03 Return if "0" (fire) is being pressed.
  $B6E2,$02 Set the response to #N$C0 ("no action").
  $B6E4,$01 Return.

c $B6E5 Read Kempston Joystick
@ $B6E5 label=Read_KempstonJoystick
D $B6E5 Reads a Kempston joystick. The responses are the same as for #R$B6BF.
R $B6E5 O:E Control response
  $B6E5,$02 Read from the joystick port.
  $B6E7,$02 Set the response to #N$10 ("left").
  $B6E9,$03 Return if the joystick is being pushed left.
  $B6EC,$02 Set the response to #N$00 ("right").
  $B6EE,$03 Return if the joystick is being pushed right.
  $B6F1,$02 Set the response to #N$08 ("down").
  $B6F3,$03 Return if the joystick is being pulled down.
  $B6F6,$02 Set the response to #N$18 ("up").
  $B6F8,$03 Return if the joystick is being pushed up.
  $B6FB,$02 Set the response to #N$80 ("fire").
  $B6FD,$03 Return if the fire button is being pressed.
  $B700,$02 Set the response to #N$C0 ("no action").
  $B702,$01 Return.

c $B703 Read Interface 2 Joystick
@ $B703 label=Read_InterfaceTwoJoystick
D $B703 Reads an Interface 2 joystick, which shows up as key presses. The
. responses are the same as for #R$B6BF.
R $B703 O:E Control response
  $B703,$05 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$EF | 0 | 9 | 8 | 7 | 6 }
. TABLE#
  $B708,$02 Set the response to #N$10 ("left").
  $B70A,$03 Return if "6" (left) is being pressed.
  $B70D,$02 Set the response to #N$00 ("right").
  $B70F,$03 Return if "7" (right) is being pressed.
  $B712,$02 Set the response to #N$08 ("down").
  $B714,$03 Return if "8" (down) is being pressed.
  $B717,$02 Set the response to #N$18 ("up").
  $B719,$03 Return if "9" (up) is being pressed.
  $B71C,$02 Set the response to #N$80 ("fire").
  $B71E,$03 Return if "0" (fire) is being pressed.
  $B721,$02 Set the response to #N$C0 ("no action").
  $B723,$01 Return.

c $B724 Handler: Trashman Movement
@ $B724 label=Handler_TrashmanMovement
D $B724 Moves Trashman, and deals with everything which can happen to him as he
. walks around: collecting, emptying and returning bins, treading on the grass,
. going through gates and front doors, and being slowed down or drunk.
. #TABLE(default,centre,centre)
. { =h Player data | =h Meaning }
. { #N($13), bits 3-4 | Direction: right, down, left or up }
. { #N($13), bit 5 | Mid-stride }
. { #N($13), bit 6 | Not carrying a bin }
. { #N($17), bit 0 | Only the left column is drawn }
. { #N($17), bit 1 | Hidden }
. { #N($17), bit 2 | Only the right column is drawn }
. { #N($17), bit 3 | The last step was unobstructed }
. { #N($17), bit 4 | Carrying a full bin }
. { #N($17), bit 5 | Injured }
. { #N($18), bit 0 | Inside a house }
. { #N($18), bit 4 | Walking on the grass }
. { #N($18), bit 5 | The dog is passing through the gap }
. { #N($18), bit 7 | Already erased, while he's inside a house }
. TABLE#
. The flags at #N$21 for each house are:
. #TABLE(default,centre,centre)
. { =h Bit | =h Meaning }
. { #N$00 | The grass has been trodden on }
. { #N$01 | A bonus is available }
. { #N$02 | Open the front door }
. { #N$03 | Close the front door }
. { #N$04 | The front door is open }
. { #N$05 | There's a dog }
. { #N$06 | The bin has been taken }
. { #N$07 | The bin has been emptied and returned }
. TABLE#
N $B724 Keep Trashman's current drawing data, so that he can be erased later.
  $B724,$0B Copy #N($0007,$04,$04) bytes from #R$C375 to #R$C36E.
N $B72F Trashman only moves once both of the delay counters have run out.
  $B72F,$05 Decrease *#R$C28E by one and return if it's not zero.
  $B734,$02 Reset the first delay counter to #N$06.
  $B736,$03 Decrease the second delay counter by one and return if it's not
. zero.
  $B739,$02 Reset the second delay counter to #N$01.
  $B73B,$04 Point #REGix at #R$C36E.
N $B73F Is Trashman still suffering from a dog bite, or from being hit by a
. bike?
  $B73F,$04 Decrease *#R$C290 by one and jump to #R$B74B if it's not zero.
  $B743,$02 Reset *#R$C290 to #N$01.
  $B745,$04 Clear the "injured" flag.
  $B749,$02 Jump to #R$B75D.
N $B74B Trashman is injured, so every other movement takes longer (he limps).
@ $B74B label=Trashman_Injured
  $B74B,$04 Set the "injured" flag.
  $B74F,$06 Jump to #R$B75D if Trashman is mid-stride.
  $B755,$08 Add #N$06 to *#R$C28E.
N $B75D A full bin slows Trashman down.
@ $B75D label=Trashman_TestFullBin
  $B75D,$06 Jump to #R$B76D if Trashman isn't carrying a full bin.
N $B763 When he gets here with a full bin, #REGhl still points at #R$C290. This
. means that the code at #R$B781 then uses #R$C291 instead of #R$C292.
@ $B763 label=Trashman_SlowDown
  $B763,$08 Add #N$04 to *#R$C28E.
  $B76B,$02 Jump to #R$B781.
N $B76D The effects of food and drink are cancelled when Trashman is hidden.
@ $B76D label=Trashman_TestHidden
  $B76D,$06 Jump to #R$B77B if Trashman isn't hidden.
  $B773,$03 Reset *#R$C291 to #N$01.
  $B776,$03 Reset *#R$C292 to #N$01.
  $B779,$02 Jump to #R$B7A1.
N $B77B Is Trashman still feeling the effects of eating too quickly?
@ $B77B label=Trashman_TestFood
  $B77B,$04 Decrease *#R$C291 by one and jump to #R$B763 if it's not zero.
  $B77F,$02 Reset *#R$C291 to #N$01.
N $B781 Is Trashman still drunk? If he is, then bits 0-1 of the counter decide
. what happens this time: the player keeps control when bit 1 is clear,
. otherwise he either keeps going or turns at random.
@ $B781 label=Trashman_TestDrunk
  $B781,$04 Decrease the counter by one and jump to #R$B79F if it's zero.
  $B785,$04 Jump to #R$B7A1 if bit 1 of the counter is clear.
  $B789,$02 Test bit 0 of the counter.
  $B78B,$03 Fetch Trashman's current direction.
  $B78E,$02 Jump to #R$B79A if bit 0 of the counter is set (keep going).
  $B790,$03 Call #R$C1CD.
  $B793,$04 Point #REGix back at #R$C36E.
  $B797,$03 Fetch a random number from *#R$C1E5.
@ $B79A label=Trashman_DrunkDirection
  $B79A,$02,b$01 Keep only bits 3-4 (the direction).
  $B79C,$01 Use this as the control response.
  $B79D,$02 Jump to #R$B7A7.
N $B79F Trashman is sober.
@ $B79F label=Trashman_Sober
  $B79F,$02 Reset the counter to #N$01.
N $B7A1 The player has control, so see which way they want Trashman to go.
@ $B7A1 label=Trashman_ReadControls
  $B7A1,$03 Call #R$B6BB.
  $B7A4,$03 Return if no direction is being pressed.
N $B7A7 #REGe now holds the direction to move in.
@ $B7A7 label=Trashman_TestInsideHouse
  $B7A7,$06 Jump to #R$B7CB if Trashman isn't inside a house.
N $B7AD The only way out of the house is down, through the front door.
  $B7AD,$04 Return if the direction isn't down (#N$08).
  $B7B1,$04 Clear the "hidden" flag.
  $B7B5,$03 Fetch *#R$C277.
  $B7B8,$03 Set the offset of the flags for the house on the left.
  $B7BB,$06 Jump to #R$B7C4 if Trashman is on the left side of the street.
  $B7C1,$03 Set the offset of the flags for the house on the right.
@ $B7C4 label=Trashman_LeaveHouse
  $B7C4,$01 Point #REGhl at the flags for this house.
  $B7C5,$02 Set bit 2 to open the front door.
  $B7C7,$02,b$01 Set bit 6, as Trashman isn't carrying a bin.
  $B7C9,$02 Jump to #R$B7E4.
N $B7CB Trashman is outside. Once there's no bonus left to collect, make sure
. that the front door is closed.
@ $B7CB label=Trashman_Outside
  $B7CB,$03 Fetch *#R$C277.
  $B7CE,$03 Set the offset of the flags for the house on the left.
  $B7D1,$06 Jump to #R$B7DA if Trashman is on the left side of the street.
  $B7D7,$03 Set the offset of the flags for the house on the right.
@ $B7DA label=Trashman_TestBonus
  $B7DA,$01 Point #REGhl at the flags for this house.
  $B7DB,$04 Jump to #R$B7E1 if a bonus is available.
  $B7DF,$02 Set bit 3 to close the front door.
N $B7E1 The front door is dealt with, so move on to Trashman himself.
@ $B7E1 label=Trashman_FetchDirection
  $B7E1,$03 Fetch Trashman's current direction and flags.
N $B7E4 Is Trashman already facing this way?
@ $B7E4 label=Trashman_TestDirection
  $B7E4,$01 Copy the direction and flags into #REGb.
  $B7E5,$02,b$01 Keep only bits 3-4 (the direction).
  $B7E7,$03 Jump to #R$B7F3 if Trashman is already facing the new direction.
N $B7EA He isn't, so just turn him around without moving.
  $B7EA,$01 Fetch the direction and flags again.
  $B7EB,$02,b$01 Keep only bit 6 (whether he's carrying a bin).
  $B7ED,$01 Merge in the new direction.
  $B7EE,$03 Store Trashman's new direction and flags.
  $B7F1,$02 Jump to #R$B7FC.
N $B7F3 He's already facing the right way. Steps alternate with standing frames,
. so if he's mid-stride then just finish the step.
@ $B7F3 label=Trashman_TestStride
  $B7F3,$04 Jump to #R$B81E if Trashman isn't mid-stride.
  $B7F7,$02 Clear the "mid-stride" flag.
  $B7F9,$03 Store Trashman's direction and flags.
N $B7FC If Trashman is only partly visible then settle this one way or the other
. now that he's stopped.
@ $B7FC label=Trashman_TestPartlyVisible
  $B7FC,$06 Jump to #R$B809 if only his left column is being drawn.
  $B802,$07 Jump to #R$B8A6 if his right column isn't the only one being drawn.
@ $B809 label=Trashman_SettleVisibility
  $B809,$04 Test whether his last step was unobstructed.
  $B80D,$02 Set #REGa to the "hidden" flag.
  $B80F,$02 Jump to #R$B813 if his last step was obstructed (he was going in).
  $B811,$02 Set #REGa to #N($00), as he was coming out.
@ $B813 label=Trashman_StoreVisibility
  $B813,$03 Merge in his other flags.
  $B816,$02,b$01 Clear both of the "only one column" flags.
  $B818,$03 Store the flags.
  $B81B,$03 Jump to #R$B8A6.
N $B81E Take a step. Each entry in the table is a word, so the direction (which
. is in bits 3-4) is divided by four to give the offset.
@ $B81E label=Trashman_Step
  $B81E,$03 Point #REGhl at #R$C1E7.
  $B821,$04 Divide the direction by four.
  $B825,$03 Point #REGhl at the entry for this direction.
  $B828,$03 Fetch the movement offset into #REGde.
  $B82B,$06 Fetch Trashman's position.
  $B831,$01 Add the movement offset to give his new position.
  $B832,$04 Jump to #R$B870 if there's an obstacle at the new position.
N $B836 Scroll the street if he's getting close to the top or the bottom.
  $B836,$01 Stash the new position on the stack.
  $B837,$06 Compare the new position with row #N$03 of the view
. (#R$7840(#N$78A0)).
  $B83D,$01 Restore the new position from the stack.
  $B83E,$03 Jump to #R$B591 if the new position is above this.
  $B841,$01 Stash the new position on the stack.
  $B842,$05 Compare the new position with row #N$11 of the view
. (#R$7840(#N$7A60)).
  $B847,$01 Restore the new position from the stack.
  $B848,$03 Jump to #R$B4FC if the new position is at or below this.
N $B84B Trashman can't walk off the sides of the screen. This only needs
. checking when he's moving left or right.
  $B84B,$06 Jump to #R$B85F if Trashman is facing up or down.
  $B851,$04 Test whether he's facing left or right.
  $B855,$02 Set #REGa to column #N$00 (where he'd wrap around to from the
. right).
  $B857,$02 Jump to #R$B85B if he's facing right.
  $B859,$02 Set #REGa to column #N$1F (where he'd wrap around to from the left).
@ $B85B label=Trashman_TestScreenEdge
M $B85B,$04 Return if the new position has wrapped around to this column.
  $B85B,$01 Compare this with the new position.
  $B85C,$02,b$01 Keep only bits 0-4 (the column).
  $B85E,$01 Return if they're the same.
N $B85F The way is clear.
@ $B85F label=Trashman_StepUnobstructed
  $B85F,$01 Stash the new position on the stack.
  $B860,$04 Set the "unobstructed" flag.
  $B864,$06 Jump to #R$B886 if Trashman isn't hidden.
  $B86A,$04 Clear the "hidden" flag, as he's coming back into view.
  $B86E,$02 Jump to #R$B881.
N $B870 There's an obstacle in the way.
@ $B870 label=Trashman_StepObstructed
  $B870,$01 Stash the new position on the stack.
  $B871,$04 Clear the "unobstructed" flag.
  $B875,$05 Call #R$BAAA if Trashman is carrying a bin, as this could be the
. dustcart.
  $B87A,$02 Fetch the new position, but keep a copy on the stack.
  $B87C,$03 Call #R$B919.
  $B87F,$02 Jump to #R$B889.
N $B881 Trashman is coming out from being hidden.
@ $B881 label=Trashman_StepReappear
  $B881,$03 Call #R$B919.
  $B884,$02 Fetch the new position, but keep a copy on the stack.
N $B886 Trashman can be seen, or is about to be. Check what's at the new
. position before he moves there.
@ $B886 label=Trashman_StepTestGarden
  $B886,$03 Call #R$B99F.
N $B889 Trashman is definitely moving. If something had been in his way then the
. step would already have been abandoned.
@ $B889 label=Trashman_StepFinish
  $B889,$01 Restore the new position from the stack.
N $B88A The dog also uses the code from here onwards, so #REGix might be
. pointing at #R$C356 instead.
@ $B88A label=Character_StorePosition
  $B88A,$02 Set the "mid-stride" flag.
  $B88C,$03 Store the direction and flags.
  $B88F,$06 Store the new position.
N $B895 The row number only changes when moving up or down.
  $B895,$04 Jump to #R$B8A6 if the character is facing left or right.
  $B899,$03 Increment the row number by one.
  $B89C,$04 Jump to #R$B8A6 if the character is facing up.
  $B8A0,$06 Decrease the row number by two, as the character is facing down.
N $B8A6 Find the sprite for this direction and these flags. Each table entry is
. the height, the width, the address of the graphics, and how far the sprite is
. from the character's position.
@ $B8A6 label=Character_UpdateSprite
  $B8A6,$03 Fetch the direction and flags.
@ $B8A9 label=Character_FindSprite
  $B8A9,$03 Copy these into #REGde.
  $B8AC,$06 Fetch the address of the character's sprite table.
  $B8B2,$01 Point #REGhl at the entry for this sprite.
  $B8B3,$04 Store the sprite height.
  $B8B7,$05 Store the sprite width.
  $B8BC,$0A Store the address of the sprite graphics.
  $B8C6,$04 Fetch the position offset into #REGde.
  $B8CA,$06 Fetch the character's position.
  $B8D0,$01 Add the position offset.
  $B8D1,$02 Reset bit 5 of #REGh to change this from a shadow buffer address to
. an attribute buffer address.
  $B8D3,$03 Store the low byte of the attribute buffer address.
  $B8D6,$03 Store the low byte of the screen buffer address.
  $B8D9,$03 Store the high byte of the attribute buffer address.
N $B8DC Work out the high byte of the matching screen buffer address.
M $B8DC,$0B Store the high byte of the screen buffer address.
  $B8DC,$04 Move the screen third into bits 3-4.
  $B8E0,$02,b$01 Keep only bits 3-4.
  $B8E2,$02,b$01 Set bit 6.
  $B8E4,$03 Store the result.
  $B8E7,$0A Store the length of each sprite column (the height multiplied by
. #N($10), as every pixel row has both a mask and a graphic byte).
N $B8F1 Is the character only partly visible?
  $B8F1,$06 Jump to #R$B8FC if the left column isn't the only one to draw.
  $B8F7,$04 Set the sprite width to #N$01.
  $B8FB,$01 Return.
N $B8FC The left column isn't being drawn by itself, but the right one could be.
@ $B8FC label=Character_TestRightColumn
  $B8FC,$05 Return if the right column isn't the only one to draw.
  $B901,$04 Set the sprite width to #N$01.
  $B905,$03 Move the screen buffer address right by one column.
  $B908,$03 Move the attribute buffer address right by one column.
  $B90B,$07 Add the length of a sprite column to the low byte of the graphics
. address.
  $B912,$01 Return if this didn't overflow.
  $B913,$03 Increment the high byte by one.
  $B916,$01 Return.
N $B917 The column and row of the gap which the dog can pass through. These are
. written by #R$B64C.
B $B917,$01 Column.
B $B918,$01 Row.
N $B919 Trashman is going into, or coming out of, somewhere he can't be seen.
. This is either a front door or the gap in this garden. Going back to where he
. was isn't allowed anywhere else, so in that case the step is abandoned.
@ $B919 label=Trashman_TestHiding
  $B919,$02 Stash #REGix on the stack.
  $B91B,$04 Point #REGix at the current section of the street (*#R$C277).
  $B91F,$01 Stash the new position on the stack.
  $B920,$04 Jump to #R$B929 if it's on the left side of the street.
  $B924,$05 Move #REGix on to the house on the right.
@ $B929 label=Trashman_TestFrontDoor
  $B929,$06 Fetch the position of the front door.
  $B92F,$03 Compare this with the new position.
  $B932,$01 Restore the new position from the stack.
  $B933,$02 Jump to #R$B948 if Trashman is at the front door.
N $B935 He isn't, so see if he's in one of the gardens, and which row he's on.
  $B935,$01 Copy the low byte of the new position into #REGa.
  $B936,$03 Multiply the new position by eight, so that #REGh gives the row.
  $B939,$02,b$01 Keep only bits 0-4 (the column).
  $B93B,$01 Copy the column into #REGc.
  $B93C,$04 Jump to #R$B96C if he's in the left garden (up to column #N$09).
  $B940,$04 Jump to #R$B988 if he's in the right garden (from column #N$16).
N $B944 Trashman can't go this way, so drop everything from the stack and return
. to whatever called #R$B724.
@ $B944 label=Trashman_AbandonStep
  $B944,$01 Discard the stashed #REGix.
@ $B945 label=Trashman_AbandonStep_Return
  $B945,$02 Discard the return address and the new position.
  $B947,$01 Return.
N $B948 Trashman is at the front door. He can only go in if the door is open,
. he's facing up, and he's not carrying a bin.
@ $B948 label=Trashman_AtFrontDoor
  $B948,$07 Point #REGhl at the flags for this house.
  $B94F,$04 Jump to #R$B944 if the front door isn't open.
  $B953,$02 Restore #REGix from the stack.
  $B955,$04 Jump to #R$B945 if Trashman is facing left or right.
  $B959,$04 Jump to #R$B945 if Trashman is facing down.
  $B95D,$04 Jump to #R$B945 if Trashman is carrying a bin.
  $B961,$02 Set bit 3 of the house flags to close the front door.
  $B963,$04 Set the "hidden" flag.
  $B967,$04 Set the "inside a house" flag.
  $B96B,$01 Return.
N $B96C Trashman is in the garden on the left.
@ $B96C label=Trashman_LeftGarden
  $B96C,$06 Jump to #R$B944 if he isn't on the same row as the gap.
  $B972,$02 Restore #REGix from the stack.
  $B974,$05 Return if he's already hidden.
  $B979,$05 Jump to #R$B983 if he's on the right side of the gap (from column
. #N$05).
  $B97E,$04 Set the "only the left column is drawn" flag.
  $B982,$01 Return.
N $B983 Trashman is on the right side of the gap.
@ $B983 label=Trashman_HideLeftColumn
  $B983,$04 Set the "only the right column is drawn" flag.
  $B987,$01 Return.
N $B988 Trashman is in the garden on the right.
@ $B988 label=Trashman_RightGarden
  $B988,$06 Jump to #R$B944 if he isn't on the same row as the gap.
  $B98E,$02 Restore #REGix from the stack.
  $B990,$05 Return if he's already hidden.
  $B995,$05 Jump to #R$B983 if he's on the right side of the gap (from column
. #N$1B).
  $B99A,$04 Set the "only the left column is drawn" flag.
  $B99E,$01 Return.
N $B99F See what Trashman is walking on, and whether he's reached the gate or
. the place where the bin is kept.
@ $B99F label=Trashman_TestGarden
  $B99F,$02 Stash #REGix on the stack.
  $B9A1,$04 Point #REGix at the current section of the street (*#R$C277).
  $B9A5,$04 Jump to #R$B9AE if he's on the left side of the street.
  $B9A9,$05 Move #REGix on to the house on the right.
N $B9AE Keep off the grass! This is anything with PAPER #INK$04 beneath his
. feet, except at the gate.
@ $B9AE label=Trashman_TestGrass
  $B9AE,$01 Stash the new position on the stack.
  $B9AF,$05 Fetch the attribute byte from one row below the new position.
  $B9B4,$02,b$01 Keep only bits 3-5 (the PAPER colour).
  $B9B6,$02 Compare this with #N$20 (PAPER #INK$04).
  $B9B8,$01 Copy the low byte of the position into #REGa.
  $B9B9,$02 Jump to #R$B9D7 if Trashman isn't on the grass.
  $B9BB,$06 Fetch the position of the gate.
  $B9C1,$02 Fetch the new position, but keep a copy on the stack.
  $B9C3,$05 Jump to #R$B9D7 if Trashman is at the gate.
N $B9C8 This loses the bonus for this house, and makes the time run down faster.
  $B9C8,$04 Set the "grass has been trodden on" flag for this house.
  $B9CC,$04 Clear the "bonus is available" flag for this house.
  $B9D0,$05 Set bit 4 of *#R$C386.
  $B9D5,$02 Jump to #R$B9F6.
N $B9D7 Trashman isn't on the grass, so the time can run at its normal speed. If
. he's earned a bonus here, then the front door opens as he walks past.
@ $B9D7 label=Trashman_NotOnGrass
  $B9D7,$05 Reset bit 4 of *#R$C386.
  $B9DC,$06 Jump to #R$B9F6 if no bonus is available.
  $B9E2,$06 Jump to #R$B9F6 if the grass has been trodden on.
  $B9E8,$02,b$01 Keep only bits 0-4 (the column).
  $B9EA,$04 Jump to #R$B9F2 if he's in column #N$08 (on the left side).
  $B9EE,$04 Jump to #R$B9F6 if he isn't in column #N$17 (on the right side).
@ $B9F2 label=Trashman_OpenFrontDoor
  $B9F2,$04 Set bit 2 of the house flags to open the front door.
N $B9F6 Has Trashman reached the place where the bin is kept?
@ $B9F6 label=Trashman_TestBin
  $B9F6,$01 Restore the new position from the stack.
  $B9F7,$06 Jump to #R$BA04 if the low byte doesn't match the bin's position.
  $B9FD,$06 Jump to #R$BA2C if the high byte matches too.
  $BA03,$01 Copy the low byte of the new position into #REGa.
N $BA04 Has Trashman reached the gate?
@ $BA04 label=Trashman_TestGate
  $BA04,$05 Jump to #R$BA1D if the low byte doesn't match the gate's position.
  $BA09,$06 Jump to #R$BA1D if the high byte doesn't match the gate's position.
N $BA0F He has, so open it. Each gate tile has two versions, and bit 3 of the
. high byte of its address picks between them.
  $BA0F,$02 Restore #REGix from the stack.
  $BA11,$03 Call #R$C144.
  $BA14,$01 Move on to the high byte of the tile address.
  $BA15,$02 Set bit 3 to open the gate.
  $BA17,$05 Set bit 2 of *#R$CC3D.
  $BA1C,$01 Return.
N $BA1D Trashman isn't at the gate, so make sure it's closed.
@ $BA1D label=Trashman_CloseGate
  $BA1D,$06 Fetch the position of the gate.
  $BA23,$02 Restore #REGix from the stack.
  $BA25,$03 Call #R$C144.
  $BA28,$01 Move on to the high byte of the tile address.
  $BA29,$02 Reset bit 3 to close the gate.
  $BA2B,$01 Return.
N $BA2C Trashman is where the bin is kept. Bit 3 of the high byte of the tile
. address also decides whether the bin is drawn here.
@ $BA2C label=Trashman_AtBin
  $BA2C,$03 Call #R$C144.
  $BA2F,$04 Point #REGhl at the high byte of the tile address one row below.
  $BA33,$04 Jump to #R$BA54 if Trashman is already carrying a bin.
N $BA37 He's empty-handed, so pick up the bin.
  $BA37,$02 Reset bit 3 to remove the bin.
  $BA39,$02 Clear the "not carrying a bin" flag.
  $BA3B,$04 Set the "bin has been taken" flag for this house.
  $BA3F,$04 Test whether this bin has already been emptied and returned.
  $BA43,$02 Restore #REGix from the stack.
  $BA45,$03 Point #REGhl at #R$CC3D.
  $BA48,$02 Jump to #R$BA4D if the bin hasn't been emptied yet.
  $BA4A,$02 Set bit 3 of *#R$CC3D.
  $BA4C,$01 Return.
N $BA4D The bin is full.
@ $BA4D label=Trashman_PickUpFullBin
  $BA4D,$02 Set bit 4 of *#R$CC3D.
  $BA4F,$04 Set the "carrying a full bin" flag.
  $BA53,$01 Return.
N $BA54 Trashman is carrying a bin, so put it down here if there's room.
@ $BA54 label=Trashman_PutDownBin
  $BA54,$04 Jump to #R$BAA5 if there's already a bin here.
  $BA58,$02 Set bit 3 to draw the bin.
  $BA5A,$02 Set the "not carrying a bin" flag.
  $BA5C,$04 Clear the "bin has been taken" flag for this house.
N $BA60 On the later streets, returning the bin wakes up the dog. The operand at
. #R$BA69 is written by #R$A944, and is either #N$00 or #N$08.
  $BA60,$06 Jump to #R$BA6E if there's no dog here.
M $BA66,$08 Merge the self-modified value into *#R$C36D.
  $BA66,$03 Fetch the dog's flags.
  $BA69,$02,b$01 Merge in the self-modified value.
  $BA6B,$03 Store the dog's flags.
N $BA6E Was the bin emptied before it was brought back?
@ $BA6E label=Trashman_TestBinEmptied
  $BA6E,$07 Point #REGhl at the flags for this house.
  $BA75,$02 Restore #REGix from the stack.
  $BA77,$04 Test whether the bin is still full.
  $BA7B,$04 Clear the "carrying a full bin" flag.
  $BA7F,$02 Jump to #R$BA9F if the bin is still full.
  $BA81,$02 Test whether this house has already been done.
  $BA83,$02 Set the "bin has been emptied and returned" flag for this house.
  $BA85,$02 Jump to #R$BA99 if this house has already been done.
N $BA87 This house is done, so award the points and offer a bonus.
  $BA87,$02 Set the "bonus is available" flag for this house.
  $BA89,$05 Set bit 3 of *#R$CC3D.
  $BA8E,$03 Point #REGhl at #R$C274.
  $BA91,$02 Stash #REGix on the stack.
  $BA93,$03 Call #R$CB22.
  $BA96,$02 Restore #REGix from the stack.
  $BA98,$01 Return.
N $BA99 There's nothing to award, so this just makes the sound of an empty bin.
@ $BA99 label=Trashman_EmptyBinSound
  $BA99,$05 Set bit 3 of *#R$CC3D.
  $BA9E,$01 Return.
N $BA9F This is used for putting down a full bin, and for tipping a bin into the
. dustcart.
@ $BA9F label=Trashman_FullBinSound
  $BA9F,$05 Set bit 2 of *#R$CC3D.
  $BAA4,$01 Return.
N $BAA5 There's already a bin here, so Trashman can't move on to this spot.
@ $BAA5 label=Trashman_BinAlreadyHere
  $BAA5,$02 Restore #REGix from the stack.
  $BAA7,$02 Discard the return address and the new position.
  $BAA9,$01 Return.
N $BAAA Trashman has walked into something while he's carrying a bin. If it's
. the back of the dustcart, then empty the bin.
@ $BAAA label=Trashman_TestDustcart
  $BAAA,$03 Return if Trashman is facing left or right.
  $BAAD,$03 Return if Trashman is facing down.
  $BAB0,$03 Set the distance to move up by to #N($0060,$04,$04) (three rows).
  $BAB3,$02 Reset bit 5 of #REGh to change this from a shadow buffer address to
. an attribute buffer address.
  $BAB5,$03 Move the position up by three rows.
  $BAB8,$06 Subtract the dustcart's position (*#R$C2C7(#N$C2CC)).
  $BABE,$02 Jump to #R$BAC7 if Trashman is lined up with its left column.
  $BAC0,$07 Return if Trashman isn't lined up with its next column either.
N $BAC7 Trashman is at the back of the dustcart.
@ $BAC7 label=Trashman_TipBin
  $BAC7,$02 Discard the return address and the new position, as he won't be
. moving.
  $BAC9,$02 Set the "mid-stride" flag.
  $BACB,$04 Store Trashman's direction and flags.
  $BACF,$02,b$01 Keep only bits 3-5.
  $BAD1,$02,b$01 Set bit 7 to use the "tipping" sprite.
  $BAD3,$04 Clear the "carrying a full bin" flag.
  $BAD7,$03 Call #R$BA9F.
  $BADA,$03 Jump to #R$B8A9.

c $BADD Protect Trashman From Traffic
@ $BADD label=Protect_Trashman
D $BADD Marks the character blocks which Trashman is standing in, so that the
. traffic isn't drawn over the top of him. Only the columns which the traffic
. can reach need this. #R$BB36 works out which those are for each street, and
. writes them into the four comparisons here.
  $BADD,$04 Point #REGix at #R$C36E.
  $BAE1,$03 Fetch the height of Trashman's sprite.
  $BAE4,$03 Fetch the width of Trashman's sprite.
  $BAE7,$03 Set the distance to the next row of attributes to
. #N($0020,$04,$04).
  $BAEA,$06 Fetch Trashman's attribute buffer address.
  $BAF0,$02 Set bit 5 of #REGh to change this to a shadow buffer address.
N $BAF2 Mark the attributes, one column at a time.
@ $BAF2 label=Protect_Trashman_Attributes_Loop
  $BAF2,$01 Copy the low byte of the address into #REGa.
  $BAF3,$02,b$01 Keep only bits 0-4 (the column).
  $BAF5,$04 Jump to #R$BB06 if this is to the left of the traffic.
  $BAF9,$04 Jump to #R$BB06 if this is to the right of the traffic.
  $BAFD,$02 Stash the address and the sprite size on the stack.
@ $BAFF label=Protect_Trashman_AttributeRow_Loop
  $BAFF,$02 Set bit 6 to protect this block.
  $BB01,$01 Move down one row.
  $BB02,$02 Decrease the row counter by one and loop back to #R$BAFF until the
. whole column is marked.
  $BB04,$02 Restore the sprite size and the address from the stack.
@ $BB06 label=Protect_Trashman_Attributes_Next
  $BB06,$01 Move right one column.
  $BB07,$03 Decrease the column counter by one and jump back to #R$BAF2 until
. all of the columns are done.
N $BB0A Now do the same for the tile addresses. There are two bytes for each
. tile, so the columns are doubled.
  $BB0A,$03 Fetch the width of Trashman's sprite.
  $BB0D,$06 Fetch Trashman's attribute buffer address.
  $BB13,$03 Set the distance to the next row of tile addresses to
. #N($0040,$04,$04).
M $BB16,$06 Point #REGhl at the matching tile address in the shadow buffer.
  $BB16,$02,b$01 Keep only bits 0-1.
  $BB18,$02,b$01 Set bits 3-5.
  $BB1A,$01 Copy the result into #REGh.
  $BB1B,$01 Double the address.
@ $BB1C label=Protect_Trashman_Tiles_Loop
  $BB1C,$01 Move on to the high byte of the tile address.
  $BB1D,$01 Copy the low byte of the pointer into #REGa.
  $BB1E,$02,b$01 Keep only bits 0-5 (the column).
  $BB20,$04 Jump to #R$BB31 if this is to the left of the traffic.
  $BB24,$04 Jump to #R$BB31 if this is to the right of the traffic.
  $BB28,$02 Stash the pointer and the sprite size on the stack.
@ $BB2A label=Protect_Trashman_TileRow_Loop
  $BB2A,$02 Reset bit 7 to protect this block.
  $BB2C,$01 Move down one row.
  $BB2D,$02 Decrease the row counter by one and loop back to #R$BB2A until the
. whole column is marked.
  $BB2F,$02 Restore the sprite size and the pointer from the stack.
@ $BB31 label=Protect_Trashman_Tiles_Next
  $BB31,$01 Move on to the next tile address.
  $BB32,$03 Decrease the column counter by one and jump back to #R$BB1C until
. all of the columns are done.
  $BB35,$01 Return.

c $BB36 Find Traffic Columns
@ $BB36 label=Find_TrafficColumns
D $BB36 Works out which columns the traffic can reach on this street, and writes
. them into the comparisons at #R$BADD. The pavement bikes are the last two
. objects in #R$C293, and they make the range one column wider on a side when
. they're next to the gardens there.
  $BB36,$04 Point #REGix at the first bike (#R$C2D4).
  $BB3A,$03 Set the distance to the next bike to #N($000D,$04,$04).
  $BB3D,$02 Set a counter for both of the bikes.
@ $BB3F label=Find_TrafficColumns_Left_Loop
  $BB3F,$05 Fetch the column which this bike is in.
  $BB44,$04 Jump to #R$BB4E if it's in column #N$0A.
  $BB48,$02 Move to the next bike.
  $BB4A,$02 Decrease the bike counter by one and loop back to #R$BB3F until
. both bikes have been checked.
N $BB4C Neither of the bikes is there, so the traffic starts one column further
. in.
  $BB4C,$02 Set the first column to #N$0B.
@ $BB4E label=Find_TrafficColumns_StoreLeft
  $BB4E,$03 Write the first column to *#R$BAF5(#N$BAF6).
  $BB51,$01 Double it, as tile addresses are two bytes each.
  $BB52,$03 Write the result to *#R$BB20(#N$BB21).
N $BB55 Now check the other side of the street.
  $BB55,$02 Set a counter for both of the bikes.
  $BB57,$04 Point #REGix at the first bike (#R$C2D4).
@ $BB5B label=Find_TrafficColumns_Right_Loop
  $BB5B,$05 Fetch the column which this bike is in.
  $BB60,$04 Jump to #R$BB6A if it's in column #N$15.
  $BB64,$02 Move to the next bike.
  $BB66,$02 Decrease the bike counter by one and loop back to #R$BB5B until
. both bikes have been checked.
  $BB68,$02 Set the last column to #N$14.
@ $BB6A label=Find_TrafficColumns_StoreRight
  $BB6A,$01 Increment this by one, as the comparison is for the column after.
  $BB6B,$03 Write the result to *#R$BAF9(#N$BAFA).
  $BB6E,$01 Double it, as tile addresses are two bytes each.
  $BB6F,$03 Write the result to *#R$BB24(#N$BB25).
  $BB72,$01 Return.

c $BB73 Handler: Front Doors
@ $BB73 label=Handler_FrontDoors
D $BB73 Opens and closes the front doors, and handles what the householders have
. to say. When a door opens, one of four offers is picked at random for that
. house. If Trashman goes in, the door closes and he stays there for a while.
. When he comes back out he gets the bonus, along with a reply.
N $BB73 Check the house on the left.
  $BB73,$04 Point #REGix at the current section of the street (*#R$C277).
  $BB77,$07 Call #R$BC04 if this front door needs opening.
  $BB7E,$07 Call #R$BBCE if this front door needs closing.
N $BB85 Check the house on the right.
  $BB85,$05 Move #REGix on to the house on the right.
  $BB8A,$07 Call #R$BC04 if this front door needs opening.
  $BB91,$07 Call #R$BBCE if this front door needs closing.
N $BB98 The message timer only counts down on every other call.
  $BB98,$03 Fetch *#R$C389.
  $BB9B,$02,b$01 Flip bit 1.
  $BB9D,$02 Test bit 1.
  $BB9F,$03 Write the result back to *#R$C389.
  $BBA2,$01 Return if bit 1 is set.
  $BBA3,$06 Decrease *#R$C388 by one and jump to #R$BBCB if it's now zero.
  $BBA9,$04 Return if it hasn't reached #N$01 yet.
N $BBAD The message has been shown for long enough, so clear it and close both
. of the front doors.
  $BBAD,$06 Using #R$BC9E print a space, from #R$D811.
  $BBB3,$04 Point #REGix at the current section of the street (*#R$C277).
  $BBB7,$04 Set bit 3 of the house flags, so that the closed door is drawn.
  $BBBB,$03 Call #R$BBCE.
  $BBBE,$05 Move #REGix on to the house on the right.
  $BBC3,$04 Set bit 3 of the house flags, so that the closed door is drawn.
  $BBC7,$03 Call #R$BBCE.
  $BBCA,$01 Return.
N $BBCB There's no message being shown, so leave the timer ready to be ignored
. again next time.
@ $BBCB label=FrontDoors_NoMessage
  $BBCB,$02 Write #N$01 to *#R$C388.
  $BBCD,$01 Return.
N $BBCE Close a front door. #REGix points at the house.
@ $BBCE label=Close_FrontDoor
  $BBCE,$05 Return if this door is already closed.
  $BBD3,$04 Clear the "front door is open" flag.
  $BBD7,$04 Clear the "bonus is available" flag.
  $BBDB,$05 Reset bit 0 of *#R$C389, as the offer has finished.
  $BBE0,$06 Fetch the position of the front door.
  $BBE6,$03 Call #R$C144.
  $BBE9,$01 Move on to the high byte of the tile address.
  $BBEA,$02 Reset bit 3 to use the closed version of the top half.
  $BBEC,$04 Move down one row.
  $BBF0,$02 Reset bit 3 to use the closed version of the bottom half.
  $BBF2,$06 Return if Trashman isn't inside the house (bit 0 of *#R$C386).
N $BBF8 Trashman went in, so keep him there for as long as this offer lasts.
  $BBF8,$03 Fetch the offer pointer from *#R$C38A.
  $BBFB,$04 Copy the time spent in the house to *#R$C28F.
  $BBFF,$04 Move the offer pointer on to the bonus and store it.
  $BC03,$01 Return.
N $BC04 Open a front door. #REGix points at the house.
@ $BC04 label=Open_FrontDoor
  $BC04,$06 Fetch the position of the front door.
  $BC0A,$03 Call #R$C144.
  $BC0D,$01 Move on to the high byte of the tile address.
  $BC0E,$02 Set bit 3 to use the open version of the top half.
  $BC10,$04 Move down one row.
  $BC14,$02 Set bit 3 to use the open version of the bottom half.
  $BC16,$04 Set the "front door is open" flag.
  $BC1A,$03 Fetch *#R$C386.
  $BC1D,$04 Jump to #R$BC49 if Trashman is inside, so is on his way out.
  $BC21,$06 Return if an offer has already been made (bit 0 of *#R$C389).
  $BC27,$02 Set bit 0 of *#R$C389.
N $BC29 The picture of the house is followed by a pointer to its four offers in
. #R$CC3E. Pick one of these at random; each of them is eight bytes long.
  $BC29,$06 Fetch the address of this house's picture.
  $BC2F,$04 Add #N($0240,$04,$04) to point at the offers pointer.
  $BC33,$04 Fetch the address of the offers for this house.
  $BC37,$03 Fetch a random number from *#R$C1E5.
  $BC3A,$02,b$01 Keep only bits 3-4 (#N($00), #N($08), #N$10 or #N$18).
  $BC3C,$04 Add this to the address of the offers.
  $BC40,$03 Call #R$BC96.
  $BC43,$05 Set bit 2 of *#R$CC3D.
  $BC48,$01 Return.
N $BC49 Trashman is coming out of the house.
@ $BC49 label=FrontDoor_LeaveHouse
  $BC49,$02 Clear the "inside a house" flag.
  $BC4B,$03 Write the result back to *#R$C386.
N $BC4E The pub and the cafe are recognised by the addresses of their pictures.
  $BC4E,$06 Fetch the address of this house's picture.
  $BC54,$01 Stash this on the stack.
  $BC55,$06 Compare this with #R$9C34.
  $BC5B,$01 Restore the picture address from the stack.
  $BC5C,$02 Jump to #R$BC83 if this is the pub.
  $BC5E,$08 Jump to #R$BC70 if this is the cafe (#R$932E).
N $BC66 Give Trashman his bonus. #R$CB65 leaves #REGhl pointing just past the
. bonus, which is where the pointer to the householder's reply is.
@ $BC66 label=FrontDoor_AwardBonus
  $BC66,$03 Fetch the offer pointer from *#R$C38A.
  $BC69,$03 Call #R$CB65.
  $BC6C,$03 Call #R$BC96.
  $BC6F,$01 Return.
N $BC70 There's an even chance that Trashman ate too quickly. If he did, then
. he's slowed down for a while and doesn't get a bonus.
@ $BC70 label=FrontDoor_LeaveCafe
  $BC70,$03 Fetch a random number from *#R$C1E5.
  $BC73,$04 Jump to #R$BC66 if bit 0 of this is set.
  $BC77,$05 Write #N$64 to *#R$C291.
  $BC7C,$06 Using #R$BC9E print #R$CF1F.
  $BC82,$01 Return.
N $BC83 There's an even chance that Trashman had too much to drink. If he did,
. then he's drunk for a while and doesn't get a bonus.
@ $BC83 label=FrontDoor_LeavePub
  $BC83,$03 Fetch a random number from *#R$C1E5.
  $BC86,$04 Jump to #R$BC66 if bit 0 of this is set.
  $BC8A,$05 Write #N$FF to *#R$C292.
  $BC8F,$06 Using #R$BC9E print #R$CE17.
  $BC95,$01 Return.

c $BC96 Print Bonus Message
@ $BC96 label=Print_BonusMessage
D $BC96 Prints what the householder has to say on the bottom two lines of the
. screen, and starts the message timer.
R $BC96 HL Pointer to the address of the message
N $BC96 Offers and replies both start with the address of their message.
  $BC96,$04 Fetch the address of the message.
  $BC9A,$03 Keep a pointer to whatever follows it in *#R$C38A.
  $BC9D,$01 Point #REGhl at the message.
N $BC9E Other messages are printed by starting here, with #REGhl already
. pointing at the text.
@ $BC9E label=Print_BonusMessage_Text
  $BC9E,$03 Set the print position to #N$50C0 (screen buffer).
  $BCA1,$05 Write #N$00 to *#R$C388 to restart the message timer.
  $BCA6,$03 Call #R$B081.
  $BCA9,$01 Point #REGhl at the screen position after the message.
N $BCAA Blank out the rest of the two lines, to remove any previous message.
@ $BCAA label=Print_BonusMessage_Blank_Loop
  $BCAA,$02 Set a counter for the #N$08 pixel lines in a character block.
  $BCAC,$01 Stash the screen position on the stack.
@ $BCAD label=Print_BonusMessage_BlankBlock_Loop
  $BCAD,$02 Blank out this pixel line.
  $BCAF,$01 Move down one pixel line.
  $BCB0,$02 Decrease the line counter by one and loop back to #R$BCAD until the
. character block is blank.
  $BCB2,$01 Restore the screen position from the stack.
  $BCB3,$01 Move right one character block.
  $BCB4,$02 Jump back to #R$BCAA until the end of the screen is reached.
  $BCB6,$01 Return.

c $BCB7 Draw Front Doors
@ $BCB7 label=Draw_FrontDoors
D $BCB7 Draws the front doors of the current houses on the screen if they've
. just been opened or closed.
N $BCB7 Check the house on the left.
  $BCB7,$04 Point #REGix at the current section of the street (*#R$C277).
  $BCBB,$04 Test whether this front door has just been opened.
  $BCBF,$04 Clear the "open the front door" flag.
  $BCC3,$03 Call #R$BCED if the front door has just been opened.
  $BCC6,$04 Test whether this front door has just been closed.
  $BCCA,$04 Clear the "close the front door" flag.
  $BCCE,$03 Call #R$BCED if the front door has just been closed.
N $BCD1 Check the house on the right.
  $BCD1,$05 Move #REGix on to the house on the right.
  $BCD6,$04 Test whether this front door has just been opened.
  $BCDA,$04 Clear the "open the front door" flag.
  $BCDE,$03 Call #R$BCED if the front door has just been opened.
  $BCE1,$04 Test whether this front door has just been closed.
  $BCE5,$04 Clear the "close the front door" flag.
  $BCE9,$03 Call #R$BCED if the front door has just been closed.
  $BCEC,$01 Return.
N $BCED Draw one front door, which is two character blocks high.
@ $BCED label=Draw_FrontDoor
  $BCED,$03 Fetch the low byte of the front door's position.
  $BCF0,$01 This is also the low byte of its screen buffer address.
  $BCF1,$03 Fetch the high byte of the front door's position.
  $BCF4,$03 Return if this house doesn't have a front door.
  $BCF7,$01 Keep a copy of the high byte in #REGc.
M $BCF8,$06 Point #REGhl at the matching tile address in the shadow buffer.
  $BCF8,$02,b$01 Keep only bits 0-1.
  $BCFA,$02,b$01 Set bits 3-5.
  $BCFC,$01 Copy the result into #REGh.
  $BCFD,$01 Double the address.
  $BCFE,$01 Fetch the high byte of the position again.
  $BCFF,$03 Set the size to one column by two rows.
M $BD02,$08 Work out the high byte of the screen buffer address.
  $BD02,$03 Move the screen third into bits 3-4.
  $BD05,$02,b$01 Keep only bits 3-5.
  $BD07,$02,b$01 Set bit 6.
  $BD09,$01 Copy the result into #REGd.
  $BD0A,$03 Jump to #R$B38C.

c $BD0D Update Pavement Bikes
@ $BD0D label=Update_Bikes
D $BD0D Moves both of the bikes which ride along the pavement.
  $BD0D,$04 Point #REGix at the first bike (#R$C2D4).
  $BD11,$02 Set a counter for both of the bikes.
@ $BD13 label=Update_Bikes_Loop
  $BD13,$03 Stash the bike counter and the bike pointer on the stack.
  $BD16,$03 Call #R$BD24.
  $BD19,$02 Restore the bike pointer from the stack.
  $BD1B,$05 Move to the next bike (each object is #N$0D bytes long).
  $BD20,$01 Restore the bike counter from the stack.
  $BD21,$02 Decrease the bike counter by one and loop back to #R$BD13 until
. both bikes have been moved.
  $BD23,$01 Return.

c $BD24 Update Bike
@ $BD24 label=Update_Bike
D $BD24 Moves one of the pavement bikes, and picks its animation frame.
R $BD24 IX Pointer to the bike's data
  $BD24,$03 Call #R$C023.
N $BD27 The street scrolling code calls this directly, to pick the frame without
. moving the bike.
@ $BD27 label=Animate_Bike
  $BD27,$03 Fetch the bike's position on the screen.
  $BD2A,$03 Return if this is #N$17 or higher, as it's off the screen.
  $BD2D,$03 Call #R$C13E.
  $BD30,$03 Set the distance to the next row of tile addresses to
. #N($0040,$04,$04).
  $BD33,$03 Fetch the height of the bike.
N $BD36 There are two animation frames, which are #N$40 bytes apart. The bike
. swaps between them on every pixel that it moves.
  $BD36,$06 Jump to #R$BD42 if the bike is on an odd pixel.
@ $BD3C label=Animate_Bike_FirstFrame_Loop
  $BD3C,$02 Reset bit 6 of the tile address to use the first frame.
  $BD3E,$01 Move down one row.
  $BD3F,$02 Decrease the row counter by one and loop back to #R$BD3C until the
. whole bike is done.
  $BD41,$01 Return.
N $BD42 The bike is on an odd pixel, so use the second frame.
@ $BD42 label=Animate_Bike_SecondFrame_Loop
  $BD42,$02 Set bit 6 of the tile address to use the second frame.
  $BD44,$01 Move down one row.
  $BD45,$02 Decrease the row counter by one and loop back to #R$BD42 until the
. whole bike is done.
  $BD47,$01 Return.

c $BD48 Update Dustcart
@ $BD48 label=Update_Dustcart
D $BD48 Moves the dustcart along the street. It drives four rows at a time, and
. waits at every stop so that Trashman can catch up with it.
  $BD48,$04 Point #REGix at the dustcart (#R$C2C7).
N $BD4C The dustcart only moves on every other call.
  $BD4C,$03 Fetch the dustcart's flags.
  $BD4F,$02,b$01 Flip bit 6.
  $BD51,$02 Test bit 6.
  $BD53,$03 Store the dustcart's flags.
  $BD56,$01 Return if bit 6 is set.
N $BD57 Has the dustcart reached its next stop?
  $BD57,$03 Fetch the dustcart's position on the screen.
  $BD5A,$04 Add *#R$C276 to give its position on the street.
  $BD5E,$03 Point #REGhl at #R$C27F.
  $BD61,$03 Jump to #R$BD68 if the dustcart has reached its next stop.
  $BD64,$03 Call #R$C023.
  $BD67,$01 Return.
N $BD68 The dustcart is at a stop.
@ $BD68 label=Dustcart_Wait
  $BD68,$03 Set the amount to subtract to #N($0001,$04,$04).
  $BD6B,$03 Fetch *#R$C27D.
  $BD6E,$03 Decrease the wait counter by one.
  $BD71,$03 Write the result back to *#R$C27D.
  $BD74,$01 Return if there's still time left to wait.
N $BD75 It's time to go. Trashman now has the full waiting time at the next
. stop, if there is one.
  $BD75,$06 Copy *#R$C27B to *#R$C27D.
  $BD7B,$03 Point #REGhl at #R$C279.
  $BD7E,$02 Return if the dustcart has already reached the end of the street.
  $BD80,$08 Add #N$04 to *#R$C27F.
  $BD88,$01 Return.

c $BD89 Handler: Dog Movement
@ $BD89 label=Handler_DogMovement
D $BD89 Decides where the dog goes. It chases Trashman while he's in one of the
. gardens, unless he's already hurt. Otherwise, it goes back home through the
. gap at #R$B917.
. #TABLE(default,centre,centre)
. { =h Dog data | =h Meaning }
. { #N($17), bit 0 | Only the left column is drawn }
. { #N($17), bit 1 | Hidden }
. { #N($17), bit 2 | Only the right column is drawn }
. { #N($17), bit 3 | Awake }
. { #N($17), bit 4 | Going around an obstacle }
. { #N($17), bit 5 | The last direction tried was up or down }
. TABLE#
N $BD89 Is there a dog here?
  $BD89,$04 Point #REGix at #R$C356.
  $BD8D,$03 Fetch *#R$C277.
  $BD90,$04 Test whether the dog is on the left side of the street.
  $BD94,$03 Set the offset of the flags for the house on the left.
  $BD97,$02 Jump to #R$BD9C if the dog is on the left side of the street.
  $BD99,$03 Set the offset of the flags for the house on the right.
@ $BD9C label=Dog_TestHouse
  $BD9C,$01 Point #REGhl at the flags for this house.
  $BD9D,$03 Return if there's no dog here.
  $BDA0,$01 Fetch the flags for this house.
N $BDA1 Keep the dog's current drawing data, so that it can be erased later.
  $BDA1,$0B Copy #N($0007,$04,$04) bytes from #R$C35D to #R$C356.
  $BDAC,$05 Decrease *#R$C387 by one and return if it's not zero.
  $BDB1,$02 Reset *#R$C387 to #N$06.
N $BDB3 Treading on the grass wakes the dog up.
  $BDB3,$04 Jump to #R$BDBC if the grass has been trodden on.
  $BDB7,$05 Return if the dog isn't awake.
@ $BDBC label=Dog_Awake
  $BDBC,$04 Set the "awake" flag.
  $BDC0,$06 Jump to #R$BDCD if the dog isn't mid-stride.
  $BDC6,$04 Clear the "mid-stride" flag.
  $BDCA,$03 Jump to #R$B8A6.
N $BDCD The dog is ready to move. Trashman's data is #N$18 bytes after the
. dog's, so *#REGix+#N$28 is his position.
@ $BDCD label=Dog_FindTrashman
  $BDCD,$03 Fetch the low byte of Trashman's position.
  $BDD0,$02,b$01 Keep only bits 0-4 (the column).
  $BDD2,$06 Jump to #R$BDDE if Trashman is on the left side of the street.
  $BDD8,$04 Jump to #R$BE4E if he isn't in the right garden (from column
. #N$16).
  $BDDC,$02 Jump to #R$BDE2.
N $BDDE Trashman is on the left side of the street.
@ $BDDE label=Dog_TestLeftGarden
  $BDDE,$04 Jump to #R$BE4E if he isn't in the left garden (up to column
. #N$09).
N $BDE2 Trashman is in one of the gardens, but the dog leaves him alone if he's
. already hurt.
@ $BDE2 label=Dog_TestInjured
  $BDE2,$06 Jump to #R$BE4E if Trashman is already injured.
N $BDE8 Chase Trashman! Set #REGc to his column and #REGb to his row.
  $BDE8,$03 Fetch the low byte of Trashman's position.
  $BDEB,$01 Copy this into #REGl.
  $BDEC,$02,b$01 Keep only bits 0-4 (the column).
  $BDEE,$01 Copy the column into #REGc.
  $BDEF,$03 Fetch the high byte of Trashman's position.
  $BDF2,$03 Multiply the position by eight, so that #REGh gives the row.
  $BDF5,$01 Copy the row into #REGa.
  $BDF6,$02,b$01 Keep only bits 0-4.
  $BDF8,$04 Subtract this from #N($15), as the dog's rows count upwards.
  $BDFC,$01 Copy the row into #REGb.
N $BDFD Replace the column and row in #REGc and #REGb with the directions which
. lead there.
@ $BDFD label=Dog_FindDirections
  $BDFD,$03 Fetch the low byte of the dog's position.
  $BE00,$02,b$01 Keep only bits 0-4 (the column).
  $BE02,$01 Compare this with the column to go to.
  $BE03,$02 Set the horizontal direction to right.
  $BE05,$02 Jump to #R$BE09 if the dog is to the left of the column.
  $BE07,$02 Set the horizontal direction to left.
@ $BE09 label=Dog_FindVerticalDirection
  $BE09,$03 Fetch the dog's row.
  $BE0C,$01 Compare this with the row to go to.
  $BE0D,$02 Set the vertical direction to down.
  $BE0F,$02 Jump to #R$BE13 if the dog is level with the row, or above it.
  $BE11,$02 Set the vertical direction to up.
N $BE13 #REGb should be the direction to try first. Swap them over if the last
. direction tried was up or down, so that the dog alternates between the two.
@ $BE13 label=Dog_ChooseFirstDirection
  $BE13,$06 Jump to #R$BE1C if the last direction tried was left or right.
  $BE19,$03 Swap #REGb and #REGc.
N $BE1C #R$BE75 doesn't return here if the dog moves, so the code only carries
. on to the next direction when the way is blocked.
@ $BE1C label=Dog_TryDirections
  $BE1C,$06 Jump to #R$BE35 if the dog is going around an obstacle.
  $BE22,$03 Fetch the dog's current direction and flags.
  $BE25,$03 Jump to #R$BE35 if the dog is already facing the second direction.
  $BE28,$06 Call #R$BE75 with the first direction.
  $BE2E,$04 Set the "going around an obstacle" flag.
  $BE32,$03 Change to the second direction.
N $BE35 Carry on in the direction which the dog is facing now. This is either
. its way around an obstacle, or the second direction. The first direction is
. only tried again if this is blocked.
@ $BE35 label=Dog_KeepGoing
  $BE35,$03 Call #R$BE75.
  $BE38,$04 Clear the "going around an obstacle" flag.
  $BE3C,$06 Call #R$BE75 with the first direction.
N $BE42 The only thing left to try is the opposite of the second direction.
  $BE42,$01 Copy the second direction into #REGa.
  $BE43,$02,b$01 Flip bit 4 to turn it around.
  $BE45,$06 Call #R$BE75 with this direction.
N $BE4B The dog can't move at all.
  $BE4B,$03 Jump to #R$B8A6.
N $BE4E There's nobody to chase, so the dog goes home.
@ $BE4E label=Dog_GoHome
  $BE4E,$05 Return if the dog is hidden, as it's already home.
  $BE53,$04 Fetch the column and row of the gap from *#R$B917.
  $BE57,$02 Jump to #R$BDFD.

c $BE59 Handler: Bitten By Dog
@ $BE59 label=Handler_BittenByDog
D $BE59 Checks if the dog has caught Trashman, by comparing their attribute
. buffer addresses. If they match then Trashman is slowed down for a while, and
. #R$C221 is printed.
R $BE59 IX Pointer to the dog's data (#R$C356)
N $BE59 Trashman's data (#R$C36E) is #N$18 bytes after the dog's data, so
. *#REGix+#N$28 is Trashman's own position (his offset #N$10).
  $BE59,$06 Fetch the dog's position.
  $BE5F,$06 Fetch Trashman's position.
  $BE65,$04 Return if the dog and Trashman aren't at the same position.
N $BE69 The dog has caught Trashman.
@ $BE69 label=Handler_BittenByDog_Caught
  $BE69,$05 Write #N$64 to *#R$C290 to slow Trashman down.
  $BE6E,$06 Using #R$BC9E print #R$C221.
  $BE74,$01 Return.

c $BE75 Move Dog
@ $BE75 label=Move_Dog
D $BE75 Tries to move the dog one step in its current direction. If the way is
. blocked this returns to the caller, which can then try another direction. If
. the dog does move then the caller's return address is discarded, so that no
. other directions are tried.
R $BE75 IX Pointer to the dog's data (#R$C356)
N $BE75 Remember which axis this attempt is on. #R$BD89 uses this to decide
. which direction to try first next time.
  $BE75,$04 Reset bit 5 of *#REGix+#N$17 (horizontal).
  $BE79,$06 Jump to #R$BE83 if the dog is facing left or right.
  $BE7F,$04 Set bit 5 of *#REGix+#N$17 (vertical).
N $BE83 Each entry in the table is a word, which is added to the attribute
. buffer address to move one character block right, down, left or up.
@ $BE83 label=Move_Dog_FindOffset
  $BE83,$03 Point #REGhl at #R$C1E7.
  $BE86,$02 Set the high byte of the table offset to #N$00.
  $BE88,$03 Fetch the dog's direction.
  $BE8B,$02,b$01 Keep only bits 3-4 (the direction).
  $BE8D,$02 Divide by four to give the table offset.
  $BE8F,$02 Point #REGhl at the entry for this direction.
  $BE91,$03 Fetch the movement offset into #REGde.
  $BE94,$06 Fetch the dog's position.
  $BE9A,$01 Add the movement offset to give the dog's new position.
N $BE9B The dog can't leave the screen, or go out of the front of the garden.
. This only needs checking when it moves left or right.
  $BE9B,$06 Jump to #R$BEB8 if the dog is facing up or down.
  $BEA1,$01 Copy the low byte of the new position into #REGa.
  $BEA2,$06 Jump to #R$BEB2 if the dog is facing right.
N $BEA8 The dog is facing left.
  $BEA8,$02,b$01 Keep only bits 0-4 (the column).
  $BEAA,$03 Return if the dog would go off the left edge of the screen (and
. wrap around to column #N$1F).
  $BEAD,$03 Return if the dog would leave the garden on the right (column
. #N$15).
  $BEB0,$02 Jump to #R$BEB8.
N $BEB2 The dog is facing right.
@ $BEB2 label=Move_Dog_FacingRight
  $BEB2,$02,b$01 Keep only bits 0-4 (the column).
  $BEB4,$01 Return if the dog would go off the right edge of the screen (and
. wrap around to column #N$00).
  $BEB5,$03 Return if the dog would leave the garden on the left (column
. #N$0A).
N $BEB8 Obstacles have bit 7 set in their attribute byte.
@ $BEB8 label=Move_Dog_TestObstacle
  $BEB8,$04 Jump to #R$BEF9 if there's an obstacle at the new position.
N $BEBC The way is clear. Bit 5 of *#R$C386 (which is *#REGix+#N$30 here) is set
. while the dog is passing through the gap at #R$B917. If it was, then the dog
. is now coming out of the other side, so one column of it can be seen again.
  $BEBC,$04 Test bit 5 of *#REGix+#N$30.
  $BEC0,$04 Reset bit 5 of *#REGix+#N$30.
  $BEC4,$02 Jump to #R$BEE0 if the dog wasn't passing through the gap.
  $BEC6,$06 Jump to #R$BED6 if the dog is facing right.
N $BECC The dog is coming out facing left, so only its left column is drawn.
  $BECC,$04 Reset bit 1 of *#REGix+#N$17 (the dog is hidden).
  $BED0,$04 Set bit 0 of *#REGix+#N$17 (draw the left column only).
  $BED4,$02 Jump to #R$BEE8.
N $BED6 The dog is coming out facing right, so only its right column is drawn.
@ $BED6 label=Move_Dog_AppearRight
  $BED6,$04 Reset bit 1 of *#REGix+#N$17 (the dog is hidden).
  $BEDA,$04 Set bit 2 of *#REGix+#N$17 (draw the right column only).
  $BEDE,$02 Jump to #R$BEE8.
N $BEE0 The dog is out in the open, so all of it is drawn.
@ $BEE0 label=Move_Dog_FullyVisible
  $BEE0,$04 Reset bit 2 of *#REGix+#N$17.
  $BEE4,$04 Reset bit 0 of *#REGix+#N$17.
N $BEE8 The dog has moved, so make sure that the caller doesn't try any other
. directions.
@ $BEE8 label=Move_Dog_Moved
  $BEE8,$01 Discard the return address.
  $BEE9,$01 Stash the dog's new position on the stack.
  $BEEA,$03 Call #R$BE59.
N $BEED This is requested on every step the dog takes, not just when it bites.
  $BEED,$05 Set bit 1 of *#R$CC3D.
  $BEF2,$01 Restore the dog's new position from the stack.
  $BEF3,$03 Fetch the dog's direction.
  $BEF6,$03 Jump to #R$B88A to store the dog's new position.
N $BEF9 There's an obstacle in the way. The dog can only pass if it's level with
. the gap, so work out which row it needs to be on. This is one row different
. when it's facing up or down.
@ $BEF9 label=Move_Dog_Obstacle
  $BEF9,$03 Fetch the row of the gap from *#R$B918.
  $BEFC,$06 Jump to #R$BF0B if the dog is facing left or right.
  $BF02,$01 Increment the row by one.
  $BF03,$06 Jump to #R$BF0B if the dog is facing down.
  $BF09,$02 Subtract #N$02 from the row, as the dog is facing up.
@ $BF0B label=Move_Dog_TestRow
  $BF0B,$04 Return if the dog isn't on this row, as it's blocked.
  $BF0F,$04 Set bit 5 of *#REGix+#N$30 (the dog is passing through the gap).
  $BF13,$06 Jump to #R$BEE8 if the dog is already hidden.
  $BF19,$05 Return if the dog is facing up or down.
  $BF1E,$06 Jump to #R$BF3A if the dog is facing left.
N $BF24 The dog is going in facing right, so its right column disappears first.
  $BF24,$06 Jump to #R$BF30 if only the left column is being drawn.
  $BF2A,$04 Set bit 0 of *#REGix+#N$17 (draw the left column only).
  $BF2E,$02 Jump to #R$BEE8.
N $BF30 The left column now disappears too.
@ $BF30 label=Move_Dog_HideRight
  $BF30,$04 Reset bit 0 of *#REGix+#N$17.
  $BF34,$04 Set bit 1 of *#REGix+#N$17 (the dog is hidden).
  $BF38,$02 Jump to #R$BEE8.
N $BF3A The dog is going in facing left, so its left column disappears first.
@ $BF3A label=Move_Dog_EnterLeft
  $BF3A,$06 Jump to #R$BF46 if only the right column is being drawn.
  $BF40,$04 Set bit 2 of *#REGix+#N$17 (draw the right column only).
  $BF44,$02 Jump to #R$BEE8.
N $BF46 The right column now disappears too.
@ $BF46 label=Move_Dog_HideLeft
  $BF46,$04 Reset bit 2 of *#REGix+#N$17.
  $BF4A,$04 Set bit 1 of *#REGix+#N$17 (the dog is hidden).
  $BF4E,$02 Jump to #R$BEE8.

c $BF50 Check Trashman Hit
@ $BF50 label=Check_TrashmanHit
D $BF50 Checks whether any traffic has run into Trashman. Being hit on the road
. ends the game for the active player, but the bikes on the pavement only injure
. him.
  $BF50,$04 Point #REGix at #R$C36E.
N $BF54 Trashman can't be hit while any of him is out of sight (see
. #POKE(immunity,Immunity)).
  $BF54,$03 Fetch Trashman's flags.
  $BF57,$02,b$01 Keep only bits 0-2 (the visibility flags).
  $BF59,$01 Return if any of these are set.
  $BF5A,$06 Fetch Trashman's position.
N $BF60 Trashman can't walk into an obstacle, so if there's one where he already
. is then it must have run into him. When he's mid-stride to the left or right,
. he's also partly over the column which he's coming from.
  $BF60,$03 Fetch Trashman's direction and flags.
  $BF63,$04 Jump to #R$BF76 if he isn't mid-stride.
  $BF67,$04 Jump to #R$BF76 if he's facing up or down.
  $BF6B,$04 Jump to #R$BF79 if there's an obstacle at his position.
  $BF6F,$01 Move left one column.
  $BF70,$04 Jump to #R$BF76 if he's facing right.
  $BF74,$02 Move to the column on his right instead, as he's facing left.
@ $BF76 label=Check_TrashmanHit_TestObstacle
  $BF76,$03 Return if there's no obstacle here.
N $BF79 Something has hit Trashman. The column shows whether he's on the road.
@ $BF79 label=Check_TrashmanHit_TestRoad
  $BF79,$01 Fetch the low byte of the position.
  $BF7A,$02,b$01 Keep only bits 0-4 (the column).
  $BF7C,$04 Jump to #R$BF8E if this is to the left of the road (column #N$0C).
  $BF80,$04 Jump to #R$BF8E if this is to the right of the road (from column
. #N$14).
  $BF84,$01 Discard the return address, so that returning leaves the game loop.
  $BF85,$05 Set bit 0 of *#R$B008.
  $BF8A,$03 Call #R$BF9F.
  $BF8D,$01 Return.

c $BF8E Handler: Hit By Bike
@ $BF8E label=Handler_HitByBike
D $BF8E Slows Trashman down after he's been hit by a bike, plays a sound effect
. and prints a message.
  $BF8E,$05 Write #N$50 to *#R$C290 to slow Trashman down.
  $BF93,$05 Set bit 5 of *#R$CC3D.
  $BF98,$06 Using #R$BC9E print #R$C24A.
  $BF9E,$01 Return.

c $BF9F Flash Trashman
@ $BF9F label=Flash_Trashman
D $BF9F Flashes Trashman and the border after he's been run over, while making a
. noise which gets lower. There are #N$0F flashes, and each of them lasts for
. one frame longer than the last.
N $BF9F #HTML(#AUDIO0(run-over.wav)(#INCLUDE(RunOver)))
  $BF9F,$02 Set Trashman's first colour to #COLOUR$42.
  $BFA1,$03 Set the flash counter to #N$00 and the border to #INK$00.
@ $BFA4 label=Flash_Trashman_Loop
  $BFA4,$01 Increment the flash counter by one.
  $BFA5,$03 Return if this has reached #N$10.
  $BFA8,$01 Stash the flash counter and the border colour on the stack.
@ $BFA9 label=Flash_Trashman_Frame_Loop
  $BFA9,$02 Stash Trashman's colour, the frame counter and the border colour on
. the stack.
  $BFAB,$04 Point #REGix at #R$C36E.
  $BFAF,$03 Store Trashman's colour.
  $BFB2,$03 Call #R$B416.
  $BFB5,$01 Restore the frame counter and the border colour from the stack.
  $BFB6,$03 Point #REGhl at #R$CC3D.
N $BFB9 Make some noise until the next frame. The interrupt routine shows when
. that is, by setting bit 7 of #R$CC3D.
@ $BFB9 label=Flash_Trashman_Noise_Loop
  $BFB9,$03 Call #R$C1CD.
  $BFBC,$03 Fetch a random number from *#R$C1E5.
  $BFBF,$02,b$01 Keep only bits 3-4 (the speaker).
  $BFC1,$01 Merge in the border colour.
  $BFC2,$02 Send this to the speaker and the border.
N $BFC4 The length of the delay sets the pitch. It depends on the frame counter,
. so it starts off longer for each new flash.
  $BFC4,$07 Multiply the frame counter by four.
  $BFCB,$03 Copy this to #REGix (using the stack).
  $BFCE,$03 Use #N($FFFF) as the step, to take one off the delay each time.
@ $BFD1 label=Flash_Trashman_Delay_Loop
  $BFD1,$02 Decrease the delay by one.
  $BFD3,$04 Jump to #R$BFDB if the next frame has started.
  $BFD7,$02 Jump to #R$BFD1 until the delay has finished.
  $BFD9,$02 Jump to #R$BFB9.
N $BFDB The next frame has started.
@ $BFDB label=Flash_Trashman_NextFrame
  $BFDB,$02 Clear the "new frame" flag.
  $BFDD,$01 Restore Trashman's colour from the stack.
  $BFDE,$02 Decrease the frame counter by one and loop back to #R$BFA9 until
. this flash is done.
N $BFE0 Swap both of the colours for the next flash.
  $BFE0,$04 Swap Trashman's colour between #COLOUR$42 and #COLOUR$47.
  $BFE4,$01 Restore the flash counter and the border colour from the stack.
  $BFE5,$04 Swap the border colour between #INK$00 and #INK$06.
  $BFE9,$02 Jump to #R$BFA4.
N $BFEB Nothing reaches this, as #R$BFA5 returns when the flashes are done.
  $BFEB,$01 Return.

c $BFEC Update Street Objects
@ $BFEC label=Update_StreetObjects
D $BFEC Updates the four moving objects at the start of #R$C293. This takes
. three passes: move each object, wrap any which have reached the end of the
. street (giving them a new random speed), then match the speed of any object
. which is catching up with the one in front.
  $BFEC,$04 Point #REGix at #R$C293.
  $BFF0,$02 Set a counter for the four moving objects.
@ $BFF2 label=Update_StreetObjects_Move_Loop
  $BFF2,$01 Stash the object counter on the stack.
  $BFF3,$03 Call #R$C023.
  $BFF6,$05 Move to the next object (each one is #N$0D bytes long).
  $BFFB,$01 Restore the object counter from the stack.
  $BFFC,$02 Decrease the object counter by one and loop back to #R$BFF2 until
. all four objects have been moved.
N $BFFE Wrap any objects which have reached the end of the street.
@ $BFFE label=Update_StreetObjects_Wrapping
  $BFFE,$04 Point #REGix at #R$C293.
  $C002,$02 Set a counter for the four moving objects.
@ $C004 label=Update_StreetObjects_Wrapping_Loop
  $C004,$01 Stash the object counter on the stack.
  $C005,$03 Call #R$C14C.
  $C008,$05 Move to the next object (each one is #N$0D bytes long).
  $C00D,$01 Restore the object counter from the stack.
  $C00E,$02 Decrease the object counter by one and loop back to #R$C004 until
. all four objects have been checked.
N $C010 Stop the objects from running into each other.
@ $C010 label=Update_StreetObjects_MatchSpeed
  $C010,$04 Point #REGix at #R$C293.
  $C014,$02 Set a counter for the four moving objects.
@ $C016 label=Update_StreetObjects_MatchSpeed_Loop
  $C016,$01 Stash the object counter on the stack.
  $C017,$03 Call #R$C178.
  $C01A,$05 Move to the next object (each one is #N$0D bytes long).
  $C01F,$01 Restore the object counter from the stack.
  $C020,$02 Decrease the object counter by one and loop back to #R$C016 until
. all four objects have been checked.
  $C022,$01 Return.

c $C023 Move Street Object
@ $C023 label=Move_StreetObject
D $C023 Moves an object by however many pixels its speed is, then updates it in
. the shadow buffer. See #R$C293 for the layout of the data.
R $C023 IX Pointer to the object's data
  $C023,$03 Fetch the object's pixel offset and flags.
  $C026,$04 Jump to #R$C03B if it's moving up the screen.
N $C02A The object is moving down the screen.
  $C02A,$03 Subtract the speed from the pixel offset.
  $C02D,$04 Jump to #R$C042 if it's still in the same row.
  $C031,$02 Wrap the pixel offset back around.
  $C033,$03 Store the pixel offset and flags.
  $C036,$03 Move the object down by one row.
  $C039,$02 Jump to #R$C057.
N $C03B The object is moving up the screen.
@ $C03B label=Move_StreetObject_Up
  $C03B,$03 Add the speed to the pixel offset.
  $C03E,$04 Jump to #R$C04F if it's moved into the next row.
N $C042 The object is still in the same row, so only its pixel offset needs
. updating.
@ $C042 label=Move_StreetObject_SameRow
  $C042,$03 Store the pixel offset and flags.
  $C045,$07 Return if the object isn't on the screen.
  $C04C,$03 Jump to #R$C112.
N $C04F The object has moved into the row above.
@ $C04F label=Move_StreetObject_NextRow
  $C04F,$02 Wrap the pixel offset back around.
  $C051,$03 Store the pixel offset and flags.
  $C054,$03 Move the object up by one row.
N $C057 Place the whole object in the shadow buffer. Positions are counted up
. from the bottom of the screen, and give the row of the top of the object.
@ $C057 label=Place_StreetObject
  $C057,$07 Return if the object isn't on the screen.
  $C05E,$04 Jump to #R$C0A9 if it's partly off the top of the screen (row
. #N$14 or higher).
  $C062,$05 Jump to #R$C06F if it's partly off the bottom of the screen.
  $C067,$06 The whole object is visible, so use its full height.
  $C06D,$02 Jump to #R$C073.
N $C06F Only the top of the object is visible.
@ $C06F label=Place_StreetObject_OffBottom
  $C06F,$04 Set the visible height to the position plus one.
N $C073 Work out the addresses for the row which the object starts on.
@ $C073 label=Place_StreetObject_FindAddresses
  $C073,$03 Fetch the low byte of the object's attribute buffer address.
  $C076,$02,b$01 Keep only bits 0-4 (the column).
  $C078,$01 Copy the column into #REGc.
  $C079,$07 Subtract the position from #N$15 to give the row on the screen.
  $C080,$01 Copy the row into #REGe.
  $C081,$04 Rotate bits 0-2 of the row into bits 5-7, and copy this into #REGb.
  $C085,$02,b$01 Keep only bits 5-7.
  $C087,$01 Merge in the column.
  $C088,$06 Store the low byte of both the attribute buffer and the screen
. buffer addresses.
  $C08E,$03 Fetch the screen third.
  $C091,$02,b$01 Set bits 3-4 and 6 for the attribute buffer.
  $C093,$03 Set #REGd to the same, but for the shadow buffer.
  $C096,$03 Store the high byte of the attribute buffer address.
  $C099,$03 Fetch the screen third again, but in bits 3-4.
  $C09C,$02,b$01 Set bit 6 for the screen buffer.
  $C09E,$03 Store the high byte of the screen buffer address.
  $C0A1,$03 Point #REGde at the object's attributes in the shadow buffer.
  $C0A4,$03 None of the object's tiles need skipping.
  $C0A7,$02 Jump to #R$C0D8.
N $C0A9 Only the bottom of the object is visible.
@ $C0A9 label=Place_StreetObject_OffTop
  $C0A9,$08 Work out the visible height, and store it.
  $C0B1,$05 Subtract this from the full height to give the rows to skip.
  $C0B6,$06 Jump to #R$C0BD if the object is only one column wide.
  $C0BC,$01 Double this, as there are two tiles in each row.
N $C0BD #REGa now holds the number of tiles to skip. The visible part of the
. object starts on the top row of the playarea.
@ $C0BD label=Place_StreetObject_TopRow
  $C0BD,$03 Set #REGbc to the number of tiles to skip.
  $C0C0,$03 Fetch the low byte of the object's attribute buffer address.
  $C0C3,$02,b$01 Keep only bits 0-4 (the column).
  $C0C5,$02,b$01 Set bit 6 to move this to the top row of the playarea.
  $C0C7,$01 Copy the result into #REGe.
  $C0C8,$06 Store the low byte of both the attribute buffer and the screen
. buffer addresses.
  $C0CE,$02 Point #REGde at the object's attributes in the shadow buffer.
  $C0D0,$04 Store the high byte of the attribute buffer address.
  $C0D4,$04 Store the high byte of the screen buffer address.
N $C0D8 The graphics data is all of the tile addresses, followed by all of the
. attributes. Copy the attributes first.
@ $C0D8 label=Place_StreetObject_Copy
  $C0D8,$06 Fetch the address of the object's graphics data.
  $C0DE,$03 Stash the number of tiles to skip and the graphics address on the
. stack.
  $C0E1,$01 Skip the attributes for any rows which aren't visible.
  $C0E2,$03 Fetch the full height of the object.
  $C0E5,$06 Jump to #R$C0ED if the object is only one column wide.
  $C0EB,$02 Double this, as there are two tiles in each row.
N $C0ED #REGbc is now the number of tiles in the whole object, which gives the
. length of the tile addresses to skip over.
@ $C0ED label=Place_StreetObject_CopyAttributes
  $C0ED,$02 Double this, as each tile address is two bytes.
  $C0EF,$01 Move past the tile addresses to the attributes.
  $C0F0,$06 Fetch the visible height and the width.
  $C0F6,$02 Stash the size and the shadow buffer address on the stack.
  $C0F8,$03 Call #R$B1B2.
N $C0FB Now copy the tile addresses.
  $C0FB,$01 Restore the shadow buffer address from the stack.
M $C0FC,$08 Point #REGde at the matching tile addresses in the shadow buffer.
  $C0FC,$01 Double the address.
  $C0FD,$03 Keep only bits 0-2 of the high byte.
  $C100,$02,b$01 Set bits 4-6.
  $C102,$02 Copy the result into #REGde.
  $C104,$03 Restore the size, the graphics address and the number of tiles to
. skip from the stack.
  $C107,$06 Skip the tile addresses for any rows which aren't visible.
@ $C10D label=Place_StreetObject_CopyTiles
  $C10D,$02 Double the width, as each tile address is two bytes.
  $C10F,$03 Call #R$B293.
N $C112 Add the pixel offset to every tile address. The tiles in each column are
. stored one after another, so starting part of the way through a tile makes the
. whole object scroll up smoothly.
@ $C112 label=Place_StreetObject_PixelOffset
  $C112,$03 Call #R$C13E.
  $C115,$03 Fetch the visible height.
  $C118,$03 Fetch the object's pixel offset and flags.
  $C11B,$02,b$01 Keep only bits 0-2 (the pixel offset).
  $C11D,$01 Copy the pixel offset into #REGc.
  $C11E,$03 Set the distance to the next row to #N($003D,$04,$04), which is
. one row of tile addresses less the three bytes moved across.
@ $C121 label=Place_StreetObject_PixelOffset_Loop
  $C121,$01 Fetch the low byte of the tile address.
  $C122,$02,b$01 Keep only bits 3-7.
  $C124,$02 Merge in the pixel offset, and store the result.
  $C126,$03 Set bit 7 of the high byte, so that this block isn't protected.
  $C129,$02 Move on to the high byte of the next tile address.
  $C12B,$06 Jump to #R$C13A if the object is only one column wide.
  $C131,$02 Fetch the low byte of this tile address.
  $C133,$02,b$01 Keep only bits 3-7.
  $C135,$02 Merge in the pixel offset, and store the result.
  $C137,$03 Set bit 7 of the high byte, so that this block isn't protected.
@ $C13A label=Place_StreetObject_PixelOffset_Next
  $C13A,$01 Move down one row.
  $C13B,$02 Decrease the row counter by one and loop back to #R$C121 until the
. whole object is done.
  $C13D,$01 Return.

c $C13E Find Tile Address
@ $C13E label=Find_ObjectTileAddress
D $C13E Finds where the tile address for a character block is kept in the shadow
. buffer.
R $C13E IX Pointer to the object's data
R $C13E O:HL Pointer to the tile address
  $C13E,$06 Fetch the object's attribute buffer address.
N $C144 Anything with a position already in #REGhl starts here instead.
@ $C144 label=Find_TileAddress
  $C144,$01 Double the address, as there are two bytes for each tile.
  $C145,$03 Keep only bits 0-2 of the high byte.
  $C148,$02,b$01 Set bits 4-6.
  $C14A,$01 Copy the result into #REGh.
  $C14B,$01 Return.

c $C14C Wrap Traffic
@ $C14C label=Wrap_Traffic
D $C14C Moves a car back to the other end of the street once it's driven off
. this one, and gives it a new random speed.
R $C14C IX Pointer to the car's data
  $C14C,$04 Test which way the car is moving.
  $C150,$03 Point #REGhl at #R$C38C.
  $C153,$02 Jump to #R$C15A if the car is moving down the screen.
  $C155,$02 Cars moving up the screen finish at #N$20.
  $C157,$01 They start again from *#R$C38C.
  $C158,$02 Jump to #R$C15D.
N $C15A It's the other way around for cars moving down the screen.
@ $C15A label=Wrap_Traffic_Down
  $C15A,$01 Finish at *#R$C38C.
  $C15B,$02 Start again from #N$20.
N $C15D #REGa is now where the car finishes, and #REGc is where it starts again.
@ $C15D label=Wrap_Traffic_TestPosition
  $C15D,$04 Return if the car hasn't finished yet.
  $C161,$03 Move the car back to the start.
  $C164,$02 Stash the car pointer on the stack.
  $C166,$03 Call #R$C1CD.
  $C169,$02 Restore the car pointer from the stack.
  $C16B,$03 Fetch a random number from *#R$C1E5.
  $C16E,$02,b$01 Keep only bits 0-1.
  $C170,$02 Jump to #R$C174 if this isn't zero.
  $C172,$02 Use a speed of #N$02 instead, as the car would never move.
@ $C174 label=Wrap_Traffic_StoreSpeed
  $C174,$03 Store the car's new speed.
  $C177,$01 Return.

c $C178 Match Traffic Speed
@ $C178 label=Match_TrafficSpeed
D $C178 Stops a car from driving into the one in front. If there's another car
. #N$06 rows ahead in the same lane, then this car changes to the same speed.
R $C178 IX Pointer to the car's data
  $C178,$07 Set #REGb to the distance between the two ends of the street
. (*#R$C38C minus #N$20).
  $C17F,$03 Fetch the car's position.
  $C182,$06 Jump to #R$C196 if the car is moving up the screen.
N $C188 Look further down the screen, allowing for wrapping around.
  $C188,$02 Subtract #N$06 rows from the position.
  $C18A,$04 Jump to #R$C1A0 if this is lower than #N($20), as it doesn't wrap.
  $C18E,$03 Jump to #R$C193 if this is the end of the street.
  $C191,$02 Jump to #R$C1A0 if this isn't past the end of the street.
@ $C193 label=Match_TrafficSpeed_WrapDown
  $C193,$01 Wrap the position around to the other end.
  $C194,$02 Jump to #R$C1A0.
N $C196 Look further up the screen, allowing for wrapping around.
@ $C196 label=Match_TrafficSpeed_Up
  $C196,$02 Add #N$06 rows to the position.
  $C198,$04 Jump to #R$C1A0 if this is lower than #N($20), as it doesn't wrap.
  $C19C,$03 Jump to #R$C1A0 if this hasn't reached the start of the screen yet.
  $C19F,$01 Wrap the position around to the other end.
N $C1A0 Is there another car at this position?
@ $C1A0 label=Match_TrafficSpeed_FindCar
  $C1A0,$03 Fetch the low byte of this car's screen buffer address.
  $C1A3,$02 Stash the car pointer on the stack.
  $C1A5,$04 Point #REGix at #R$C293.
  $C1A9,$02 Set a counter for the four cars.
  $C1AB,$03 Set the distance to the next car to #N($000D,$04,$04).
@ $C1AE label=Match_TrafficSpeed_FindCar_Loop
  $C1AE,$05 Jump to #R$C1BA if this car is at the position.
@ $C1B3 label=Match_TrafficSpeed_NextCar
  $C1B3,$02 Move to the next car.
  $C1B5,$02 Decrease the car counter by one and loop back to #R$C1AE until all
. four cars have been checked.
  $C1B7,$02 Restore the car pointer from the stack.
  $C1B9,$01 Return.
N $C1BA There is, but it only matters if it's in the same lane.
@ $C1BA label=Match_TrafficSpeed_TestLane
  $C1BA,$01 Keep the position in #REGc.
  $C1BB,$04 Compare the low bytes of the two screen buffer addresses.
  $C1BF,$02,b$01 Keep only bits 0-4 (the column).
  $C1C1,$01 Fetch the position again.
  $C1C2,$02 Jump to #R$C1B3 if the columns are different.
  $C1C4,$03 Fetch the speed of the car in front.
  $C1C7,$02 Restore the car pointer from the stack.
  $C1C9,$03 Store this as the car's own speed.
  $C1CC,$01 Return.

c $C1CD Update Random Number
@ $C1CD label=Update_RandomNumber
D $C1CD Works out the next random number, and stores it at #R$C1E5.
  $C1CD,$04 Point #REGix at #R$C1E5.
N $C1D1 The next bit to add is bit 0 of the second byte, flipped if bit 4 of the
. first byte is set.
  $C1D1,$04 Fetch bit 0 of the second byte into the carry flag.
  $C1D5,$06 Jump to #R$C1DC if bit 4 of the first byte isn't set.
  $C1DB,$01 Flip the carry flag.
N $C1DC Rotate this into both of the bytes.
@ $C1DC label=Update_RandomNumber_Rotate
  $C1DC,$04 Rotate the first byte left, bringing in the new bit.
  $C1E0,$04 Rotate the second byte left, bringing in the bit which came out of
. the first byte.
  $C1E4,$01 Return.

g $C1E5 Random Number
@ $C1E5 label=Random_Number
D $C1E5 The current random number, which is updated by #R$C1CD.
  $C1E5,$02,$01

g $C1E7 Table: Movement Offsets
@ $C1E7 label=Movement_Offsets
D $C1E7 What to add to a position to move by one character block. These are in
. the same order as the directions.
W $C1E7,$02 Right.
W $C1E9,$02 Down.
W $C1EB,$02 Left.
W $C1ED,$02 Up.

t $C1EF Messaging: Bonus
@ $C1EF label=Messaging_Bonus
  $C1EF,$06,$05:$01 #FONT$E417,attr=$30,chars=$00(Bonus)(bonus)

t $C1F5 Messaging: Score
@ $C1F5 label=Messaging_Score
  $C1F5,$06,$05:$01 #FONT$E417,attr=$30,chars=$00(Score)(score)

t $C1FB Messaging: You have not collected all the bins
@ $C1FB label=Messaging_NotAllTheBins
  $C1FB,$26,$20,$05:$01 #TABLE(default,centre)
. { #FONT$E417,attr=$30,chars=$00(You have not collected  all  the)(all-the-bins-1) }
. { #FONT$E417,attr=$30,chars=$00(bins.)(all-the-bins-2) }
. TABLE#

t $C221 Messaging: Ouch! Scat, before I bite YOUR leg orf
@ $C221 label=Messaging_LegOrf
  $C221,$29,$20,$08:$01 #TABLE(default,centre)
. { #FONT$E417,attr=$30,chars=$00(Ouch!  Scat, before I bite  YOUR)(leg-orf-1) }
. { #FONT$E417,attr=$30,chars=$00(leg orf.)(leg-orf-2) }
. TABLE#

t $C24A Messaging: Ouch! Ge'orf the pavement you brat
@ $C24A label=Messaging_Brat
  $C24A,$26,$20,$05:$01 #TABLE(default,centre)
. { #FONT$E417,attr=$30,chars=$00(Ouch!    Ge'orf the pavement you)(brat-1) }
. { #FONT$E417,attr=$30,chars=$00(brat.)(brat-2) }
. TABLE#

g $C270 Number Of Bins String
@ $C270 label=String_NumberOfBins
D $C270 Points to how many bins there are to collect on the current street.
. #TABLE(default,centre)
. { #R$B01E }
. { #R$B023 }
. { #R$B027 }
. { #R$B02D }
. { #R$B033 }
. { #R$B038 }
. { #R$B03C }
. TABLE#
W $C270,$02

g $C272 Time Remaining
@ $C272 label=Time_Remaining
D $C272 The time left, which is also the bonus for finishing the street. This is
. stored in BCD with the lowest digits first, so for "250" the first byte is
. #N$50 and the second is #N$02.
N $C272 See #POKE(time_left,Time left for current level).
  $C272,$02,$01

g $C274 Bin Points
@ $C274 label=Bin_Points
D $C274 The points which are added to the score when an emptied bin is returned
. (see #R$BA8E).
W $C274,$02

g $C276 Street Scroll Position
@ $C276 label=Street_ScrollPosition
D $C276 How far along the street the screen has scrolled. Adding this to a
. position on the screen gives the position on the street.
  $C276,$01

g $C277 Current Street Section
@ $C277 label=Street_CurrentSection
D $C277 Points into #R$C38D. The pair of houses in the middle of the view starts
. #N$18 bytes after this.
W $C277,$02

g $C279 Street End
@ $C279 label=Street_End
D $C279 Where the street ends. The dustcart has no more stops once it gets here,
. and going past it is how Trashman leaves the street (see #R$B591).
  $C279,$01

g $C27A House Count
@ $C27A label=House_Count
D $C27A The number of houses to check when working out whether the street is
. finished (see #R$B56F).
  $C27A,$01

g $C27B Dustcart Waiting Time
@ $C27B label=Dustcart_WaitingTime
D $C27B How long the dustcart waits at each stop. This is copied to #R$C27D
. every time that the dustcart sets off.
W $C27B,$02

g $C27D Dustcart Wait Counter
@ $C27D label=Dustcart_WaitCounter
D $C27D Counts down while the dustcart is waiting at a stop.
W $C27D,$02

g $C27F Dustcart Next Stop
@ $C27F label=Dustcart_NextStop
D $C27F The position on the street where the dustcart stops next.
  $C27F,$01

t $C280 Messaging: Road Name
@ $C280 label=Messaging_RoadName
D $C280 The name of the current street. This is only a placeholder until
. #R$A944 copies in the data for the street.
  $C280,$0E,$0D:$01 Placeholder.

g $C28E Trashman Movement Delay
@ $C28E label=Trashman_MovementDelay
D $C28E Trashman can only move when both of these counters reach zero. The first
. is made longer while he's slowed down by #R$C290 or #R$C291.
  $C28E,$02,$01

g $C290 Injury Slowdown Counter
@ $C290 label=Injury_SlowdownCounter
D $C290 How long Trashman is slowed down for, after being bitten by the dog
. (#R$BE59) or hit by a bike (#R$BF8E).
  $C290,$01

g $C291 Food Slowdown Counter
@ $C291 label=Food_SlowdownCounter
D $C291 How long Trashman is slowed down for, after eating too quickly (see
. #R$CF1F).
  $C291,$01

g $C292 Drunk Counter
@ $C292 label=Drunk_Counter
D $C292 How long Trashman is drunk for (see #R$CE17). The controls are ignored
. for some of this time, and he either keeps going or turns at random.
  $C292,$01

g $C293 Table: Street Objects
@ $C293 label=Table_StreetObjects
D $C293 Four cars, the dustcart and two pavement bikes. Only the column is used
. from the two buffer addresses, as #R$C057 works out the rest of them. The
. positions in the level data are #N$0C rows too high, because #R$B591 scrolls
. the street by that much when it's first drawn.
. #TABLE(default,centre,centre)
. { =h Byte | =h Meaning }
. { #N$00 | Position, in rows up from the bottom of the playarea }
. { #N$01-#N$02 | Screen buffer address }
. { #N$03 | Visible height }
. { #N$04 | Width }
. { #N$05-#N$06 | Attribute buffer address }
. { #N($07), bits 0-2 | Pixel offset }
. { #N($07), bit 6 | Dustcart only: moves on every other call }
. { #N($07), bit 7 | Moving down the screen }
. { #N$08 | Speed, in pixels }
. { #N$09-#N$0A | Address of the graphics }
. { #N$0B | Position where it's gone off the top of the screen }
. { #N$0C | Full height }
. TABLE#
N $C293 Object #N($01+(#PC-$C293)/$0D).
  $C293,$01 Position.
W $C294,$02 Screen buffer address.
  $C296,$01 Visible height.
  $C297,$01 Width.
W $C298,$02 Attribute buffer address.
  $C29A,$01 Direction and pixel offset.
  $C29B,$01 Speed, in pixels.
W $C29C,$02 Address of the graphics.
  $C29E,$01 Position where it's gone off the top of the screen.
  $C29F,$01 Full height.
L $C293,$0D,$07

g $C2EE Table: Parked Cars
@ $C2EE label=Table_ParkedCars
D $C2EE The cars which are parked along the street. These have the same layout
. as the objects in #R$C293, but they never move.
N $C2EE Object #N($01+(#PC-$C2EE)/$0D).
  $C2EE,$01 Position.
W $C2EF,$02 Screen buffer address.
  $C2F1,$01 Visible height.
  $C2F2,$01 Width.
W $C2F3,$02 Attribute buffer address.
  $C2F5,$01 Direction and pixel offset (not used).
  $C2F6,$01 Speed (not used).
W $C2F7,$02 Address of the graphics.
  $C2F9,$01 Position where it's gone off the top of the screen.
  $C2FA,$01 Full height.
L $C2EE,$0D,$08

g $C356 Previous Dog Drawing Data
@ $C356 label=Dog_PreviousDrawingData
D $C356 A copy of the first #N$07 bytes of #R$C35D from before the dog moved,
. which is used to erase it.
  $C356,$01 Row.
W $C357,$02 Screen buffer address.
  $C359,$01 Height of the sprite.
  $C35A,$01 Width of the sprite.
W $C35B,$02 Attribute buffer address.

g $C35D Dog Data
@ $C35D label=Dog_Data
D $C35D The current data for the dog. Together with #R$C356 this has the same
. layout as #R$C36E, so offsets are counted from #R$C356.
  $C35D,$01 Row.
@ $C35E label=Dog_ScreenBuffer
W $C35E,$02 Screen buffer address.
@ $C360 label=Dog_SpriteHeight
  $C360,$01 Height of the sprite.
@ $C361 label=Dog_SpriteWidth
  $C361,$01 Width of the sprite.
@ $C362 label=Dog_AttributeBuffer
W $C362,$02 Attribute buffer address.
@ $C364 label=Dog_SpriteGraphics
W $C364,$02 Address of the sprite graphics.
@ $C366 label=Dog_Position
W $C366,$02 Position in #R$7840.
@ $C368 label=Dog_Colour
  $C368,$01 Colour.
@ $C369 label=Dog_Direction
  $C369,$01 Direction and flags (see #R$B724).
@ $C36A label=Dog_AnimationTablePointer
W $C36A,$02 Address of the animation table.
@ $C36C label=Dog_SpriteColumnLength
  $C36C,$01 Length of each column of the sprite, in bytes.
@ $C36D label=Dog_Flags
  $C36D,$01 Flags (see #R$BD89).

g $C36E Player Data
@ $C36E label=Player_Data
D $C36E Everything about Trashman. The routines which move him use #REGix to
. point here, so the offsets in their comments are counted from this address.
N $C36E A copy of the data at #R$C375 from before he moved, which is used to
. erase him.
  $C36E,$01 Row.
W $C36F,$02 Screen buffer address.
  $C371,$01 Height of the sprite.
  $C372,$01 Width of the sprite.
W $C373,$02 Attribute buffer address.
N $C375 The current data.
@ $C375 label=Player_Row
  $C375,$01 Row.
@ $C376 label=Player_ScreenBuffer
W $C376,$02 Screen buffer address.
@ $C378 label=Player_SpriteHeight
  $C378,$01 Height of the sprite.
@ $C379 label=Player_SpriteWidth
  $C379,$01 Width of the sprite.
@ $C37A label=Player_AttributeBuffer
W $C37A,$02 Attribute buffer address.
@ $C37C label=Player_SpriteGraphics
W $C37C,$02 Address of the sprite graphics.
@ $C37E label=Player_Position
W $C37E,$02 Position in #R$7840.
@ $C380 label=Player_Colour
  $C380,$01 Colour.
@ $C381 label=Player_Direction
  $C381,$01 Direction and flags (see #R$B724).
@ $C382 label=Player_AnimationTable
W $C382,$02 Address of the animation table.
@ $C384 label=Player_SpriteColumnLength
  $C384,$01 Length of each column of the sprite, in bytes.
@ $C385 label=Player_Flags
  $C385,$01 Flags (see #R$B724).
N $C386 #TABLE(default,centre,centre)
. { =h Bit | =h Meaning }
. { #N$00 | Inside a house }
. { #N$04 | Walking on the grass }
. { #N$05 | The dog is passing through the gap }
. { #N$07 | Already erased, while he's inside a house }
. TABLE#
@ $C386 label=Player_HouseFlags
  $C386,$01

g $C387 Dog Movement Delay
@ $C387 label=Dog_MovementDelay
D $C387 The dog only moves when this counts down to zero.
  $C387,$01

g $C388 Message Timer
@ $C388 label=Message_Timer
D $C388 Counts down while a message is being shown. The message is cleared when
. this reaches #N$01.
  $C388,$01

g $C389 Offer Flags
@ $C389 label=Offer_Flags
D $C389 #TABLE(default,centre,centre)
. { =h Bit | =h Meaning }
. { #N$00 | An offer has been made }
. { #N$01 | Flips so that #R$C388 only counts down every other time }
. TABLE#
  $C389,$01

g $C38A Offer Pointer
@ $C38A label=Offer_Pointer
D $C38A Points at the next part of the current offer in #R$CC3E.
W $C38A,$02

g $C38C Traffic Wrap Position
@ $C38C label=Traffic_WrapPosition
D $C38C Moving traffic runs between this position and #N$20. Anything which
. reaches one end goes back to the other (see #R$C14C).
  $C38C,$01

g $C38D Street Map
@ $C38D label=Street_Map
D $C38D The houses along the current street, starting with the empty space
. before the first ones. Each house uses #N$0C bytes, and they alternate between
. the left and the right side of the street.
. #TABLE(default,centre,centre)
. { =h Bytes | =h Meaning }
. { #N$00-#N$01 | Address of the picture }
. { #N$02-#N$03 | Position of the bin }
. { #N$04-#N$05 | Address of the bin tile }
. { #N$06-#N$07 | Position of the gate }
. { #N$08 | Row of the gap which the dog can use }
. { #N$09 | Flags (see #R$B724) }
. { #N$0A-#N$0B | Position of the front door }
. TABLE#
N $C38D Entry #N($01+(#PC-$C38D)/$0C).
W $C38D,$02 Address of the picture.
W $C38F,$02 Position of the bin.
W $C391,$02 Address of the bin tile.
W $C393,$02 Position of the gate.
  $C395,$01 Row of the gap which the dog can use.
  $C396,$01 Flags (see #R$B724).
W $C397,$02 Position of the front door.
L $C38D,$0C,$14
N $C47D Copying a level to #R$C270 always moves #N$0217 bytes, which stops
. partway through this entry. Even the longest street only has #N$10 of them.
W $C47D,$02 Address of the picture.
W $C47F,$02 Position of the bin.
W $C481,$02 Address of the bin tile.
W $C483,$02 Position of the gate.
  $C485,$01 Row of the gap which the dog can use.
  $C486,$01 Flags (see #R$B724).

u $C487
S $C487,$0E

b $C495 Table: Trashman Animation
@ $C495 label=Trashman_AnimationTable
D $C495 The sprites for each direction that Trashman can face.
. #R$B8A6 uses the direction and flags to find the entry.
N $C495 Facing right, carrying a bin.
  $C495,$01 Height: #N(#PEEK(#PC)).
  $C496,$01 Width: #N(#PEEK(#PC)).
W $C497,$02 Graphics.
W $C499,$02 Offset from the character's position.
  $C49B,$02 Unused.
N $C49D Facing down, carrying a bin.
  $C49D,$01 Height: #N(#PEEK(#PC)).
  $C49E,$01 Width: #N(#PEEK(#PC)).
W $C49F,$02 Graphics.
W $C4A1,$02 Offset from the character's position.
  $C4A3,$02 Unused.
N $C4A5 Facing left, carrying a bin.
  $C4A5,$01 Height: #N(#PEEK(#PC)).
  $C4A6,$01 Width: #N(#PEEK(#PC)).
W $C4A7,$02 Graphics.
W $C4A9,$02 Offset from the character's position.
  $C4AB,$02 Unused.
N $C4AD Facing up, carrying a bin.
  $C4AD,$01 Height: #N(#PEEK(#PC)).
  $C4AE,$01 Width: #N(#PEEK(#PC)).
W $C4AF,$02 Graphics.
W $C4B1,$02 Offset from the character's position.
  $C4B3,$02 Unused.
N $C4B5 Facing right, mid-stride, carrying a bin.
  $C4B5,$01 Height: #N(#PEEK(#PC)).
  $C4B6,$01 Width: #N(#PEEK(#PC)).
W $C4B7,$02 Graphics.
W $C4B9,$02 Offset from the character's position.
  $C4BB,$02 Unused.
N $C4BD Facing down, mid-stride, carrying a bin.
  $C4BD,$01 Height: #N(#PEEK(#PC)).
  $C4BE,$01 Width: #N(#PEEK(#PC)).
W $C4BF,$02 Graphics.
W $C4C1,$02 Offset from the character's position.
  $C4C3,$02 Unused.
N $C4C5 Facing left, mid-stride, carrying a bin.
  $C4C5,$01 Height: #N(#PEEK(#PC)).
  $C4C6,$01 Width: #N(#PEEK(#PC)).
W $C4C7,$02 Graphics.
W $C4C9,$02 Offset from the character's position.
  $C4CB,$02 Unused.
N $C4CD Facing up, mid-stride, carrying a bin.
  $C4CD,$01 Height: #N(#PEEK(#PC)).
  $C4CE,$01 Width: #N(#PEEK(#PC)).
W $C4CF,$02 Graphics.
W $C4D1,$02 Offset from the character's position.
  $C4D3,$02 Unused.
N $C4D5 Facing right.
  $C4D5,$01 Height: #N(#PEEK(#PC)).
  $C4D6,$01 Width: #N(#PEEK(#PC)).
W $C4D7,$02 Graphics.
W $C4D9,$02 Offset from the character's position.
  $C4DB,$02 Unused.
N $C4DD Facing down.
  $C4DD,$01 Height: #N(#PEEK(#PC)).
  $C4DE,$01 Width: #N(#PEEK(#PC)).
W $C4DF,$02 Graphics.
W $C4E1,$02 Offset from the character's position.
  $C4E3,$02 Unused.
N $C4E5 Facing left.
  $C4E5,$01 Height: #N(#PEEK(#PC)).
  $C4E6,$01 Width: #N(#PEEK(#PC)).
W $C4E7,$02 Graphics.
W $C4E9,$02 Offset from the character's position.
  $C4EB,$02 Unused.
N $C4ED Facing up.
  $C4ED,$01 Height: #N(#PEEK(#PC)).
  $C4EE,$01 Width: #N(#PEEK(#PC)).
W $C4EF,$02 Graphics.
W $C4F1,$02 Offset from the character's position.
  $C4F3,$02 Unused.
N $C4F5 Facing right, mid-stride.
  $C4F5,$01 Height: #N(#PEEK(#PC)).
  $C4F6,$01 Width: #N(#PEEK(#PC)).
W $C4F7,$02 Graphics.
W $C4F9,$02 Offset from the character's position.
  $C4FB,$02 Unused.
N $C4FD Facing down, mid-stride.
  $C4FD,$01 Height: #N(#PEEK(#PC)).
  $C4FE,$01 Width: #N(#PEEK(#PC)).
W $C4FF,$02 Graphics.
W $C501,$02 Offset from the character's position.
  $C503,$02 Unused.
N $C505 Facing left, mid-stride.
  $C505,$01 Height: #N(#PEEK(#PC)).
  $C506,$01 Width: #N(#PEEK(#PC)).
W $C507,$02 Graphics.
W $C509,$02 Offset from the character's position.
  $C50B,$02 Unused.
N $C50D Facing up, mid-stride.
  $C50D,$01 Height: #N(#PEEK(#PC)).
  $C50E,$01 Width: #N(#PEEK(#PC)).
W $C50F,$02 Graphics.
W $C511,$02 Offset from the character's position.
  $C513,$02 Unused.
N $C515 Unused.
  $C515,$08
N $C51D Unused.
  $C51D,$08
N $C525 Unused.
  $C525,$08
N $C52D Tipping a bin into the dustcart.
  $C52D,$01 Height: #N(#PEEK(#PC)).
  $C52E,$01 Width: #N(#PEEK(#PC)).
W $C52F,$02 Graphics.
W $C531,$02 Offset from the character's position.
  $C533,$02 Unused.
N $C535 Unused.
  $C535,$08
N $C53D Unused.
  $C53D,$08
N $C545 Unused.
  $C545,$08
N $C54D Tipping a bin into the dustcart, mid-stride.
  $C54D,$01 Height: #N(#PEEK(#PC)).
  $C54E,$01 Width: #N(#PEEK(#PC)).
W $C54F,$02 Graphics.
W $C551,$02 Offset from the character's position.
  $C553,$02 Unused.

b $C555 Table: Dog Animation
@ $C555 label=Dog_AnimationTable
D $C555 The sprites for each direction that the dog can face.
. #R$B8A6 uses the direction and flags to find the entry.
N $C555 Facing right.
  $C555,$01 Height: #N(#PEEK(#PC)).
  $C556,$01 Width: #N(#PEEK(#PC)).
W $C557,$02 Graphics.
W $C559,$02 Offset from the character's position.
  $C55B,$02 Unused.
N $C55D Facing down.
  $C55D,$01 Height: #N(#PEEK(#PC)).
  $C55E,$01 Width: #N(#PEEK(#PC)).
W $C55F,$02 Graphics.
W $C561,$02 Offset from the character's position.
  $C563,$02 Unused.
N $C565 Facing left.
  $C565,$01 Height: #N(#PEEK(#PC)).
  $C566,$01 Width: #N(#PEEK(#PC)).
W $C567,$02 Graphics.
W $C569,$02 Offset from the character's position.
  $C56B,$02 Unused.
N $C56D Facing up.
  $C56D,$01 Height: #N(#PEEK(#PC)).
  $C56E,$01 Width: #N(#PEEK(#PC)).
W $C56F,$02 Graphics.
W $C571,$02 Offset from the character's position.
  $C573,$02 Unused.
N $C575 Facing right, mid-stride.
  $C575,$01 Height: #N(#PEEK(#PC)).
  $C576,$01 Width: #N(#PEEK(#PC)).
W $C577,$02 Graphics.
W $C579,$02 Offset from the character's position.
  $C57B,$02 Unused.
N $C57D Facing down, mid-stride.
  $C57D,$01 Height: #N(#PEEK(#PC)).
  $C57E,$01 Width: #N(#PEEK(#PC)).
W $C57F,$02 Graphics.
W $C581,$02 Offset from the character's position.
  $C583,$02 Unused.
N $C585 Facing left, mid-stride.
  $C585,$01 Height: #N(#PEEK(#PC)).
  $C586,$01 Width: #N(#PEEK(#PC)).
W $C587,$02 Graphics.
W $C589,$02 Offset from the character's position.
  $C58B,$02 Unused.
N $C58D Facing up, mid-stride.
  $C58D,$01 Height: #N(#PEEK(#PC)).
  $C58E,$01 Width: #N(#PEEK(#PC)).
W $C58F,$02 Graphics.
W $C591,$02 Offset from the character's position.
  $C593,$02 Unused.

b $C595 Graphics: Trashman
@ $C595 label=Graphics_Trashman
D $C595 These are used by #R$C495. Each byte of the picture is stored as a mask
. followed by the graphic, and the columns are stored one after another.
  $C595,$20,$10 #SPRITE($C595,$01,$02)(trashman-right)
  $C5B5,$40,$10 #SPRITE($C5B5,$02,$02)(trashman-right-stride)
  $C5F5,$20,$10 #SPRITE($C5F5,$01,$02)(trashman-down)
  $C615,$30,$10 #SPRITE($C615,$01,$03)(trashman-down-stride)
  $C645,$20,$10 #SPRITE($C645,$01,$02)(trashman-left)
  $C665,$40,$10 #SPRITE($C665,$02,$02)(trashman-left-stride)
  $C6A5,$20,$10 #SPRITE($C6A5,$01,$02)(trashman-up)
  $C6C5,$30,$10 #SPRITE($C6C5,$01,$03)(trashman-up-stride)
  $C6F5,$30,$10 #SPRITE($C6F5,$01,$03)(trashman-right-bin)
  $C725,$60,$10 #SPRITE($C725,$02,$03)(trashman-right-bin-stride)
  $C785,$30,$10 #SPRITE($C785,$01,$03)(trashman-up-bin)
  $C7B5,$30,$10 #SPRITE($C7B5,$01,$03)(trashman-up-bin-stride)
  $C7E5,$30,$10 #SPRITE($C7E5,$01,$03)(trashman-left-bin)
  $C815,$60,$10 #SPRITE($C815,$02,$03)(trashman-left-bin-stride)
  $C875,$30,$10 #SPRITE($C875,$01,$03)(trashman-down-bin)
  $C8A5,$30,$10 #SPRITE($C8A5,$01,$03)(trashman-down-bin-stride)
  $C8D5,$30,$10 #SPRITE($C8D5,$01,$03)(trashman-tipping)
  $C905,$30,$10 #SPRITE($C905,$01,$03)(trashman-tipping-stride)

b $C935 Graphics: Dog
@ $C935 label=Graphics_Dog
D $C935 These are used by #R$C555, and are stored in the same way as
. #R$C595.
  $C935,$40,$10 #SPRITE($C935,$02,$02)(dog-right)
  $C975,$20,$10 #SPRITE($C975,$01,$02)(dog-down)
  $C995,$40,$10 #SPRITE($C995,$02,$02)(dog-left)
  $C9D5,$1E,$10 #SPRITE($C9D5,$01,$02)(dog-up)
N $C9F3 This frame starts two bytes before the end of the previous one.
  $C9F3,$40,$10 #SPRITE($C9F3,$02,$02)(dog-right-stride)
  $CA33,$20,$10 #SPRITE($CA33,$01,$02)(dog-down-stride)
  $CA53,$40,$10 #SPRITE($CA53,$02,$02)(dog-left-stride)
  $CA93,$20,$10 #SPRITE($CA93,$01,$02)(dog-up-stride)

c $CAB3 Print Number
@ $CAB3 label=Print_Number
D $CAB3 Prints a BCD number, using spaces instead of any zeros at the front. If
. the whole number is zero then only spaces are printed.
R $CAB3 B Number of bytes to print (each one holds two digits)
R $CAB3 DE Screen buffer address
R $CAB3 HL Pointer to the last byte of the number, which has the highest digits
  $CAB3,$04 Rotate the first digit of this byte into #REGa.
  $CAB7,$01 Stash the digit on the stack.
  $CAB8,$04 Jump to #R$CADA if this isn't zero.
  $CABC,$05 Call #R$CAEF to print a space (#N$20) instead of a zero.
N $CAC1 Rotating the byte again gives the second digit.
  $CAC1,$01 Restore the previous digit from the stack.
  $CAC2,$02 Rotate the second digit into #REGa.
  $CAC4,$01 Stash the digit on the stack.
  $CAC5,$04 Jump to #R$CAE3 if this isn't zero.
  $CAC9,$05 Call #R$CAEF to print a space (#N$20) instead of a zero.
  $CACE,$01 Restore the previous digit from the stack.
  $CACF,$02 Rotate the byte once more, to put it back to how it was.
  $CAD1,$01 Move to the next byte of the number.
  $CAD2,$02 Decrease the byte counter by one and loop back to #R$CAB3 until the
. whole number is done.
  $CAD4,$01 Return.
N $CAD5 The number has started, so from here on any zeros are printed too.
@ $CAD5 label=Print_Number_Loop
  $CAD5,$04 Rotate the first digit of this byte into #REGa.
  $CAD9,$01 Stash the digit on the stack.
@ $CADA label=Print_Number_FirstDigit
  $CADA,$05 Call #R$CAEF with the digit converted to ASCII (by adding #N$30).
  $CADF,$01 Restore the previous digit from the stack.
  $CAE0,$02 Rotate the second digit into #REGa.
  $CAE2,$01 Stash the digit on the stack.
@ $CAE3 label=Print_Number_SecondDigit
  $CAE3,$05 Call #R$CAEF with the digit converted to ASCII (by adding #N$30).
  $CAE8,$01 Restore the previous digit from the stack.
  $CAE9,$02 Rotate the byte once more, to put it back to how it was.
  $CAEB,$01 Move to the next byte of the number.
  $CAEC,$02 Decrease the byte counter by one and loop back to #R$CAD5 until the
. whole number is done.
  $CAEE,$01 Return.

c $CAEF Print Character
@ $CAEF label=Print_Character
D $CAEF Prints one character in the game's own font.
R $CAEF A ASCII code of the character
R $CAEF DE Screen buffer address
R $CAEF O:DE Screen buffer address of the next character
  $CAEF,$02 Stash the number pointer and the byte counter on the stack.
N $CAF1 As in #R$B081, the base address is #N$0100 bytes before #R$E417.
  $CAF1,$0B Point #REGhl at the font graphics for this character.
  $CAFC,$01 Stash the screen buffer address on the stack.
  $CAFD,$02 Set a counter for the #N$08 pixel lines in a character.
@ $CAFF label=Print_Character_Loop
  $CAFF,$02 Copy one pixel line of the character to the screen.
  $CB01,$01 Move on to the next pixel line of the character.
  $CB02,$01 Move down one pixel line on the screen.
  $CB03,$02 Decrease the line counter by one and loop back to #R$CAFF until the
. character is printed.
  $CB05,$01 Restore the screen buffer address from the stack.
  $CB06,$01 Move right one character.
  $CB07,$02 Restore the byte counter and the number pointer from the stack.
  $CB09,$01 Return.

c $CB0A Print Bonus And Score
@ $CB0A label=Print_Bonus
D $CB0A Prints the time left, which is also the bonus, and the active player's
. score.
N $CB0A Print the current "Bonus" value.
  $CB0A,$02 The bonus is #N$02 bytes long.
  $CB0C,$03 Set the print position to #N$403B (screen buffer).
  $CB0F,$04 Point #REGhl at the last byte of #R$C272, which has the highest
. digits.
  $CB13,$03 Call #R$CAB3.
N $CB16 Print the current score.
  $CB16,$03 Set the print position to #N$4020 (screen buffer).
N $CB19 #R$A8D4 calls this directly, to print the score in the news flash.
@ $CB19 label=Print_Score
  $CB19,$02 The score is #N$03 bytes long.
  $CB1B,$03 Point #REGhl at the last byte of #R$CB96.
  $CB1E,$03 Call #R$CAB3.
  $CB21,$01 Return.

c $CB22 Add Points To Score
@ $CB22 label=Add_PointsToScore
D $CB22 Adds points to the active player's score. Both are stored in BCD, with
. their lowest digits first.
R $CB22 HL Pointer to the points to add (two bytes)
  $CB22,$04 Point #REGix at #R$CB96.
  $CB26,$08 Add the lowest two digits.
  $CB2E,$01 Move to the next byte of the points.
  $CB2F,$08 Add the middle two digits, along with anything carried over.
N $CB37 #HTML(The points only have two bytes, so all that's left is the carry.
. There's no <code>DAA</code> after this one, so the highest digits aren't kept
. as BCD.)
  $CB37,$08 Add anything carried over to the highest two digits.
  $CB3F,$01 Return.

c $CB40 Decrease Time
@ $CB40 label=Decrease_Time
D $CB40 Takes one unit off the time left. The bonus flashes for the last hundred
. units, and the street ends when the time runs out.
  $CB40,$03 Point #REGhl at #R$C272.
N $CB43 See #POKE(infinite_time,Infinite Time).
  $CB43,$05 Take one off the lowest two digits.
  $CB48,$01 Return if nothing needs borrowing from the highest digits.
  $CB49,$06 Take one off the highest digits.
  $CB4F,$02 Jump to #R$CB5C if they aren't zero.
N $CB51 There are less than a hundred units left.
  $CB51,$03 Point at the first bonus digit, at #N$583B (attribute buffer).
  $CB54,$02 Set a counter for the #N$04 digits of the bonus.
@ $CB56 label=Decrease_Time_Flash_Loop
  $CB56,$02 Make this digit flash.
  $CB58,$01 Move right one character block.
  $CB59,$02 Decrease the digit counter by one and loop back to #R$CB56 until all
. of them are flashing.
  $CB5B,$01 Return.
N $CB5C The highest digits go below zero when the time has run out.
@ $CB5C label=Decrease_Time_TestTimeUp
  $CB5C,$01 Return if there's still some time left.
N $CB5D Removing two return addresses means that this returns from the game
. loop.
  $CB5D,$02 Discard two return addresses from the stack.
  $CB5F,$05 Set bit 2 of *#R$B008.
  $CB64,$01 Return.

c $CB65 Add To Bonus Counter
@ $CB65 label=Add_BonusCounter
D $CB65 Adds a householder's bonus to the time left.
R $CB65 HL Pointer to the bonus (two BCD bytes, lowest first)
R $CB65 O:HL Pointer to whatever follows the bonus
  $CB65,$02 Stash #REGix on the stack.
  $CB67,$04 Point #REGix at #R$C272.
  $CB6B,$08 Add the lowest two digits of the bonus.
  $CB73,$01 Move on to the next byte of the bonus.
  $CB74,$08 Add the highest digits of the bonus, along with any carry.
  $CB7C,$01 Move past the bonus.
  $CB7D,$02 Jump to #R$CB93 if there's still less than a hundred units
. left.
N $CB7F Time isn't short any more, so stop the counter from flashing.
  $CB7F,$04 Point at the first bonus digit, at #N$583B (attribute buffer).
  $CB83,$10 Turn FLASH off for all four digits.
@ $CB93 label=Add_BonusCounter_Return
  $CB93,$02 Restore #REGix from the stack.
  $CB95,$01 Return.

g $CB96 Active Player's Score
@ $CB96 label=ActivePlayer_Score
D $CB96 The active player's score, which is stored in BCD with the lowest digits
. first. For example, a score of "112233" is stored as:
. #TABLE(default,centre,centre)
. { =h Location | =h Value }
. { #R$CB96(#N$CB96) | #N$33 }
. { #R$CB97(#N$CB97) | #N$22 }
. { #R$CB98(#N$CB98) | #N$11 }
. TABLE#
  $CB96,$03,$01

u $CB99
B $CB99,$03,$01

c $CB9C Play Sound Effects
@ $CB9C label=Play_SoundEffects
D $CB9C Plays one of the sound effects requested in #R$CC3D until the next frame
. starts, or just waits for the next frame if there aren't any. This also sets
. the speed of the game.
  $CB9C,$03 Point #REGhl at #R$CC3D.
  $CB9F,$02 Clear the "new frame" flag.
  $CBA1,$01 Fetch the sound effect flags.
  $CBA2,$03 Jump to #R$CBD0 if a tone has been requested.
  $CBA5,$03 Jump to #R$CBFB if the dog is making a noise.
@ $CBA8 label=Play_SoundEffects_TestClatter
  $CBA8,$03 Jump to #R$CC0B if something is clattering.
  $CBAB,$03 Jump to #R$CBBC if the sound of an empty bin has been requested.
  $CBAE,$03 Jump to #R$CBC7 if the sound of a full bin has been requested.
  $CBB1,$03 Jump to #R$CBF2 if Trashman has been hurt.
N $CBB4 There's nothing to play.
  $CBB4,$04 Set the border colour to #INK$06.
  $CBB8,$01 Wait for the next frame.
  $CBB9,$02 Clear the "new frame" flag.
  $CBBB,$01 Return.
N $CBBC An empty bin makes a higher tone.
N $CBBC #HTML(#AUDIO0(empty-bin.wav)(#INCLUDE(EmptyBin)))
@ $CBBC label=Sound_EmptyBin
  $CBBC,$07 Write #N($0070,$04,$04) to *#R$CC3B.
  $CBC3,$02 Clear the request.
  $CBC5,$02 Jump to #R$CBD0.
N $CBC7 A full bin makes a lower tone.
N $CBC7 #HTML(#AUDIO0(full-bin.wav)(#INCLUDE(FullBin)))
@ $CBC7 label=Sound_FullBin
  $CBC7,$07 Write #N$0100 to *#R$CC3B.
  $CBCE,$02 Clear the request.
N $CBD0 Play a tone, using the pitch in #R$CC3B.
@ $CBD0 label=Play_Tone
  $CBD0,$02 Clear any request for a tone.
  $CBD2,$02 Set the border colour to #INK($06), with the speaker off.
  $CBD4,$03 Use #N($FFFF) as the step, to take one off the delay each time.
@ $CBD7 label=Play_Tone_Loop
  $CBD7,$04 Fetch the delay from *#R$CC3B.
@ $CBDB label=Play_Tone_Delay_Loop
  $CBDB,$02 Decrease the delay by one.
  $CBDD,$02 Jump to #R$CBE5 if the delay has finished.
  $CBDF,$04 Jump to #R$CBEF if the next frame has started.
  $CBE3,$02 Jump to #R$CBDB.
N $CBE5 The delay has finished, so it's time to move the speaker.
@ $CBE5 label=Play_Tone_Speaker
  $CBE5,$04 Jump to #R$CBEF if the next frame has started.
  $CBE9,$02,b$01 Flip bits 3-4 (the speaker).
  $CBEB,$02 Send this to the speaker and the border.
  $CBED,$02 Jump to #R$CBD7.
N $CBEF The next frame has started, so stop here.
@ $CBEF label=Play_Tone_Finish
  $CBEF,$02 Clear the "new frame" flag.
  $CBF1,$01 Return.
N $CBF2 Trashman has been hit by a bike.
N $CBF2 #HTML(#AUDIO0(hit-by-bike.wav)(#INCLUDE(HitByBike)))
@ $CBF2 label=Sound_Hurt
  $CBF2,$02 Clear the request.
  $CBF4,$02 Set the border colour to #INK$00.
  $CBF6,$03 Set the delay to #N($0040,$04,$04).
  $CBF9,$02 Jump to #R$CC12.
N $CBFB The dog only makes a noise about half of the time.
N $CBFB #HTML(#AUDIO0(dog.wav)(#INCLUDE(Dog)))
@ $CBFB label=Sound_Dog
  $CBFB,$02 Clear the request.
  $CBFD,$03 Call #R$C1CD.
  $CC00,$06 Jump back to #R$CBA8 if the random number is odd.
  $CC06,$03 Set the delay to #N($0020,$04,$04).
  $CC09,$02 Jump to #R$CC10.
N $CC0B Gates, front doors and full bins all clatter.
N $CC0B #HTML(#AUDIO0(clatter.wav)(#INCLUDE(Clatter)))
@ $CC0B label=Sound_Clatter
  $CC0B,$02 Clear the request.
  $CC0D,$03 Set the delay to #N($0060,$04,$04).
@ $CC10 label=Play_Noise_YellowBorder
  $CC10,$02 Set the border colour to #INK$06.
N $CC12 Play some random noise.
@ $CC12 label=Play_Noise
  $CC12,$04 Write the delay to *#R$CC3B.
  $CC16,$03 Use #N($FFFF) as the step, to take one off the delay each time.
@ $CC19 label=Play_Noise_Loop
  $CC19,$04 Fetch the delay from *#R$CC3B.
@ $CC1D label=Play_Noise_Delay_Loop
  $CC1D,$02 Decrease the delay by one.
  $CC1F,$02 Jump to #R$CC27 if the delay has finished.
  $CC21,$04 Jump to #R$CC38 if the next frame has started.
  $CC25,$02 Jump to #R$CC1D.
N $CC27 The delay has finished, so set the speaker at random.
@ $CC27 label=Play_Noise_Speaker
  $CC27,$04 Jump to #R$CC38 if the next frame has started.
  $CC2B,$03 Call #R$C1CD.
  $CC2E,$03 Fetch a random number from *#R$C1E5.
  $CC31,$02,b$01 Keep only bits 3-4 (the speaker).
  $CC33,$01 Merge in the border colour.
  $CC34,$02 Send this to the speaker and the border.
  $CC36,$02 Jump to #R$CC19.
N $CC38 The next frame has started, so stop here.
@ $CC38 label=Play_Noise_Finish
  $CC38,$02 Clear the "new frame" flag.
  $CC3A,$01 Return.

g $CC3B Sound Delay
@ $CC3B label=Sound_Delay
D $CC3B How long to wait between each movement of the speaker. Longer delays
. give a lower pitch.
W $CC3B,$02

g $CC3D Sound Effect
@ $CC3D label=Sound_Effect
D $CC3D #TABLE(default,centre,centre)
. { =h Bit | =h Meaning }
. { #N$00 | Tone, using the pitch in #R$CC3B }
. { #N$01 | Dog }
. { #N$02 | Clatter (gate, front door or full bin) }
. { #N$03 | Empty bin }
. { #N$04 | Picking up a full bin }
. { #N$05 | Trashman is hurt }
. { #N$06 | Unused }
. { #N$07 | A new frame has started (set by #R$9E9E) }
. TABLE#
  $CC3D,$01

b $CC3E Table: Householder Offers
@ $CC3E label=Table_HouseholderOffers
D $CC3E Each kind of house has four offers to pick from. After an offer has been
. taken, #R$BC66 adds the bonus to the time and prints the reply.
N $CC3E House #N($01+(#PC-$CC3E)/$20), offer #N($01+((#PC-$CC3E)%$20)/$08).
W $CC3E,$02 Offer: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$100).
  $CC40,$01 How long Trashman stays inside.
  $CC41,$02 Bonus.
W $CC43,$02 Reply: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$100).
  $CC45,$01 Unused.
L $CC3E,$08,$20

t $CD3E Messaging: One for the road?
@ $CD3E label=Messaging_OneForTheRoad
  $CD3E,$18,$17:$01 #FONT$E417,attr=$30,chars=$00(One for the road? (250))(one-for-the-road)

t $CD56 Messaging: You're supposed to empty the bin
@ $CD56 label=Messaging_SupposedToEmptyTheBin
  $CD56,$30,$20,$0F:$01 #TABLE(default,centre)
. { #FONT$E417,attr=$30,chars=$00(You're supposed to empty the bin)(empty-the-bin-1) }
. { #FONT$E417,attr=$30,chars=$00(not the barrel.)(empty-the-bin-2) }
. TABLE#

t $CD86 Messaging: Come in for a quick pint
@ $CD86 label=Messaging_QuickPint
  $CD86,$20,$1F:$01 #FONT$E417,attr=$30,chars=$00(Come in for a quick pint. (230))(quick-pint)

t $CDA6 Messaging: Well, milk's better for you
@ $CDA6 label=Messaging_BetterForYou
  $CDA6,$1D,$1C:$01 #FONT$E417,attr=$30,chars=$00(Well, milk's better for you.)(milk)

t $CDC3 Messaging: Fancy a swift 'arf?
@ $CDC3 label=Messaging_SwiftArf
  $CDC3,$1A,$19:$01 #FONT$E417,attr=$30,chars=$00(Fancy a swift 'arf? (270))(swift-arf)

t $CDDD Messaging: Last time I saw Trashman
@ $CDDD label=Messaging_LastTimeISawTrashman
  $CDDD,$3A,$20,$19:$01 #TABLE(default,centre)
. { #FONT$E417,attr=$30,chars=$00(Last time I saw Trashman 'e were)(saw-trashman-1) }
. { #FONT$E417,attr=$30,chars=$00(pi-eyed and wiv a sailor.)(saw-trashman-2) }
. TABLE#

t $CE17 Messaging: Hic! *%&#'@ Hic!
@ $CE17 label=Messaging_HicHic
  $CE17,$11,$10:$01 #FONT$E417,attr=$30,chars=$00(Hic! *%&#'@ Hic!)(hic)

t $CE28 Messaging: Would you like a Quick Byte?
@ $CE28 label=Messaging_QuickByte
  $CE28,$26,$20,$05:$01 #TABLE(default,centre)
. { #FONT$E417,attr=$30,chars=$00(Would you like a Quick Byte?    )(quick-byte-1) }
. { #FONT$E417,attr=$30,chars=$00((150))(quick-byte-2) }
. TABLE#

t $CE4E Messaging: Good grief!
@ $CE4E label=Messaging_GoodGrief
  $CE4E,$19,$18:$01 #FONT$E417,attr=$30,chars=$00(Good grief! He liked it.)(good-grief)

t $CE67 Messaging: Come here, I've got something for you
@ $CE67 label=Messaging_GotSomethingForYou
  $CE67,$2F,$20,$0E:$01 #TABLE(default,centre)
. { #FONT$E417,attr=$30,chars=$00(Come  here,  I've got  something)(got-something-1) }
. { #FONT$E417,attr=$30,chars=$00(for you. (130))(got-something-2) }
. TABLE#

t $CE96 Messaging: I didn't mean you to eat it
@ $CE96 label=Messaging_DidntMeanYouToEatIt
  $CE96,$1D,$1C:$01 #FONT$E417,attr=$30,chars=$00(I didn't mean you to eat it.)(eat-it)

t $CEB3 Messaging: Trashman. Try today's special
@ $CEB3 label=Messaging_TodaysSpecial
  $CEB3,$38,$20,$17:$01 #TABLE(default,centre)
. { #FONT$E417,attr=$30,chars=$00(Trashman.  Try today's  special,)(todays-special-1) }
. { #FONT$E417,attr=$30,chars=$00(" Paradise Isle " (170))(todays-special-2) }
. TABLE#

t $CEEB Messaging: But some like fried egg floating in a sea of grease
@ $CEEB label=Messaging_FriedEgg
  $CEEB,$34,$20,$13:$01 #TABLE(default,centre)
. { #FONT$E417,attr=$30,chars=$00(But some like fried egg floating)(fried-egg-1) }
. { #FONT$E417,attr=$30,chars=$00(in a sea of grease.)(fried-egg-2) }
. TABLE#

t $CF1F Messaging: Wolfing that lot down like that will slow you down
@ $CF1F label=Messaging_WolfingThatLotDown
  $CF1F,$3A,$20,$19:$01 #TABLE(default,centre)
. { #FONT$E417,attr=$30,chars=$00(Wolfing that lot  down like that)(wolfing-1) }
. { #FONT$E417,attr=$30,chars=$00(will slow you down, mate.)(wolfing-2) }
. TABLE#

t $CF59 Messaging: Help! My pet llama's running amok upstairs
@ $CF59 label=Messaging_LlamaRunningAmok
  $CF59,$34,$20,$13:$01 #TABLE(default,centre)
. { #FONT$E417,attr=$30,chars=$00(Help!   My pet  llama's  running)(llama-1) }
. { #FONT$E417,attr=$30,chars=$00(amok upstairs. (80))(llama-2) }
. TABLE#

t $CF8D Messaging: That was an awesome experience
@ $CF8D label=Messaging_AwesomeExperience
  $CF8D,$20,$1F:$01 #FONT$E417,attr=$30,chars=$00(That was an awesome experience.)(awesome-experience)

t $CFAD Messaging: Want a tip?
@ $CFAD label=Messaging_WantATip
  $CFAD,$11,$10:$01 #FONT$E417,attr=$30,chars=$00(Want a tip? (45))(tip)

t $CFBE Messaging: Keep off the grass
@ $CFBE label=Messaging_KeepOffTheGrass
  $CFBE,$3B,$20,$1A:$01 #TABLE(default,centre)
. { #FONT$E417,attr=$30,chars=$00(Keep off the  grass.  I've taken)(keep-off-the-grass-1) }
. { #FONT$E417,attr=$30,chars=$00(the bover to use my hover.)(keep-off-the-grass-2) }
. TABLE#

t $CFF9 Messaging: Want a quick game of Scrabble?
@ $CFF9 label=Messaging_GameOfScrabble
  $CFF9,$26,$20,$05:$01 #TABLE(default,centre)
. { #FONT$E417,attr=$30,chars=$00(Want a quick  game of  Scrabble?)(scrabble-1) }
. { #FONT$E417,attr=$30,chars=$00((100))(scrabble-2) }
. TABLE#

t $D01F Messaging: O.K. I give in. TRASHMAN is a proper name
@ $D01F label=Messaging_ProperName
  $D01F,$2D,$20,$0C:$01 #TABLE(default,centre)
. { #FONT$E417,attr=$30,chars=$00(O.K.   I give in.  TRASHMAN is a)(give-in-1) }
. { #FONT$E417,attr=$30,chars=$00(proper name.)(give-in-2) }
. TABLE#

t $D04C Messaging: Could you look at my T.V.?
@ $D04C label=Messaging_LookAtMyTV
  $D04C,$20,$1F:$01 #FONT$E417,attr=$30,chars=$00(Could you look at my T.V.? (50))(tv)

t $D06C Messaging: I meant mend it, not watch it
@ $D06C label=Messaging_MeantMendIt
  $D06C,$1F,$1E:$01 #FONT$E417,attr=$30,chars=$00(I meant mend it, not watch it.)(mend-it)

t $D08B Messaging: Take this thing away. My son is obsessed with it
@ $D08B label=Messaging_TakeThisThingAway
  $D08B,$37,$20,$16:$01 #TABLE(default,centre)
. { #FONT$E417,attr=$30,chars=$00(Take this thing away.  My son is)(take-away-1) }
. { #FONT$E417,attr=$30,chars=$00(obsessed with it. (50))(take-away-2) }
. TABLE#

t $D0C2 Messaging: No one will ever believe I've picked up a Spectrum
@ $D0C2 label=Messaging_PickedUpASpectrum
  $D0C2,$36,$20,$15:$01 #TABLE(default,centre)
. { #FONT$E417,attr=$30,chars=$00(No one  will ever  believe  I've)(believe-1) }
. { #FONT$E417,attr=$30,chars=$00(picked up a Spectrum.)(believe-2) }
. TABLE#

t $D0F8 Messaging: D'you want a quick game of Space Invaders?
@ $D0F8 label=Messaging_GameOfSpaceInvaders
  $D0F8,$2F,$20,$0E:$01 #TABLE(default,centre)
. { #FONT$E417,attr=$30,chars=$00(D'you want a quick game of Space)(quick-game-1) }
. { #FONT$E417,attr=$30,chars=$00(Invaders? (70))(quick-game-2) }
. TABLE#

t $D127 Messaging: Get out! Zapping the cat is not part of the game
@ $D127 label=Messaging_ZappingTheCat
  $D127,$32,$20,$11:$01 #TABLE(default,centre)
. { #FONT$E417,attr=$30,chars=$00(Get out!  Zapping the cat is not)(get-out-1) }
. { #FONT$E417,attr=$30,chars=$00(part of the game.)(get-out-2) }
. TABLE#

t $D159 Messaging: Can you help with an anagram? It's I, ENIGMA
@ $D159 label=Messaging_HelpWithAnAnagram
  $D159,$36,$20,$15:$01 #TABLE(default,centre)
. { #FONT$E417,attr=$30,chars=$00(Can you  help with  an  anagram?)(anagram-1) }
. { #FONT$E417,attr=$30,chars=$00(It's  I, ENIGMA. (55))(anagram-2) }
. TABLE#

t $D18F Messaging: I'm no good at anagrams. I can't even imagine the answer
@ $D18F label=Messaging_NoGoodAtAnagrams
  $D18F,$39,$20,$18:$01 #TABLE(default,centre)
. { #FONT$E417,attr=$30,chars=$00(I'm no good at anagrams. I can't)(no-good-anagrams-1) }
. { #FONT$E417,attr=$30,chars=$00(even imagine the answer.)(no-good-anagrams-2) }
. TABLE#

t $D1C8 Messaging: Could you have a look at my COMMODORE 64?
@ $D1C8 label=Messaging_LookAtMyCommodore64
  $D1C8,$33,$20,$12:$01 #TABLE(default,centre)
. { #FONT$E417,attr=$30,chars=$00(Could  you  have  a look  at  my)(look-at-my-1) }
. { #FONT$E417,attr=$30,chars=$00(COMMODORE 64? (95))(look-at-my-2) }
. TABLE#

t $D1FB Messaging: Sorry, but I think the elephant got there first
@ $D1FB label=Messaging_ElephantGotThereFirst
  $D1FB,$31,$20,$10:$01 #TABLE(default,centre)
. { #FONT$E417,attr=$30,chars=$00(Sorry, but I think the  elephant)(elephant-1) }
. { #FONT$E417,attr=$30,chars=$00(got there first.)(elephant-2) }
. TABLE#

t $D22C Messaging: Do you want a copy of 3D Monster Maze?
@ $D22C label=Messaging_CopyOf3DMonsterMaze
  $D22C,$2B,$20,$0A:$01 #TABLE(default,centre)
. { #FONT$E417,attr=$30,chars=$00(Do you want a copy of 3D Monster)(monster-1) }
. { #FONT$E417,attr=$30,chars=$00(Maze? (55))(monster-2) }
. TABLE#

t $D257 Messaging: What on earth did you expect? An original!
@ $D257 label=Messaging_ExpectAnOriginal
  $D257,$2D,$20,$0C:$01 #TABLE(default,centre)
. { #FONT$E417,attr=$30,chars=$00(What  on earth  did you  expect?)(earth-1) }
. { #FONT$E417,attr=$30,chars=$00(An original!)(earth-2) }
. TABLE#

t $D284 Messaging: Come and see our new puppy
@ $D284 label=Messaging_NewPuppy
  $D284,$25,$20,$04:$01 #TABLE(default,centre)
. { #FONT$E417,attr=$30,chars=$00(Come  and  see  our  new   puppy)(puppy-1) }
. { #FONT$E417,attr=$30,chars=$00((70))(puppy-2) }
. TABLE#

t $D2A9 Messaging: We had our old dog put down when the last Trashman bit him
@ $D2A9 label=Messaging_OldDogPutDown
  $D2A9,$3B,$20,$1A:$01 #TABLE(default,centre)
. { #FONT$E417,attr=$30,chars=$00(We had our old dog put down when)(put-down-1) }
. { #FONT$E417,attr=$30,chars=$00(the last Trashman bit him.)(put-down-2) }
. TABLE#

t $D2E4 Messaging: Do you think I'm a megalomaniac?
@ $D2E4 label=Messaging_Megalomaniac
  $D2E4,$25,$20,$04:$01 #TABLE(default,centre)
. { #FONT$E417,attr=$30,chars=$00(Do you think I'm a megalomaniac?)(megalomaniac-1) }
. { #FONT$E417,attr=$30,chars=$00((50))(megalomaniac-2) }
. TABLE#

t $D309 Messaging: Just give me a ZX81, and I'll control the world
@ $D309 label=Messaging_ControlTheWorld
  $D309,$33,$20,$12:$01 #TABLE(default,centre)
. { #FONT$E417,attr=$30,chars=$00(Just  give  me a  ZX81, and I'll)(zx81-1) }
. { #FONT$E417,attr=$30,chars=$00(control the world.)(zx81-2) }
. TABLE#

t $D33C Messaging: Do you want to play some games on my Spectrum?
@ $D33C label=Messaging_PlayGamesOnMySpectrum
  $D33C,$35,$20,$14:$01 #TABLE(default,centre)
. { #FONT$E417,attr=$30,chars=$00(Do you want to  play some  games)(play-games-1) }
. { #FONT$E417,attr=$30,chars=$00(on my Spectrum? (95))(play-games-2) }
. TABLE#

t $D371 Messaging: That game was Virgin on the impossible !!!!
@ $D371 label=Messaging_VirginOnTheImpossible
  $D371,$30,$20,$0F:$01 #TABLE(default,centre)
. { #FONT$E417,attr=$30,chars=$00(That  game  was  Virgin  on  the)(virgin-1) }
. { #FONT$E417,attr=$30,chars=$00(impossible !!!!)(virgin-2) }
. TABLE#

t $D3A1 Messaging: Have you seen that delinquent son of mine?
@ $D3A1 label=Messaging_DelinquentSon
  $D3A1,$32,$20,$11:$01 #TABLE(default,centre)
. { #FONT$E417,attr=$30,chars=$00(Have you  seen  that  delinquent)(delinquent-1) }
. { #FONT$E417,attr=$30,chars=$00(son of mine? (55))(delinquent-2) }
. TABLE#

t $D3D3 Messaging: Yes,you're right. You could call him a Maniac Minor
@ $D3D3 label=Messaging_ManiacMinor
  $D3D3,$34,$20,$13:$01 #TABLE(default,centre)
. { #FONT$E417,attr=$30,chars=$00(Yes,you're right. You could call)(right-1) }
. { #FONT$E417,attr=$30,chars=$00(him a Maniac Minor.)(right-2) }
. TABLE#

t $D407 Messaging: Come and look at my Spectrum with 4 megabyte memory
@ $D407 label=Messaging_FourMegabyteMemory
  $D407,$3D,$20,$1C:$01 #TABLE(default,centre)
. { #FONT$E417,attr=$30,chars=$00(Come  and look  at  my  Spectrum)(spectrum-1) }
. { #FONT$E417,attr=$30,chars=$00(with 4 megabyte memory. (60))(spectrum-2) }
. TABLE#

t $D444 Messaging: Only trouble is, I've forgotten what I wanted it for
@ $D444 label=Messaging_ForgottenWhatFor
  $D444,$36,$20,$15:$01 #TABLE(default,centre)
. { #FONT$E417,attr=$30,chars=$00(Only trouble is,  I've forgotten)(forgotten-1) }
. { #FONT$E417,attr=$30,chars=$00(what I wanted it for.)(forgotten-2) }
. TABLE#

t $D47A Messaging: Help!! The curtains are on fire!
@ $D47A label=Messaging_CurtainsOnFire
  $D47A,$25,$20,$04:$01 #TABLE(default,centre)
. { #FONT$E417,attr=$30,chars=$00(Help!! The curtains are on fire!)(curtains-1) }
. { #FONT$E417,attr=$30,chars=$00((75))(curtains-2) }
. TABLE#

t $D49F Messaging: A tongue of flame came out of my Dragon
@ $D49F label=Messaging_TongueOfFlame
  $D49F,$28,$20,$07:$01 #TABLE(default,centre)
. { #FONT$E417,attr=$30,chars=$00(A tongue of flame came out of my)(tongue-1) }
. { #FONT$E417,attr=$30,chars=$00(Dragon.)(tongue-2) }
. TABLE#

t $D4C7 Messaging: Oh dear, what shall I do? My husband's been taken away
@ $D4C7 label=Messaging_HusbandTakenAway
  $D4C7,$3F,$20,$1E:$01 #TABLE(default,centre)
. { #FONT$E417,attr=$30,chars=$00(Oh  dear,  what shall  I do?  My)(shall-i-do-1) }
. { #FONT$E417,attr=$30,chars=$00(husband's been taken away.(75))(shall-i-do-2) }
. TABLE#

t $D506 Messaging: He was a Schizoid
@ $D506 label=Messaging_Schizoid
  $D506,$13,$12:$01 #FONT$E417,attr=$30,chars=$00(He was a Schizoid.)(schizoid)

t $D519 Messaging: Do you want a tip?
@ $D519 label=Messaging_DoYouWantATip
  $D519,$18,$17:$01 #FONT$E417,attr=$30,chars=$00(Do you want a tip? (50))(want-tip)

t $D531 Messaging: That's got Trashman worried. I'm his tax inspector
@ $D531 label=Messaging_TaxInspector
  $D531,$33,$20,$12:$01 #TABLE(default,centre)
. { #FONT$E417,attr=$30,chars=$00(That's got Trashman worried. I'm)(worried-1) }
. { #FONT$E417,attr=$30,chars=$00(his tax inspector.)(worried-2) }
. TABLE#

t $D564 Messaging: Give us a hand mate
@ $D564 label=Messaging_GiveUsAHand
  $D564,$1A,$19:$01 #FONT$E417,attr=$30,chars=$00(Give us a hand mate. (60))(hand)

t $D57E Messaging: That was NOT funny. Applauding while everything collapsed
@ $D57E label=Messaging_NotFunny
  $D57E,$3C,$20,$1B:$01 #TABLE(default,centre)
. { #FONT$E417,attr=$30,chars=$00(That  was NOT funny.  Applauding)(not-funny-1) }
. { #FONT$E417,attr=$30,chars=$00(while everything collapsed.)(not-funny-2) }
. TABLE#

t $D5BA Messaging: Please help find my little doggy woggy
@ $D5BA label=Messaging_LittleDoggyWoggy
  $D5BA,$2C,$20,$0B:$01 #TABLE(default,centre)
. { #FONT$E417,attr=$30,chars=$00(Please help find my little doggy)(doggy-1) }
. { #FONT$E417,attr=$30,chars=$00(woggy. (65))(doggy-2) }
. TABLE#

t $D5E6 Messaging: You've been a great help. At least I know where he's been
@ $D5E6 label=Messaging_GreatHelp
  $D5E6,$3E,$20,$1D:$01 #TABLE(default,centre)
. { #FONT$E417,attr=$30,chars=$00(You've  been  a great  help.  At)(great-help-1) }
. { #FONT$E417,attr=$30,chars=$00(least I know where he's been.)(great-help-2) }
. TABLE#

t $D624 Messaging: Are you the chimney sweep?
@ $D624 label=Messaging_ChimneySweep
  $D624,$20,$1F:$01 #FONT$E417,attr=$30,chars=$00(Are you the chimney sweep? (80))(chimney-sweep)

t $D644 Messaging: Sorry, but you must admit you do have the same complexion
@ $D644 label=Messaging_SameComplexion
  $D644,$3A,$20,$19:$01 #TABLE(default,centre)
. { #FONT$E417,attr=$30,chars=$00(Sorry, but you must admit you do)(admit-1) }
. { #FONT$E417,attr=$30,chars=$00(have the same complexion.)(admit-2) }
. TABLE#

t $D67E Messaging: Hallo Trashman. Your move this week, I think?
@ $D67E label=Messaging_YourMoveThisWeek
  $D67E,$34,$20,$13:$01 #TABLE(default,centre)
. { #FONT$E417,attr=$30,chars=$00(Hallo Trashman.  Your move  this)(hallo-1) }
. { #FONT$E417,attr=$30,chars=$00(week, I think? (65))(hallo-2) }
. TABLE#

t $D6B2 Messaging: You know, it might be quicker playing chess with a computer
@ $D6B2 label=Messaging_ChessWithAComputer
  $D6B2,$3F,$20,$1E:$01 #TABLE(default,centre)
. { #FONT$E417,attr=$30,chars=$00(You know,  it  might be  quicker)(quicker-1) }
. { #FONT$E417,attr=$30,chars=$00(playing chess with a computer.)(quicker-2) }
. TABLE#

t $D6F1 Messaging: Come and see the computer my Auntie gave me
@ $D6F1 label=Messaging_ComputerFromAuntie
  $D6F1,$35,$20,$14:$01 #TABLE(default,centre)
. { #FONT$E417,attr=$30,chars=$00(Come  and  see the  computer  my)(computer-1) }
. { #FONT$E417,attr=$30,chars=$00(Auntie gave me. (45))(computer-2) }
. TABLE#

t $D726 Messaging: Oh good! I thought I might need a licence for it
@ $D726 label=Messaging_NeedALicence
  $D726,$32,$20,$11:$01 #TABLE(default,centre)
. { #FONT$E417,attr=$30,chars=$00(Oh good!  I thought I might need)(oh-good-1) }
. { #FONT$E417,attr=$30,chars=$00(a licence for it.)(oh-good-2) }
. TABLE#

t $D758 Messaging: Hey, Bilbo, help me solve this adventure
@ $D758 label=Messaging_SolveThisAdventure
  $D758,$31,$20,$10:$01 #TABLE(default,centre)
. { #FONT$E417,attr=$30,chars=$00(Hey, Bilbo,  help me  solve this)(bilbo-1) }
. { #FONT$E417,attr=$30,chars=$00(adventure. (100))(bilbo-2) }
. TABLE#

t $D789 Messaging: You're no help. HOPPIT!
@ $D789 label=Messaging_NoHelp
  $D789,$18,$17:$01 #FONT$E417,attr=$30,chars=$00(You're no help. HOPPIT!)(no-help)

t $D7A1 Messaging: Help me! Sophie's drowning. Can you revive her?
@ $D7A1 label=Messaging_SophiesDrowning
  $D7A1,$35,$20,$14:$01 #TABLE(default,centre)
. { #FONT$E417,attr=$30,chars=$00(Help  me! Sophie's drowning. Can)(drowning-1) }
. { #FONT$E417,attr=$30,chars=$00(you revive her? (85))(drowning-2) }
. TABLE#

t $D7D6 Messaging: If you hadn't laughed, the gold-fish might still be alive
@ $D7D6 label=Messaging_GoldFishStillAlive
  $D7D6,$3B,$20,$1A:$01 #TABLE(default,centre)
. { #FONT$E417,attr=$30,chars=$00(If you hadn't laughed, the gold-)(laughed-1) }
. { #FONT$E417,attr=$30,chars=$00(fish might still be alive.)(laughed-2) }
. TABLE#

t $D811 Messaging: Blank
@ $D811 label=Messaging_Blank
  $D811,$02,$01:$01

b $D813 Data: Level 1
@ $D813 label=Data_LevelOne
D $D813 "Montague Road". This is copied to #R$C270 when the street starts.
W $D813,$02 Number of bins: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$100).
  $D815,$02 Time available.
W $D817,$02 Points for each bin.
  $D819,$01 Street scroll position.
W $D81A,$02 Current street section.
  $D81C,$01 Street end.
  $D81D,$01 Number of houses.
W $D81E,$02 Dustcart waiting time.
W $D820,$02 Dustcart wait counter.
  $D822,$01 First stop for the dustcart.
T $D823,$0E,$0D:$01 Street name:
. #FONT$E417,attr=$30,chars=$00(Montague Road)(montague-road)
  $D831,$02,$01 Trashman's movement delay.
  $D833,$03,$01 Slowdown and drunk counters.
N $D836 #MAP((#PC-$D836)/$0D)(Car,$04:Dustcart,$05:Bike,$06:Bike) (see #R$C293).
  $D836,$01 Position: #ROW(#PC).
W $D837,$02 Screen buffer address (column #N(#PEEK(#PC)&$1F)).
  $D839,$01 Visible height: #N(#PEEK(#PC)).
  $D83A,$01 Width: #N(#PEEK(#PC)).
W $D83B,$02 Attribute buffer address (column #N(#PEEK(#PC)&$1F)).
  $D83D,$01 Moving #IF(#PEEK(#PC)&$80)(down,up), pixel offset
. #N(#PEEK(#PC)&$07).
  $D83E,$01 Speed: #N(#PEEK(#PC)).
W $D83F,$02 #R(#PEEK(#PC)+#PEEK(#PC+$01)*$100):
. #OBJECT(#PC)
  $D841,$01 Off the top of the screen from row #N(#PEEK(#PC)).
  $D842,$01 Full height: #N(#PEEK(#PC)).
L $D836,$0D,$07
N $D891 Parked car #N((#PC-$D891)/$0D+$01) (see #R$C2EE).
  $D891,$01 Position: #ROW(#PC).
W $D892,$02 Screen buffer address (column #N(#PEEK(#PC)&$1F)).
  $D894,$01 Visible height: #N(#PEEK(#PC)).
  $D895,$01 Width: #N(#PEEK(#PC)).
W $D896,$02 Attribute buffer address (column #N(#PEEK(#PC)&$1F)).
  $D898,$01 Direction and pixel offset (not used).
  $D899,$01 Speed (not used).
W $D89A,$02 #R(#PEEK(#PC)+#PEEK(#PC+$01)*$100):
. #OBJECT(#PC)
  $D89C,$01 Off the top of the screen from row #N(#PEEK(#PC)).
  $D89D,$01 Full height: #N(#PEEK(#PC)).
L $D891,$0D,$08
N $D8F9 The dog's previous drawing data (see #R$C356).
  $D8F9,$01 Row: #N(#PEEK(#PC)).
W $D8FA,$02 Screen buffer address.
  $D8FC,$01 Height of the sprite: #N(#PEEK(#PC)).
  $D8FD,$01 Width of the sprite: #N(#PEEK(#PC)).
W $D8FE,$02 Attribute buffer address.
N $D900 The dog's current data (see #R$C35D). #R$B677 replaces the row, the
. position and the flags when the street is first drawn.
  $D900,$01 Row: #N(#PEEK(#PC)).
W $D901,$02 Screen buffer address.
  $D903,$01 Height of the sprite: #N(#PEEK(#PC)).
  $D904,$01 Width of the sprite: #N(#PEEK(#PC)).
W $D905,$02 Attribute buffer address.
W $D907,$02 #R$C935: #SPRITE($C935,$02,$02)(dog-right)
W $D909,$02 Position: #POSITION(#PC).
  $D90B,$01 Colour: #INK(#PEEK(#PC)).
  $D90C,$01 Direction and flags: facing right.
W $D90D,$02 Animation table: #R$C555.
  $D90F,$01 Length of each column of the sprite: #N(#PEEK(#PC)) bytes.
  $D910,$01 Flags: none.
N $D911 Trashman's previous drawing data (see #R$C36E).
  $D911,$01 Row: #N(#PEEK(#PC)).
W $D912,$02 Screen buffer address.
  $D914,$01 Height of the sprite: #N(#PEEK(#PC)).
  $D915,$01 Width of the sprite: #N(#PEEK(#PC)).
W $D916,$02 Attribute buffer address.
N $D918 Trashman's current data (see #R$C375). #R$B8A6 works out the sprite and
. the two buffer addresses again before he's drawn.
  $D918,$01 Row: #N(#PEEK(#PC)).
W $D919,$02 Screen buffer address.
  $D91B,$01 Height of the sprite: #N(#PEEK(#PC)).
  $D91C,$01 Width of the sprite: #N(#PEEK(#PC)).
W $D91D,$02 Attribute buffer address.
W $D91F,$02 #R$C6A5: #SPRITE($C6A5,$01,$02)(trashman-up)
W $D921,$02 Position: #POSITION(#PC).
  $D923,$01 Colour: #INK(#PEEK(#PC)).
  $D924,$01 Direction and flags: facing up, not carrying a bin.
W $D925,$02 Animation table: #R$C495.
  $D927,$01 Length of each column of the sprite: #N(#PEEK(#PC)) bytes.
  $D928,$01 Flags: none.
  $D929,$01 More flags (see #R$C386): none.
N $D92A The rest of the counters and flags (see #R$C387 onwards).
  $D92A,$01 Dog movement delay.
  $D92B,$01 Message timer.
  $D92C,$01 Offer flags.
W $D92D,$02 Offer pointer.
  $D92F,$01 Traffic wrap position.
N $D930 The houses along the street (see #R$C38D).
W $D930,$02 Picture: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$100).
W $D932,$02 Bin: #POSITION(#PC).
W $D934,$02 Bin tile: #BIN(#PC)
W $D936,$02 Gate: #POSITION(#PC).
  $D938,$01 Row of the gap for the dog: #N(#PEEK(#PC)&$1F).
  $D939,$01 Flags:
. #MAP(#PEEK(#PC))(unknown,$00:none,$20:there's a dog,$C0:no bin to collect).
W $D93A,$02 Front door: #POSITION(#PC).
L $D930,$0C,$0A,$02

b $D9A8 Data: Level 2
@ $D9A8 label=Data_LevelTwo
D $D9A8 "Pulteney Road". This is copied to #R$C270 when the street starts.
W $D9A8,$02 Number of bins: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$100).
  $D9AA,$02 Time available.
W $D9AC,$02 Points for each bin.
  $D9AE,$01 Street scroll position.
W $D9AF,$02 Current street section.
  $D9B1,$01 Street end.
  $D9B2,$01 Number of houses.
W $D9B3,$02 Dustcart waiting time.
W $D9B5,$02 Dustcart wait counter.
  $D9B7,$01 First stop for the dustcart.
T $D9B8,$0E,$0D:$01 Street name:
. #FONT$E417,attr=$30,chars=$00(Pulteney Road)(pulteney-road)
  $D9C6,$02,$01 Trashman's movement delay.
  $D9C8,$03,$01 Slowdown and drunk counters.
N $D9CB #MAP((#PC-$D9CB)/$0D)(Car,$04:Dustcart,$05:Bike,$06:Bike) (see #R$C293).
  $D9CB,$01 Position: #ROW(#PC).
W $D9CC,$02 Screen buffer address (column #N(#PEEK(#PC)&$1F)).
  $D9CE,$01 Visible height: #N(#PEEK(#PC)).
  $D9CF,$01 Width: #N(#PEEK(#PC)).
W $D9D0,$02 Attribute buffer address (column #N(#PEEK(#PC)&$1F)).
  $D9D2,$01 Moving #IF(#PEEK(#PC)&$80)(down,up), pixel offset
. #N(#PEEK(#PC)&$07).
  $D9D3,$01 Speed: #N(#PEEK(#PC)).
W $D9D4,$02 #R(#PEEK(#PC)+#PEEK(#PC+$01)*$100):
. #OBJECT(#PC)
  $D9D6,$01 Off the top of the screen from row #N(#PEEK(#PC)).
  $D9D7,$01 Full height: #N(#PEEK(#PC)).
L $D9CB,$0D,$07
N $DA26 Parked car #N((#PC-$DA26)/$0D+$01) (see #R$C2EE).
  $DA26,$01 Position: #ROW(#PC).
W $DA27,$02 Screen buffer address (column #N(#PEEK(#PC)&$1F)).
  $DA29,$01 Visible height: #N(#PEEK(#PC)).
  $DA2A,$01 Width: #N(#PEEK(#PC)).
W $DA2B,$02 Attribute buffer address (column #N(#PEEK(#PC)&$1F)).
  $DA2D,$01 Direction and pixel offset (not used).
  $DA2E,$01 Speed (not used).
W $DA2F,$02 #R(#PEEK(#PC)+#PEEK(#PC+$01)*$100):
. #OBJECT(#PC)
  $DA31,$01 Off the top of the screen from row #N(#PEEK(#PC)).
  $DA32,$01 Full height: #N(#PEEK(#PC)).
L $DA26,$0D,$08
N $DA8E The dog's previous drawing data (see #R$C356).
  $DA8E,$01 Row: #N(#PEEK(#PC)).
W $DA8F,$02 Screen buffer address.
  $DA91,$01 Height of the sprite: #N(#PEEK(#PC)).
  $DA92,$01 Width of the sprite: #N(#PEEK(#PC)).
W $DA93,$02 Attribute buffer address.
N $DA95 The dog's current data (see #R$C35D). #R$B677 replaces the row, the
. position and the flags when the street is first drawn.
  $DA95,$01 Row: #N(#PEEK(#PC)).
W $DA96,$02 Screen buffer address.
  $DA98,$01 Height of the sprite: #N(#PEEK(#PC)).
  $DA99,$01 Width of the sprite: #N(#PEEK(#PC)).
W $DA9A,$02 Attribute buffer address.
W $DA9C,$02 #R$C935: #SPRITE($C935,$02,$02)(dog-right)
W $DA9E,$02 Position: #POSITION(#PC).
  $DAA0,$01 Colour: #INK(#PEEK(#PC)).
  $DAA1,$01 Direction and flags: facing right.
W $DAA2,$02 Animation table: #R$C555.
  $DAA4,$01 Length of each column of the sprite: #N(#PEEK(#PC)) bytes.
  $DAA5,$01 Flags: none.
N $DAA6 Trashman's previous drawing data (see #R$C36E).
  $DAA6,$01 Row: #N(#PEEK(#PC)).
W $DAA7,$02 Screen buffer address.
  $DAA9,$01 Height of the sprite: #N(#PEEK(#PC)).
  $DAAA,$01 Width of the sprite: #N(#PEEK(#PC)).
W $DAAB,$02 Attribute buffer address.
N $DAAD Trashman's current data (see #R$C375). #R$B8A6 works out the sprite and
. the two buffer addresses again before he's drawn, so the mistake doesn't
. matter.
  $DAAD,$01 Row: #N(#PEEK(#PC)).
W $DAAE,$02 Screen buffer address.
  $DAB0,$01 Height of the sprite: #N(#PEEK(#PC)).
  $DAB1,$01 Width of the sprite: #N(#PEEK(#PC)).
W $DAB2,$02 Attribute buffer address.
. #N$502B (screen buffer) is a mistake, and should be
. #N$5A2B (attribute buffer).
W $DAB4,$02 #R$C6A5: #SPRITE($C6A5,$01,$02)(trashman-up)
W $DAB6,$02 Position: #POSITION(#PC).
  $DAB8,$01 Colour: #INK(#PEEK(#PC)).
  $DAB9,$01 Direction and flags: facing up, not carrying a bin.
W $DABA,$02 Animation table: #R$C495.
  $DABC,$01 Length of each column of the sprite: #N(#PEEK(#PC)) bytes.
  $DABD,$01 Flags: none.
  $DABE,$01 More flags (see #R$C386): none.
N $DABF The rest of the counters and flags (see #R$C387 onwards).
  $DABF,$01 Dog movement delay.
  $DAC0,$01 Message timer.
  $DAC1,$01 Offer flags.
W $DAC2,$02 Offer pointer.
  $DAC4,$01 Traffic wrap position.
N $DAC5 The houses along the street (see #R$C38D).
W $DAC5,$02 Picture: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$100).
W $DAC7,$02 Bin: #POSITION(#PC).
W $DAC9,$02 Bin tile: #BIN(#PC)
W $DACB,$02 Gate: #POSITION(#PC).
  $DACD,$01 Row of the gap for the dog: #N(#PEEK(#PC)&$1F).
  $DACE,$01 Flags:
. #MAP(#PEEK(#PC))(unknown,$00:none,$20:there's a dog,$C0:no bin to collect).
W $DACF,$02 Front door: #POSITION(#PC).
L $DAC5,$0C,$0C,$02

b $DB55 Data: Level 3
@ $DB55 label=Data_LevelThree
D $DB55 "Grove Street". This is copied to #R$C270 when the street starts.
W $DB55,$02 Number of bins: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$100).
  $DB57,$02 Time available.
W $DB59,$02 Points for each bin.
  $DB5B,$01 Street scroll position.
W $DB5C,$02 Current street section.
  $DB5E,$01 Street end.
  $DB5F,$01 Number of houses.
W $DB60,$02 Dustcart waiting time.
W $DB62,$02 Dustcart wait counter.
  $DB64,$01 First stop for the dustcart.
T $DB65,$0E,$0D:$01 Street name:
. #FONT$E417,attr=$30,chars=$00( Grove Street)(grove-street)
  $DB73,$02,$01 Trashman's movement delay.
  $DB75,$03,$01 Slowdown and drunk counters.
N $DB78 #MAP((#PC-$DB78)/$0D)(Car,$04:Dustcart,$05:Bike,$06:Bike) (see #R$C293).
  $DB78,$01 Position: #ROW(#PC).
W $DB79,$02 Screen buffer address (column #N(#PEEK(#PC)&$1F)).
  $DB7B,$01 Visible height: #N(#PEEK(#PC)).
  $DB7C,$01 Width: #N(#PEEK(#PC)).
W $DB7D,$02 Attribute buffer address (column #N(#PEEK(#PC)&$1F)).
  $DB7F,$01 Moving #IF(#PEEK(#PC)&$80)(down,up), pixel offset
. #N(#PEEK(#PC)&$07).
  $DB80,$01 Speed: #N(#PEEK(#PC)).
W $DB81,$02 #R(#PEEK(#PC)+#PEEK(#PC+$01)*$100):
. #OBJECT(#PC)
  $DB83,$01 Off the top of the screen from row #N(#PEEK(#PC)).
  $DB84,$01 Full height: #N(#PEEK(#PC)).
L $DB78,$0D,$07
N $DBD3 Parked car #N((#PC-$DBD3)/$0D+$01) (see #R$C2EE).
  $DBD3,$01 Position: #ROW(#PC).
W $DBD4,$02 Screen buffer address (column #N(#PEEK(#PC)&$1F)).
  $DBD6,$01 Visible height: #N(#PEEK(#PC)).
  $DBD7,$01 Width: #N(#PEEK(#PC)).
W $DBD8,$02 Attribute buffer address (column #N(#PEEK(#PC)&$1F)).
  $DBDA,$01 Direction and pixel offset (not used).
  $DBDB,$01 Speed (not used).
W $DBDC,$02 #R(#PEEK(#PC)+#PEEK(#PC+$01)*$100):
. #OBJECT(#PC)
  $DBDE,$01 Off the top of the screen from row #N(#PEEK(#PC)).
  $DBDF,$01 Full height: #N(#PEEK(#PC)).
L $DBD3,$0D,$08
N $DC3B The dog's previous drawing data (see #R$C356).
  $DC3B,$01 Row: #N(#PEEK(#PC)).
W $DC3C,$02 Screen buffer address.
  $DC3E,$01 Height of the sprite: #N(#PEEK(#PC)).
  $DC3F,$01 Width of the sprite: #N(#PEEK(#PC)).
W $DC40,$02 Attribute buffer address.
N $DC42 The dog's current data (see #R$C35D). #R$B677 replaces the row, the
. position and the flags when the street is first drawn.
  $DC42,$01 Row: #N(#PEEK(#PC)).
W $DC43,$02 Screen buffer address.
  $DC45,$01 Height of the sprite: #N(#PEEK(#PC)).
  $DC46,$01 Width of the sprite: #N(#PEEK(#PC)).
W $DC47,$02 Attribute buffer address.
W $DC49,$02 #R$C935: #SPRITE($C935,$02,$02)(dog-right)
W $DC4B,$02 Position: #POSITION(#PC).
  $DC4D,$01 Colour: #INK(#PEEK(#PC)).
  $DC4E,$01 Direction and flags: facing right.
W $DC4F,$02 Animation table: #R$C555.
  $DC51,$01 Length of each column of the sprite: #N(#PEEK(#PC)) bytes.
  $DC52,$01 Flags: none.
N $DC53 Trashman's previous drawing data (see #R$C36E).
  $DC53,$01 Row: #N(#PEEK(#PC)).
W $DC54,$02 Screen buffer address.
  $DC56,$01 Height of the sprite: #N(#PEEK(#PC)).
  $DC57,$01 Width of the sprite: #N(#PEEK(#PC)).
W $DC58,$02 Attribute buffer address.
N $DC5A Trashman's current data (see #R$C375). #R$B8A6 works out the sprite and
. the two buffer addresses again before he's drawn.
  $DC5A,$01 Row: #N(#PEEK(#PC)).
W $DC5B,$02 Screen buffer address.
  $DC5D,$01 Height of the sprite: #N(#PEEK(#PC)).
  $DC5E,$01 Width of the sprite: #N(#PEEK(#PC)).
W $DC5F,$02 Attribute buffer address.
W $DC61,$02 #R$C6A5: #SPRITE($C6A5,$01,$02)(trashman-up)
W $DC63,$02 Position: #POSITION(#PC).
  $DC65,$01 Colour: #INK(#PEEK(#PC)).
  $DC66,$01 Direction and flags: facing up, not carrying a bin.
W $DC67,$02 Animation table: #R$C495.
  $DC69,$01 Length of each column of the sprite: #N(#PEEK(#PC)) bytes.
  $DC6A,$01 Flags: none.
  $DC6B,$01 More flags (see #R$C386): none.
N $DC6C The rest of the counters and flags (see #R$C387 onwards).
  $DC6C,$01 Dog movement delay.
  $DC6D,$01 Message timer.
  $DC6E,$01 Offer flags.
W $DC6F,$02 Offer pointer.
  $DC71,$01 Traffic wrap position.
N $DC72 The houses along the street (see #R$C38D).
W $DC72,$02 Picture: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$100).
W $DC74,$02 Bin: #POSITION(#PC).
W $DC76,$02 Bin tile: #BIN(#PC)
W $DC78,$02 Gate: #POSITION(#PC).
  $DC7A,$01 Row of the gap for the dog: #N(#PEEK(#PC)&$1F).
  $DC7B,$01 Flags:
. #MAP(#PEEK(#PC))(unknown,$00:none,$20:there's a dog,$C0:no bin to collect).
W $DC7C,$02 Front door: #POSITION(#PC).
L $DC72,$0C,$0C,$02

b $DD02 Data: Level 4
@ $DD02 label=Data_LevelFour
D $DD02 "Lyncombe Vale". This is copied to #R$C270 when the street starts.
W $DD02,$02 Number of bins: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$100).
  $DD04,$02 Time available.
W $DD06,$02 Points for each bin.
  $DD08,$01 Street scroll position.
W $DD09,$02 Current street section.
  $DD0B,$01 Street end.
  $DD0C,$01 Number of houses.
W $DD0D,$02 Dustcart waiting time.
W $DD0F,$02 Dustcart wait counter.
  $DD11,$01 First stop for the dustcart.
T $DD12,$0E,$0D:$01 Street name:
. #FONT$E417,attr=$30,chars=$00(Lyncombe Vale)(lyncombe-vale)
  $DD20,$02,$01 Trashman's movement delay.
  $DD22,$03,$01 Slowdown and drunk counters.
N $DD25 #MAP((#PC-$DD25)/$0D)(Car,$04:Dustcart,$05:Bike,$06:Bike) (see #R$C293).
  $DD25,$01 Position: #ROW(#PC).
W $DD26,$02 Screen buffer address (column #N(#PEEK(#PC)&$1F)).
  $DD28,$01 Visible height: #N(#PEEK(#PC)).
  $DD29,$01 Width: #N(#PEEK(#PC)).
W $DD2A,$02 Attribute buffer address (column #N(#PEEK(#PC)&$1F)).
  $DD2C,$01 Moving #IF(#PEEK(#PC)&$80)(down,up), pixel offset
. #N(#PEEK(#PC)&$07).
  $DD2D,$01 Speed: #N(#PEEK(#PC)).
W $DD2E,$02 #R(#PEEK(#PC)+#PEEK(#PC+$01)*$100):
. #OBJECT(#PC)
  $DD30,$01 Off the top of the screen from row #N(#PEEK(#PC)).
  $DD31,$01 Full height: #N(#PEEK(#PC)).
L $DD25,$0D,$07
N $DD80 Parked car #N((#PC-$DD80)/$0D+$01) (see #R$C2EE).
  $DD80,$01 Position: #ROW(#PC).
W $DD81,$02 Screen buffer address (column #N(#PEEK(#PC)&$1F)).
  $DD83,$01 Visible height: #N(#PEEK(#PC)).
  $DD84,$01 Width: #N(#PEEK(#PC)).
W $DD85,$02 Attribute buffer address (column #N(#PEEK(#PC)&$1F)).
  $DD87,$01 Direction and pixel offset (not used).
  $DD88,$01 Speed (not used).
W $DD89,$02 #R(#PEEK(#PC)+#PEEK(#PC+$01)*$100):
. #OBJECT(#PC)
  $DD8B,$01 Off the top of the screen from row #N(#PEEK(#PC)).
  $DD8C,$01 Full height: #N(#PEEK(#PC)).
L $DD80,$0D,$08
N $DDE8 The dog's previous drawing data (see #R$C356).
  $DDE8,$01 Row: #N(#PEEK(#PC)).
W $DDE9,$02 Screen buffer address.
  $DDEB,$01 Height of the sprite: #N(#PEEK(#PC)).
  $DDEC,$01 Width of the sprite: #N(#PEEK(#PC)).
W $DDED,$02 Attribute buffer address.
N $DDEF The dog's current data (see #R$C35D). #R$B677 replaces the row, the
. position and the flags when the street is first drawn.
  $DDEF,$01 Row: #N(#PEEK(#PC)).
W $DDF0,$02 Screen buffer address.
  $DDF2,$01 Height of the sprite: #N(#PEEK(#PC)).
  $DDF3,$01 Width of the sprite: #N(#PEEK(#PC)).
W $DDF4,$02 Attribute buffer address.
W $DDF6,$02 #R$C935: #SPRITE($C935,$02,$02)(dog-right)
W $DDF8,$02 Position: #POSITION(#PC).
  $DDFA,$01 Colour: #INK(#PEEK(#PC)).
  $DDFB,$01 Direction and flags: facing right.
W $DDFC,$02 Animation table: #R$C555.
  $DDFE,$01 Length of each column of the sprite: #N(#PEEK(#PC)) bytes.
  $DDFF,$01 Flags: none.
N $DE00 Trashman's previous drawing data (see #R$C36E).
  $DE00,$01 Row: #N(#PEEK(#PC)).
W $DE01,$02 Screen buffer address.
  $DE03,$01 Height of the sprite: #N(#PEEK(#PC)).
  $DE04,$01 Width of the sprite: #N(#PEEK(#PC)).
W $DE05,$02 Attribute buffer address.
N $DE07 Trashman's current data (see #R$C375). #R$B8A6 works out the sprite and
. the two buffer addresses again before he's drawn, so the mistake doesn't
. matter.
  $DE07,$01 Row: #N(#PEEK(#PC)).
W $DE08,$02 Screen buffer address.
  $DE0A,$01 Height of the sprite: #N(#PEEK(#PC)).
  $DE0B,$01 Width of the sprite: #N(#PEEK(#PC)).
W $DE0C,$02 Attribute buffer address.
. #N$502A (screen buffer) is a mistake, and should be
. #N$5A2A (attribute buffer).
W $DE0E,$02 #R$C6A5: #SPRITE($C6A5,$01,$02)(trashman-up)
W $DE10,$02 Position: #POSITION(#PC).
  $DE12,$01 Colour: #INK(#PEEK(#PC)).
  $DE13,$01 Direction and flags: facing up, not carrying a bin.
W $DE14,$02 Animation table: #R$C495.
  $DE16,$01 Length of each column of the sprite: #N(#PEEK(#PC)) bytes.
  $DE17,$01 Flags: none.
  $DE18,$01 More flags (see #R$C386): none.
N $DE19 The rest of the counters and flags (see #R$C387 onwards).
  $DE19,$01 Dog movement delay.
  $DE1A,$01 Message timer.
  $DE1B,$01 Offer flags.
W $DE1C,$02 Offer pointer.
  $DE1E,$01 Traffic wrap position.
N $DE1F The houses along the street (see #R$C38D).
W $DE1F,$02 Picture: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$100).
W $DE21,$02 Bin: #POSITION(#PC).
W $DE23,$02 Bin tile: #BIN(#PC)
W $DE25,$02 Gate: #POSITION(#PC).
  $DE27,$01 Row of the gap for the dog: #N(#PEEK(#PC)&$1F).
  $DE28,$01 Flags:
. #MAP(#PEEK(#PC))(unknown,$00:none,$20:there's a dog,$C0:no bin to collect).
W $DE29,$02 Front door: #POSITION(#PC).
L $DE1F,$0C,$0C,$02

b $DEAF Data: Level 5
@ $DEAF label=Data_LevelFive
D $DEAF "Widcombe Hill". This is copied to #R$C270 when the street starts.
W $DEAF,$02 Number of bins: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$100).
  $DEB1,$02 Time available.
W $DEB3,$02 Points for each bin.
  $DEB5,$01 Street scroll position.
W $DEB6,$02 Current street section.
  $DEB8,$01 Street end.
  $DEB9,$01 Number of houses.
W $DEBA,$02 Dustcart waiting time.
W $DEBC,$02 Dustcart wait counter.
  $DEBE,$01 First stop for the dustcart.
T $DEBF,$0E,$0D:$01 Street name:
. #FONT$E417,attr=$30,chars=$00(Widcombe Hill)(widcombe-hill)
  $DECD,$02,$01 Trashman's movement delay.
  $DECF,$03,$01 Slowdown and drunk counters.
N $DED2 #MAP((#PC-$DED2)/$0D)(Car,$04:Dustcart,$05:Bike,$06:Bike) (see #R$C293).
  $DED2,$01 Position: #ROW(#PC).
W $DED3,$02 Screen buffer address (column #N(#PEEK(#PC)&$1F)).
  $DED5,$01 Visible height: #N(#PEEK(#PC)).
  $DED6,$01 Width: #N(#PEEK(#PC)).
W $DED7,$02 Attribute buffer address (column #N(#PEEK(#PC)&$1F)).
  $DED9,$01 Moving #IF(#PEEK(#PC)&$80)(down,up), pixel offset
. #N(#PEEK(#PC)&$07).
  $DEDA,$01 Speed: #N(#PEEK(#PC)).
W $DEDB,$02 #R(#PEEK(#PC)+#PEEK(#PC+$01)*$100):
. #OBJECT(#PC)
  $DEDD,$01 Off the top of the screen from row #N(#PEEK(#PC)).
  $DEDE,$01 Full height: #N(#PEEK(#PC)).
L $DED2,$0D,$07
N $DF2D Parked car #N((#PC-$DF2D)/$0D+$01) (see #R$C2EE).
  $DF2D,$01 Position: #ROW(#PC).
W $DF2E,$02 Screen buffer address (column #N(#PEEK(#PC)&$1F)).
  $DF30,$01 Visible height: #N(#PEEK(#PC)).
  $DF31,$01 Width: #N(#PEEK(#PC)).
W $DF32,$02 Attribute buffer address (column #N(#PEEK(#PC)&$1F)).
  $DF34,$01 Direction and pixel offset (not used).
  $DF35,$01 Speed (not used).
W $DF36,$02 #R(#PEEK(#PC)+#PEEK(#PC+$01)*$100):
. #OBJECT(#PC)
  $DF38,$01 Off the top of the screen from row #N(#PEEK(#PC)).
  $DF39,$01 Full height: #N(#PEEK(#PC)).
L $DF2D,$0D,$08
N $DF95 The dog's previous drawing data (see #R$C356).
  $DF95,$01 Row: #N(#PEEK(#PC)).
W $DF96,$02 Screen buffer address.
  $DF98,$01 Height of the sprite: #N(#PEEK(#PC)).
  $DF99,$01 Width of the sprite: #N(#PEEK(#PC)).
W $DF9A,$02 Attribute buffer address.
N $DF9C The dog's current data (see #R$C35D). #R$B677 replaces the row, the
. position and the flags when the street is first drawn.
  $DF9C,$01 Row: #N(#PEEK(#PC)).
W $DF9D,$02 Screen buffer address.
  $DF9F,$01 Height of the sprite: #N(#PEEK(#PC)).
  $DFA0,$01 Width of the sprite: #N(#PEEK(#PC)).
W $DFA1,$02 Attribute buffer address.
W $DFA3,$02 #R$C935: #SPRITE($C935,$02,$02)(dog-right)
W $DFA5,$02 Position: #POSITION(#PC).
  $DFA7,$01 Colour: #INK(#PEEK(#PC)).
  $DFA8,$01 Direction and flags: facing right.
W $DFA9,$02 Animation table: #R$C555.
  $DFAB,$01 Length of each column of the sprite: #N(#PEEK(#PC)) bytes.
  $DFAC,$01 Flags: none.
N $DFAD Trashman's previous drawing data (see #R$C36E).
  $DFAD,$01 Row: #N(#PEEK(#PC)).
W $DFAE,$02 Screen buffer address.
  $DFB0,$01 Height of the sprite: #N(#PEEK(#PC)).
  $DFB1,$01 Width of the sprite: #N(#PEEK(#PC)).
W $DFB2,$02 Attribute buffer address.
N $DFB4 Trashman's current data (see #R$C375). #R$B8A6 works out the sprite and
. the two buffer addresses again before he's drawn.
  $DFB4,$01 Row: #N(#PEEK(#PC)).
W $DFB5,$02 Screen buffer address.
  $DFB7,$01 Height of the sprite: #N(#PEEK(#PC)).
  $DFB8,$01 Width of the sprite: #N(#PEEK(#PC)).
W $DFB9,$02 Attribute buffer address.
W $DFBB,$02 #R$C6A5: #SPRITE($C6A5,$01,$02)(trashman-up)
W $DFBD,$02 Position: #POSITION(#PC).
  $DFBF,$01 Colour: #INK(#PEEK(#PC)).
  $DFC0,$01 Direction and flags: facing up, not carrying a bin.
W $DFC1,$02 Animation table: #R$C495.
  $DFC3,$01 Length of each column of the sprite: #N(#PEEK(#PC)) bytes.
  $DFC4,$01 Flags: none.
  $DFC5,$01 More flags (see #R$C386): none.
N $DFC6 The rest of the counters and flags (see #R$C387 onwards).
  $DFC6,$01 Dog movement delay.
  $DFC7,$01 Message timer.
  $DFC8,$01 Offer flags.
W $DFC9,$02 Offer pointer.
  $DFCB,$01 Traffic wrap position.
N $DFCC The houses along the street (see #R$C38D). The front door of the last
. one isn't a real position, but only the bottom of this house is ever on the
. screen.
W $DFCC,$02 Picture: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$100).
W $DFCE,$02 Bin: #POSITION(#PC).
W $DFD0,$02 Bin tile: #BIN(#PC)
W $DFD2,$02 Gate: #POSITION(#PC).
  $DFD4,$01 Row of the gap for the dog: #N(#PEEK(#PC)&$1F).
  $DFD5,$01 Flags:
. #MAP(#PEEK(#PC))(unknown,$00:none,$20:there's a dog,$C0:no bin to collect).
W $DFD6,$02 Front door: #POSITION(#PC).
L $DFCC,$0C,$0E,$02
  $E074,$01 Unused.

b $E075 Data: Level 6
@ $E075 label=Data_LevelSix
D $E075 "Lansdown Road". This is copied to #R$C270 when the street starts.
W $E075,$02 Number of bins: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$100).
  $E077,$02 Time available.
W $E079,$02 Points for each bin.
  $E07B,$01 Street scroll position.
W $E07C,$02 Current street section.
  $E07E,$01 Street end.
  $E07F,$01 Number of houses.
W $E080,$02 Dustcart waiting time.
W $E082,$02 Dustcart wait counter.
  $E084,$01 First stop for the dustcart.
T $E085,$0E,$0D:$01 Street name:
. #FONT$E417,attr=$30,chars=$00(Lansdown Road)(lansdown-road)
  $E093,$02,$01 Trashman's movement delay.
  $E095,$03,$01 Slowdown and drunk counters.
N $E098 #MAP((#PC-$E098)/$0D)(Car,$04:Dustcart,$05:Bike,$06:Bike) (see #R$C293).
  $E098,$01 Position: #ROW(#PC).
W $E099,$02 Screen buffer address (column #N(#PEEK(#PC)&$1F)).
  $E09B,$01 Visible height: #N(#PEEK(#PC)).
  $E09C,$01 Width: #N(#PEEK(#PC)).
W $E09D,$02 Attribute buffer address (column #N(#PEEK(#PC)&$1F)).
  $E09F,$01 Moving #IF(#PEEK(#PC)&$80)(down,up), pixel offset
. #N(#PEEK(#PC)&$07).
  $E0A0,$01 Speed: #N(#PEEK(#PC)).
W $E0A1,$02 #R(#PEEK(#PC)+#PEEK(#PC+$01)*$100):
. #OBJECT(#PC)
  $E0A3,$01 Off the top of the screen from row #N(#PEEK(#PC)).
  $E0A4,$01 Full height: #N(#PEEK(#PC)).
L $E098,$0D,$07
N $E0F3 Parked car #N((#PC-$E0F3)/$0D+$01) (see #R$C2EE).
  $E0F3,$01 Position: #ROW(#PC).
W $E0F4,$02 Screen buffer address (column #N(#PEEK(#PC)&$1F)).
  $E0F6,$01 Visible height: #N(#PEEK(#PC)).
  $E0F7,$01 Width: #N(#PEEK(#PC)).
W $E0F8,$02 Attribute buffer address (column #N(#PEEK(#PC)&$1F)).
  $E0FA,$01 Direction and pixel offset (not used).
  $E0FB,$01 Speed (not used).
W $E0FC,$02 #R(#PEEK(#PC)+#PEEK(#PC+$01)*$100):
. #OBJECT(#PC)
  $E0FE,$01 Off the top of the screen from row #N(#PEEK(#PC)).
  $E0FF,$01 Full height: #N(#PEEK(#PC)).
L $E0F3,$0D,$08
N $E15B The dog's previous drawing data (see #R$C356).
  $E15B,$01 Row: #N(#PEEK(#PC)).
W $E15C,$02 Screen buffer address.
  $E15E,$01 Height of the sprite: #N(#PEEK(#PC)).
  $E15F,$01 Width of the sprite: #N(#PEEK(#PC)).
W $E160,$02 Attribute buffer address.
N $E162 The dog's current data (see #R$C35D). #R$B677 replaces the row, the
. position and the flags when the street is first drawn.
  $E162,$01 Row: #N(#PEEK(#PC)).
W $E163,$02 Screen buffer address.
  $E165,$01 Height of the sprite: #N(#PEEK(#PC)).
  $E166,$01 Width of the sprite: #N(#PEEK(#PC)).
W $E167,$02 Attribute buffer address.
W $E169,$02 #R$C935: #SPRITE($C935,$02,$02)(dog-right)
W $E16B,$02 Position: #POSITION(#PC).
  $E16D,$01 Colour: #INK(#PEEK(#PC)).
  $E16E,$01 Direction and flags: facing right.
W $E16F,$02 Animation table: #R$C555.
  $E171,$01 Length of each column of the sprite: #N(#PEEK(#PC)) bytes.
  $E172,$01 Flags: none.
N $E173 Trashman's previous drawing data (see #R$C36E).
  $E173,$01 Row: #N(#PEEK(#PC)).
W $E174,$02 Screen buffer address.
  $E176,$01 Height of the sprite: #N(#PEEK(#PC)).
  $E177,$01 Width of the sprite: #N(#PEEK(#PC)).
W $E178,$02 Attribute buffer address.
N $E17A Trashman's current data (see #R$C375). #R$B8A6 works out the sprite and
. the two buffer addresses again before he's drawn.
  $E17A,$01 Row: #N(#PEEK(#PC)).
W $E17B,$02 Screen buffer address.
  $E17D,$01 Height of the sprite: #N(#PEEK(#PC)).
  $E17E,$01 Width of the sprite: #N(#PEEK(#PC)).
W $E17F,$02 Attribute buffer address.
W $E181,$02 #R$C6A5: #SPRITE($C6A5,$01,$02)(trashman-up)
W $E183,$02 Position: #POSITION(#PC).
  $E185,$01 Colour: #INK(#PEEK(#PC)).
  $E186,$01 Direction and flags: facing up, not carrying a bin.
W $E187,$02 Animation table: #R$C495.
  $E189,$01 Length of each column of the sprite: #N(#PEEK(#PC)) bytes.
  $E18A,$01 Flags: none.
  $E18B,$01 More flags (see #R$C386): none.
N $E18C The rest of the counters and flags (see #R$C387 onwards).
  $E18C,$01 Dog movement delay.
  $E18D,$01 Message timer.
  $E18E,$01 Offer flags.
W $E18F,$02 Offer pointer.
  $E191,$01 Traffic wrap position.
N $E192 The houses along the street (see #R$C38D).
W $E192,$02 Picture: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$100).
W $E194,$02 Bin: #POSITION(#PC).
W $E196,$02 Bin tile: #BIN(#PC)
W $E198,$02 Gate: #POSITION(#PC).
  $E19A,$01 Row of the gap for the dog: #N(#PEEK(#PC)&$1F).
  $E19B,$01 Flags:
. #MAP(#PEEK(#PC))(unknown,$00:none,$20:there's a dog,$C0:no bin to collect).
W $E19C,$02 Front door: #POSITION(#PC).
L $E192,$0C,$0E,$02

b $E23A Data: Level 7
@ $E23A label=Data_LevelSeven
D $E23A "Milsom Street". This is copied to #R$C270 when the street starts.
W $E23A,$02 Number of bins: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$100).
  $E23C,$02 Time available.
W $E23E,$02 Points for each bin.
  $E240,$01 Street scroll position.
W $E241,$02 Current street section.
  $E243,$01 Street end.
  $E244,$01 Number of houses.
W $E245,$02 Dustcart waiting time.
W $E247,$02 Dustcart wait counter.
  $E249,$01 First stop for the dustcart.
T $E24A,$0E,$0D:$01 Street name:
. #FONT$E417,attr=$30,chars=$00(Milsom Street)(milsom-street)
  $E258,$02,$01 Trashman's movement delay.
  $E25A,$03,$01 Slowdown and drunk counters.
N $E25D #MAP((#PC-$E25D)/$0D)(Car,$04:Dustcart,$05:Bike,$06:Bike) (see #R$C293).
  $E25D,$01 Position: #ROW(#PC).
W $E25E,$02 Screen buffer address (column #N(#PEEK(#PC)&$1F)).
  $E260,$01 Visible height: #N(#PEEK(#PC)).
  $E261,$01 Width: #N(#PEEK(#PC)).
W $E262,$02 Attribute buffer address (column #N(#PEEK(#PC)&$1F)).
  $E264,$01 Moving #IF(#PEEK(#PC)&$80)(down,up), pixel offset
. #N(#PEEK(#PC)&$07).
  $E265,$01 Speed: #N(#PEEK(#PC)).
W $E266,$02 #R(#PEEK(#PC)+#PEEK(#PC+$01)*$100):
. #OBJECT(#PC)
  $E268,$01 Off the top of the screen from row #N(#PEEK(#PC)).
  $E269,$01 Full height: #N(#PEEK(#PC)).
L $E25D,$0D,$07
N $E2B8 Parked car #N((#PC-$E2B8)/$0D+$01) (see #R$C2EE).
  $E2B8,$01 Position: #ROW(#PC).
W $E2B9,$02 Screen buffer address (column #N(#PEEK(#PC)&$1F)).
  $E2BB,$01 Visible height: #N(#PEEK(#PC)).
  $E2BC,$01 Width: #N(#PEEK(#PC)).
W $E2BD,$02 Attribute buffer address (column #N(#PEEK(#PC)&$1F)).
  $E2BF,$01 Direction and pixel offset (not used).
  $E2C0,$01 Speed (not used).
W $E2C1,$02 #R(#PEEK(#PC)+#PEEK(#PC+$01)*$100):
. #OBJECT(#PC)
  $E2C3,$01 Off the top of the screen from row #N(#PEEK(#PC)).
  $E2C4,$01 Full height: #N(#PEEK(#PC)).
L $E2B8,$0D,$08
N $E320 The dog's previous drawing data (see #R$C356).
  $E320,$01 Row: #N(#PEEK(#PC)).
W $E321,$02 Screen buffer address.
  $E323,$01 Height of the sprite: #N(#PEEK(#PC)).
  $E324,$01 Width of the sprite: #N(#PEEK(#PC)).
W $E325,$02 Attribute buffer address.
N $E327 The dog's current data (see #R$C35D). #R$B677 replaces the row, the
. position and the flags when the street is first drawn.
  $E327,$01 Row: #N(#PEEK(#PC)).
W $E328,$02 Screen buffer address.
  $E32A,$01 Height of the sprite: #N(#PEEK(#PC)).
  $E32B,$01 Width of the sprite: #N(#PEEK(#PC)).
W $E32C,$02 Attribute buffer address.
W $E32E,$02 #R$C935: #SPRITE($C935,$02,$02)(dog-right)
W $E330,$02 Position: #POSITION(#PC).
  $E332,$01 Colour: #INK(#PEEK(#PC)).
  $E333,$01 Direction and flags: facing right.
W $E334,$02 Animation table: #R$C555.
  $E336,$01 Length of each column of the sprite: #N(#PEEK(#PC)) bytes.
  $E337,$01 Flags: none.
N $E338 Trashman's previous drawing data (see #R$C36E).
  $E338,$01 Row: #N(#PEEK(#PC)).
W $E339,$02 Screen buffer address.
  $E33B,$01 Height of the sprite: #N(#PEEK(#PC)).
  $E33C,$01 Width of the sprite: #N(#PEEK(#PC)).
W $E33D,$02 Attribute buffer address.
N $E33F Trashman's current data (see #R$C375). #R$B8A6 works out the sprite and
. the two buffer addresses again before he's drawn.
  $E33F,$01 Row: #N(#PEEK(#PC)).
W $E340,$02 Screen buffer address.
  $E342,$01 Height of the sprite: #N(#PEEK(#PC)).
  $E343,$01 Width of the sprite: #N(#PEEK(#PC)).
W $E344,$02 Attribute buffer address.
W $E346,$02 #R$C6A5: #SPRITE($C6A5,$01,$02)(trashman-up)
W $E348,$02 Position: #POSITION(#PC).
  $E34A,$01 Colour: #INK(#PEEK(#PC)).
  $E34B,$01 Direction and flags: facing up, not carrying a bin.
W $E34C,$02 Animation table: #R$C495.
  $E34E,$01 Length of each column of the sprite: #N(#PEEK(#PC)) bytes.
  $E34F,$01 Flags: none.
  $E350,$01 More flags (see #R$C386): none.
N $E351 The rest of the counters and flags (see #R$C387 onwards).
  $E351,$01 Dog movement delay.
  $E352,$01 Message timer.
  $E353,$01 Offer flags.
W $E354,$02 Offer pointer.
  $E356,$01 Traffic wrap position.
N $E357 The houses along the street (see #R$C38D). The second one has a mistake
. in the original game: the address of its bin tile is #R$C595(#N$C848)
. when it should be #R$8C48, so this points into the middle of the sprites. It
. never shows, as only the top of this house can be seen at the start of the
. street.
W $E357,$02 Picture: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$100).
W $E359,$02 Bin: #POSITION(#PC).
W $E35B,$02 Bin tile: #BIN(#PC)
W $E35D,$02 Gate: #POSITION(#PC).
  $E35F,$01 Row of the gap for the dog: #N(#PEEK(#PC)&$1F).
  $E360,$01 Flags:
. #MAP(#PEEK(#PC))(unknown,$00:none,$20:there's a dog,$C0:no bin to collect).
W $E361,$02 Front door: #POSITION(#PC).
L $E357,$0C,$10,$02

b $E417 Font
@ $E417 label=Font
D $E417 The characters from #N$20 (ASCII "space") onwards.
  $E417,$08 #UDG(#PC,attr=$38)
L $E417,$08,$5D
  $E6FF,$01 Unused.

u $E700
D $E700 This is the first byte from the tape, which says what kind of block it
. is (#N$FF). It's been stored along with the game's data by #R$E840, which
. flips bit 7 of everything.
B $E700,$01
S $E701,$013F

c $E840 Load Game
@ $E840 label=Load_Game
D $E840 Loads the game from tape. It's an altered copy of the ROM's
. #SKOOLKID$0556(LD-BYTES) routine, which has some simple protection added:
. every byte has bit 7 flipped, and is stored by pushing it onto the stack. This
. means that the game loads backwards, from #R$E700 down to #R$7FF1.
R $E840 O:F The carry flag is set if the game loaded properly
N $E840 These are the usual inputs for the ROM routine. The address in #REGix
. isn't used, as the data goes onto the stack instead.
  $E840,$02 Set the flag byte to #N$FF (a data block).
  $E842,$03 Set the length to #N$6710 bytes.
  $E845,$04 Point #REGix at #R$8000.
  $E849,$01 Set the carry flag, to load rather than verify.
  $E84A,$0C No operation.
  $E856,$03 Reset the zero flag without changing #REGd, and keep the flags in
. the shadow register.
  $E859,$01 Disable interrupts.
  $E85A,$04 Set the border colour to #INK$07.
N $E85E The ROM routine stacks an address here, to return through its code which
. handles the BREAK key.
  $E85E,$04 No operation.
  $E862,$03 Read the tape signal.
  $E865,$02,b$01 Keep only bit 5.
  $E867,$02,b$01 Set bit 1 to make the border #INK$02.
  $E869,$01 Keep the signal and the border colour in #REGc.
  $E86A,$01 Set the zero flag.
N $E86B Find the start of the pilot tone.
@ $E86B label=Load_Game_Break
  $E86B,$01 Return if BREAK was pressed.
@ $E86C label=Load_Game_Start
  $E86C,$05 Call #R$E8E7 and jump back to #R$E86B if there's no signal.
  $E871,$03 Set a counter for a pause of about a second.
@ $E874 label=Load_Game_Pause
  $E874,$02 Decrease #REGb by one and loop back to #R$E874 until it's zero.
  $E876,$05 Decrease the pause counter by one and loop back to #R$E874 until the
. pause is over.
  $E87B,$05 Call #R$E8E3 and jump back to #R$E86B if the signal has gone.
N $E880 Check that this is a steady pilot tone, by finding #N($0100,$04,$04)
. pairs of edges.
@ $E880 label=Load_Game_Leader
  $E880,$02 Set the starting value for the timer.
  $E882,$05 Call #R$E8E3 and jump back to #R$E86B if there's no signal.
  $E887,$05 Jump back to #R$E86C if the edges were too close together.
  $E88C,$03 Count this pair and loop back to #R$E880 until all of them have been
. found.
N $E88F Wait for the sync pulse, which is much shorter.
@ $E88F label=Load_Game_Sync
  $E88F,$02 Set the starting value for the timer.
  $E891,$05 Call #R$E8E7 and jump back to #R$E86B if there's no signal.
  $E896,$05 Jump back to #R$E88F if this is still the pilot tone.
  $E89B,$04 Call #R$E8E7 and return if there's no second edge.
M $E89F,$04 Change the border colours to #INK$01 and #INK$06 for the data.
  $E89F,$01 Fetch the border colour.
  $E8A0,$02,b$01 Flip bits 0-1.
  $E8A2,$01 Store the border colour.
  $E8A3,$02 Start with a checksum of #N$00.
  $E8A5,$02 Set the starting value for the timer.
  $E8A7,$02 Jump to #R$E8C8.
N $E8A9 A whole byte has been loaded, so store it. Pushing it with the flags
. uses two bytes of the stack, so one of them is given back.
@ $E8A9 label=Load_Game_StoreByte
  $E8A9,$01 Switch to the shadow #REGaf register.
  $E8AA,$01 Fetch the byte.
  $E8AB,$02,b$01 Flip bit 7.
  $E8AD,$02 Store the byte on the stack.
  $E8AF,$02 Jump to #R$E8C4.
N $E8B1 Nothing reaches this. It's left from the ROM routine, where it checks
. the flag byte and handles verifying.
  $E8B1,$02 Jump to #R$E8C2.
N $E8B3 Compare the byte with the flag byte.
  $E8B3,$04 Return if the byte doesn't match.
  $E8B7,$03 Alter the flag in #REGc.
  $E8BA,$01 Don't count this byte.
  $E8BB,$02 Jump to #R$E8C4.
N $E8BD Compare the byte with the one in memory.
  $E8BD,$05 Return if the byte doesn't match.
@ $E8C2 label=Load_Game_NextAddress
  $E8C2,$02 Move to the next address.
N $E8C4 Load the next byte, one bit at a time.
@ $E8C4 label=Load_Game_NextByte
  $E8C4,$01 Decrease the number of bytes left by one.
  $E8C5,$01 Switch back from the shadow #REGaf register.
  $E8C6,$02 Set the starting value for the timer.
@ $E8C8 label=Load_Game_Marker
  $E8C8,$02 Set a marker bit, which is carried out once #N$08 bits have been
. loaded.
@ $E8CA label=Load_Game_Bit_Loop
  $E8CA,$04 Call #R$E8E3 and return if there's no signal.
  $E8CE,$03 Compare the time with #N$CB. A longer time means that the bit is
. set.
  $E8D1,$02 Rotate the bit into #REGl.
  $E8D3,$02 Set the starting value for the timer.
  $E8D5,$03 Jump back to #R$E8CA until the marker bit is carried out.
  $E8D8,$03 Merge the byte into the checksum.
  $E8DB,$04 Jump back to #R$E8A9 until every byte has been loaded.
N $E8DF The last byte makes the checksum come to zero if there weren't any
. errors.
  $E8DF,$03 Set the carry flag if the checksum is zero.
  $E8E2,$01 Return. The game's last two bytes to load are now at the top of the
. stack, so this goes to #R$A590.

c $E8E3 Find Tape Edges
@ $E8E3 label=Find_TapeEdges
D $E8E3 Waits for the tape signal to change, and flips the border colour when it
. does. This is the same as the ROM's #SKOOLKID$05E3(LD-EDGE-2) routine.
R $E8E3 B Starting value for the timer
R $E8E3 C Previous signal (bit 5) and the border colour (bits 0-2)
R $E8E3 O:B Timer value when the edge was found
R $E8E3 O:F The carry flag is set if an edge was found
N $E8E3 Starting from here finds two edges.
  $E8E3,$04 Call #R$E8E7 and return if there wasn't an edge.
N $E8E7 Starting from here finds one edge.
@ $E8E7 label=Find_TapeEdge
  $E8E7,$02 Set a counter for a short pause.
@ $E8E9 label=Find_TapeEdge_Pause
  $E8E9,$03 Decrease the pause counter by one and loop back to #R$E8E9 until the
. pause is over.
  $E8EC,$01 Clear the carry flag.
@ $E8ED label=Find_TapeEdge_Loop
  $E8ED,$02 Increment the timer by one and return if it has run out.
  $E8EF,$04 Read the tape signal, along with the BREAK key.
  $E8F3,$02 Return if BREAK is being pressed.
  $E8F5,$01 Compare the signal with the previous one.
  $E8F6,$02,b$01 Keep only bit 5.
  $E8F8,$02 Jump back to #R$E8ED if the signal hasn't changed.
N $E8FA An edge has been found.
  $E8FA,$03 Flip the signal and the border colour.
  $E8FD,$02,b$01 Keep only bits 0-2 (the border colour).
  $E8FF,$02,b$01 Set bit 3 to keep the microphone off.
  $E901,$02 Set the border colour.
  $E903,$01 Set the carry flag to show that an edge was found.
  $E904,$01 Return.

u $E905
S $E905,$1613

u $FF18
D $FF18 What's left of the stack from before the game was loaded.
B $FF18,$40,$08

u $FF58
D $FF58 The letters "A" to "U", which the ROM copies here when the computer
. starts. The game doesn't use them.
B $FF58,$08 #UDG(#PC)
L $FF58,$08,$15
