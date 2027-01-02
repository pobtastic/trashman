; Copyright New Generation Software 1984, 2027 ArcadeGeek LTD.

> $9E76 ; Copyright New Generation Software 1984, 2027 ArcadeGeek LTD.
> $9E76
> $9E76 @remote=main:$9E9E
> $9E76 @remote=main:$9F00
> $9E76 @remote=main:$B724,$B944,$B963,$B96C,$B970,$B983,$B9A7,$B9AE,$B9C4,$B9D3,$B9E0,$B9F0,$B9F2,$B9F6,$B9FB,$BA04,$BA07,$BA15,$BA1D,$BA20

t $9E76 Hide Trashman At The Front Door Or In The Left Garden
@ $9E76 label=SourceCode_Hide_FrontDoor_LeftGarden
D $9E76 This matches the code from #R$B963@main. The label "BEH1" is
. #R$B96C@main. The last line carries on at #R$9EA9, but the interrupt routine
. (#R$9E9E@main) was placed over the #N$0B characters in between. From the
. finished game, these would have been "P (IX+32)", a newline and "J".
  $9E76,$08 "#STR(#PC,$04,$08)".
B $9E7E,$01 Newline.
  $9E7F,$0D "#STR(#PC,$04,$0D)".
B $9E8C,$01 Newline.
  $9E8D,$03 "#STR(#PC,$04,$03)".
B $9E90,$01 Newline.
  $9E91,$0B "#STR(#PC,$04,$0B)".
B $9E9C,$01 Newline.
  $9E9D,$01 "#STR(#PC,$04,$01)".

i $9E9E

t $9EA9 Hide Trashman In The Left Garden
@ $9EA9 label=SourceCode_Hide_LeftGarden
D $9EA9 This matches the code from #R$B970@main, and carries on from
. #R$9E76. The label "BEH3" is #R$B944@main, and "BEH4" is #R$B983@main. The
. rest was overwritten by the interrupt vectors (#R$9F00@main).
  $9EA9,$09 "#STR(#PC,$04,$09)".
B $9EB2,$01 Newline.
  $9EB3,$06 "#STR(#PC,$04,$06)".
B $9EB9,$01 Newline.
  $9EBA,$0D "#STR(#PC,$04,$0D)".
B $9EC7,$01 Newline.
  $9EC8,$06 "#STR(#PC,$04,$06)".
B $9ECE,$01 Newline.
  $9ECF,$06 "#STR(#PC,$04,$06)".
B $9ED5,$01 Newline.
  $9ED6,$04 "#STR(#PC,$04,$04)".
B $9EDA,$01 Newline.
  $9EDB,$0A "#STR(#PC,$04,$0A)".
B $9EE5,$01 Newline.
  $9EE6,$0D "#STR(#PC,$04,$0D)".
B $9EF3,$01 Newline.
  $9EF4,$03 "#STR(#PC,$04,$03)".
B $9EF7,$01 Newline.
  $9EF8,$08 "#STR(#PC,$04,$08)".

i $9F00

t $A002 Check Which Side Of The Street
@ $A002 label=SourceCode_Check_StreetSide
D $A002 This matches the end of the instruction at #R$B9A7@main. The label
. "CHB1" is #R$B9AE@main.
  $A002,$06 "#STR(#PC,$04,$06)".

i $A008

t $A03C Check For The Gate
@ $A03C label=SourceCode_Check_Gate
D $A03C This matches the code from #R$B9C4@main, which is used when Trashman is
. walking on the grass.
  $A03C,$05 "#STR(#PC,$04,$05)".
B $A041,$01 Newline.
  $A042,$06 "#STR(#PC,$04,$06)".

i $A048

t $A07C Trodden On The Grass
@ $A07C label=SourceCode_Trodden_Grass
D $A07C This matches the code from #R$B9D3@main, which makes the time run down
. faster.
  $A07C,$02 "#STR(#PC,$04,$02)".
B $A07E,$01 Newline.
  $A07F,$01 "#STR(#PC,$04,$01)".

i $A080

t $A0B4 Check For A Bonus
@ $A0B4 label=SourceCode_Check_Bonus
D $A0B4 This matches the code from #R$B9E0@main. The label "CHB2" is
. #R$B9F6@main.
  $A0B4,$06 "#STR(#PC,$04,$06)".
B $A0BA,$01 Newline.
  $A0BB,$05 "#STR(#PC,$04,$05)".

i $A0C0

t $A0F4 Open The Front Door
@ $A0F4 label=SourceCode_Open_FrontDoor
D $A0F4 This matches the code from #R$B9F0@main. The label "CHB3" is
. #R$B9F2@main.
  $A0F4,$07 "#STR(#PC,$04,$07)".
B $A0FB,$01 Newline.
  $A0FC,$04 "#STR(#PC,$04,$04)".

i $A100

t $A134 Check For The Bin
@ $A134 label=SourceCode_Check_Bin
D $A134 This matches the code from #R$B9FB@main. The start of the label is
. missing, but it's #R$BA04@main.
  $A134,$05 "#STR(#PC,$04,$05)".
B $A139,$01 Newline.
  $A13A,$06 "#STR(#PC,$04,$06)".

i $A140

t $A174 Check For The Gate Again
@ $A174 label=SourceCode_Check_Gate_Again
D $A174 This matches the code from #R$BA07@main. The label "CHG1" is
. #R$BA1D@main.
  $A174,$07 "#STR(#PC,$04,$07)".
B $A17B,$01 Newline.
  $A17C,$04 "#STR(#PC,$04,$04)".

i $A180

t $A1B4 Open The Gate
@ $A1B4 label=SourceCode_Open_Gate
D $A1B4 This matches the code from #R$BA15@main.
  $A1B4,$07 "#STR(#PC,$04,$07)".
B $A1BB,$01 Newline.
  $A1BC,$04 "#STR(#PC,$04,$04)".

i $A1C0

t $A1F4 Close The Gate
@ $A1F4 label=SourceCode_Close_Gate
D $A1F4 This matches the code from #R$BA20@main.
  $A1F4,$02 "#STR(#PC,$04,$02)".
B $A1F6,$01 Newline.
  $A1F7,$06 "#STR(#PC,$04,$06)".
B $A1FD,$01 Newline.
  $A1FE,$02 "#STR(#PC,$04,$02)".

i $A200
