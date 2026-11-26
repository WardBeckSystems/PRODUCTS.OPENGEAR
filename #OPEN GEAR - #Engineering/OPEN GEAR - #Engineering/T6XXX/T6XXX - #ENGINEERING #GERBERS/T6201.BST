G04*
G04  File:            T6201.BST, Mon Aug 14 08:29:30 2006*
G04  Source:          P-CAD 2002 PCB, Version 17.00.50, (H:\OPEN GEAR\T62XX\T6201\T6201.pcb)*
G04  Format:          Gerber Format (RS-274-D), ASCII*
G04*
G04  Format Options:  Absolute Positioning*
G04                   Leading-Zero Suppression*
G04                   Scale Factor 1:1*
G04                   NO Circular Interpolation*
G04                   Inch Units*
G04                   Numeric Format: 4.4 (XXXX.XXXX)*
G04                   G54 NOT Used for Aperture Change*
G04                   Apertures Embedded*
G04*
G04  File Options:    Offset = (0.0mil,0.0mil)*
G04                   Drill Symbol Size = 80.0mil*
G04                   No Pad/Via Holes*
G04*
G04  File Contents:   Pads*
G04                   No Vias*
G04                   No Designators*
G04                   No Types*
G04                   No Values*
G04                   No Drill Symbols*
G04                   Bot Paste*
G04*
%INT6201.BST*%
%ICAS*%
%MOIN*%
G04*
G04  Aperture MACROs for general use --- invoked via D-code assignment *
G04*
G04  General MACRO for flashed round with rotation and/or offset hole *
%AMROTOFFROUND*
1,1,$1,0.0000,0.0000*
1,0,$2,$3,$4*%
G04*
G04  General MACRO for flashed oval (obround) with rotation and/or offset hole *
%AMROTOFFOVAL*
21,1,$1,$2,0.0000,0.0000,$3*
1,1,$4,$5,$6*
1,1,$4,0-$5,0-$6*
1,0,$7,$8,$9*%
G04*
G04  General MACRO for flashed oval (obround) with rotation and no hole *
%AMROTOVALNOHOLE*
21,1,$1,$2,0.0000,0.0000,$3*
1,1,$4,$5,$6*
1,1,$4,0-$5,0-$6*%
G04*
G04  General MACRO for flashed rectangle with rotation and/or offset hole *
%AMROTOFFRECT*
21,1,$1,$2,0.0000,0.0000,$3*
1,0,$4,$5,$6*%
G04*
G04  General MACRO for flashed rectangle with rotation and no hole *
%AMROTRECTNOHOLE*
21,1,$1,$2,0.0000,0.0000,$3*%
G04*
G04  General MACRO for flashed rounded-rectangle *
%AMROUNDRECT*
21,1,$1,$2-$4,0.0000,0.0000,$3*
21,1,$1-$4,$2,0.0000,0.0000,$3*
1,1,$4,$5,$6*
1,1,$4,$7,$8*
1,1,$4,0-$5,0-$6*
1,1,$4,0-$7,0-$8*
1,0,$9,$10,$11*%
G04*
G04  General MACRO for flashed rounded-rectangle with rotation and no hole *
%AMROUNDRECTNOHOLE*
21,1,$1,$2-$4,0.0000,0.0000,$3*
21,1,$1-$4,$2,0.0000,0.0000,$3*
1,1,$4,$5,$6*
1,1,$4,$7,$8*
1,1,$4,0-$5,0-$6*
1,1,$4,0-$7,0-$8*%
G04*
G04  General MACRO for flashed regular polygon *
%AMREGPOLY*
5,1,$1,0.0000,0.0000,$2,$3+$4*
1,0,$5,$6,$7*%
G04*
G04  General MACRO for flashed regular polygon with no hole *
%AMREGPOLYNOHOLE*
5,1,$1,0.0000,0.0000,$2,$3+$4*%
G04*
G04  General MACRO for target *
%AMTARGET*
6,0,0,$1,$2,$3,4,$4,$5,$6*%
G04*
G04  General MACRO for mounting hole *
%AMMTHOLE*
1,1,$1,0,0*
1,0,$2,0,0*
$1=$1-$2*
$1=$1/2*
21,1,$2+$1,$3,0,0,$4*
21,1,$3,$2+$1,0,0,$4*%
G04*
G04*
G04  D10 : "Ellipse X10.0mil Y10.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0100*
%ADD10C, 0.0100*%
G04  D11 : "Ellipse X12.0mil Y12.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0120*
%ADD11C, 0.0120*%
G04  D12 : "Ellipse X14.0mil Y14.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0140*
%ADD12C, 0.0140*%
G04  D13 : "Ellipse X15.0mil Y15.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0150*
%ADD13C, 0.0150*%
G04  D14 : "Ellipse X2.0mil Y2.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0020*
%ADD14C, 0.0020*%
G04  D15 : "Ellipse X20.0mil Y20.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0200*
%ADD15C, 0.0200*%
G04  D16 : "Ellipse X24.0mil Y24.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0240*
%ADD16C, 0.0240*%
G04  D17 : "Ellipse X5.0mil Y5.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0050*
%ADD17C, 0.0050*%
G04  D18 : "Ellipse X6.0mil Y6.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0060*
%ADD18C, 0.0060*%
G04  D19 : "Ellipse X7.9mil Y7.9mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0079*
%ADD19C, 0.0079*%
G04  D20 : "Ellipse X8.0mil Y8.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0080*
%ADD20C, 0.0080*%
G04  D21 : "Ellipse X8.0mil Y8.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0080*
%ADD21C, 0.0080*%
G04  D22 : "Ellipse X184.0mil Y184.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.1840*
%ADD22C, 0.1840*%
G04  D23 : "Ellipse X41.3mil Y41.3mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0413*
%ADD23C, 0.0413*%
G04  D24 : "Ellipse X45.3mil Y45.3mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0453*
%ADD24C, 0.0453*%
G04  D25 : "Ellipse X89.0mil Y89.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0890*
%ADD25C, 0.0890*%
G04  D26 : "Ellipse X93.0mil Y93.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0930*
%ADD26C, 0.0930*%
G04  D27 : "Ellipse X95.0mil Y95.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0950*
%ADD27C, 0.0950*%
G04  D28 : "Ellipse X99.0mil Y99.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0990*
%ADD28C, 0.0990*%
G04  D29 : "Mounting Hole X180.0mil Y180.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Mounting Hole: Diameter=0.1800, Rotation=0.0, LineWidth=0.0050 *
%ADD29MTHOLE, 0.1800 X0.1600 X0.0050 X0.0*%
G04  D30 : "Rectangle X3.9mil Y3.9mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Square: Side=0.0039, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000*
%ADD30R, 0.0039 X0.0039*%
G04  D31 : "Rectangle X40.0mil Y35.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0400, DimY=0.0350, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD31R, 0.0400 X0.0350*%
G04  D32 : "Rectangle X44.0mil Y39.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0440, DimY=0.0390, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD32R, 0.0440 X0.0390*%
G04  D33 : "Rectangle X51.2mil Y35.4mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0512, DimY=0.0354, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD33R, 0.0512 X0.0354*%
G04  D34 : "Rectangle X35.4mil Y51.2mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0354, DimY=0.0512, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD34R, 0.0354 X0.0512*%
G04  D35 : "Rectangle X55.2mil Y39.4mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0552, DimY=0.0394, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD35R, 0.0552 X0.0394*%
G04  D36 : "Rectangle X39.4mil Y55.2mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0394, DimY=0.0552, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD36R, 0.0394 X0.0552*%
G04  D37 : "Rectangle X7.9mil Y7.9mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Square: Side=0.0079, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000*
%ADD37R, 0.0079 X0.0079*%
G04  D38 : "Rectangle X76.4mil Y24.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0764, DimY=0.0240, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD38R, 0.0764 X0.0240*%
G04  D39 : "Rectangle X80.4mil Y28.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0804, DimY=0.0280, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD39R, 0.0804 X0.0280*%
G04  D40 : "Ellipse X40.0mil Y40.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0400*
%ADD40C, 0.0400*%
G04  D41 : "Ellipse X44.0mil Y44.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0440*
%ADD41C, 0.0440*%
G04*
%FSLAX44Y44*%
%SFA1B1*%
%OFA0.0000B0.0000*%
G04*
G70*
G90*
G01*
D2*
%LNBot Paste*%
D31*
X40690Y40310D3*
Y39810D3*
Y46040D3*
Y45540D3*
X47450Y40650D3*
Y40149D3*
X46500Y47200D3*
Y46700D3*
X46400Y58610D3*
Y58110D3*
Y49560D3*
Y50060D3*
D10*
X46439Y62243*
X46535D1*
X46391Y62291D2*
X46583D1*
X46343Y62339D2*
X46632D1*
X46295Y62388D2*
X46648D1*
X46304Y62436D2*
X46600D1*
X46352Y62484D2*
X46552D1*
X46400Y62532D2*
X46504D1*
X46448Y62580D2*
X46456D1*
X46275Y62407D2*
X46452Y62584D1*
X46664Y62372*
X46487Y62195*
X46275Y62407*
X46793Y62597D2*
X46889D1*
X46744Y62645D2*
X46937D1*
X46696Y62693D2*
X46985D1*
X46648Y62741D2*
X47002D1*
X46657Y62789D2*
X46954D1*
X46705Y62838D2*
X46905D1*
X46754Y62886D2*
X46857D1*
X46802Y62934D2*
X46809D1*
X46629Y62761D2*
X46805Y62938D1*
X47018Y62725*
X46841Y62549*
X46629Y62761*
D2*
D33*
X42250Y41600D3*
Y42400D3*
D34*
X44700Y41600D3*
X45500D3*
D31*
X41740Y57820D3*
Y57320D3*
X41680Y50350D3*
Y50850D3*
D10*
X41784Y62053*
X41880D1*
X41736Y62101D2*
X41928D1*
X41687Y62149D2*
X41976D1*
X41671Y62198D2*
X42024D1*
X41719Y62246D2*
X42015D1*
X41767Y62294D2*
X41967D1*
X41815Y62342D2*
X41919D1*
X41863Y62390D2*
X41871D1*
X41832Y62005D2*
X41655Y62182D1*
X41867Y62394*
X42044Y62217*
X41832Y62005*
X41430Y62407D2*
X41526D1*
X41382Y62455D2*
X41575D1*
X41334Y62503D2*
X41623D1*
X41317Y62551D2*
X41671D1*
X41365Y62599D2*
X41662D1*
X41414Y62648D2*
X41614D1*
X41462Y62696D2*
X41565D1*
X41510Y62744D2*
X41517D1*
X41478Y62359D2*
X41301Y62535D1*
X41514Y62748*
X41690Y62571*
X41478Y62359*
D2*
D38*
X42680Y61763D3*
Y62157D3*
Y62551D3*
Y58614D3*
Y59008D3*
Y59401D3*
Y59795D3*
Y60189D3*
Y60582D3*
Y60976D3*
Y55464D3*
Y55858D3*
Y56252D3*
Y56645D3*
Y57039D3*
Y57433D3*
Y57826D3*
Y52708D3*
Y53102D3*
Y53496D3*
Y53889D3*
Y54283D3*
Y54677D3*
Y49559D3*
Y49952D3*
Y50346D3*
Y50740D3*
Y51527D3*
Y51921D3*
D30*
Y51134D3*
D38*
Y46803D3*
Y47197D3*
Y47590D3*
Y47984D3*
Y48378D3*
Y48771D3*
Y43653D3*
Y44047D3*
Y44441D3*
Y44834D3*
Y45228D3*
Y45622D3*
Y46015D3*
X45479Y61763D3*
Y62157D3*
Y62551D3*
Y58614D3*
Y59008D3*
Y59401D3*
Y59795D3*
Y60189D3*
Y60582D3*
Y60976D3*
Y55464D3*
Y55858D3*
Y56252D3*
Y56645D3*
Y57039D3*
Y57433D3*
Y57826D3*
Y52708D3*
Y53102D3*
Y53496D3*
Y53889D3*
Y54283D3*
Y54677D3*
Y49559D3*
Y49952D3*
Y50346D3*
Y50740D3*
Y51527D3*
Y51921D3*
D30*
Y51134D3*
D38*
Y46803D3*
Y47197D3*
Y47590D3*
Y47984D3*
Y48378D3*
Y48771D3*
Y43653D3*
Y44047D3*
Y44441D3*
Y44834D3*
Y45228D3*
Y45622D3*
Y46015D3*
X42680Y52315D3*
Y55071D3*
Y58220D3*
Y61370D3*
Y43260D3*
Y46409D3*
Y49165D3*
X45479Y52315D3*
Y55071D3*
Y58220D3*
Y61370D3*
Y46409D3*
Y49165D3*
Y43260D3*
D02M02*
