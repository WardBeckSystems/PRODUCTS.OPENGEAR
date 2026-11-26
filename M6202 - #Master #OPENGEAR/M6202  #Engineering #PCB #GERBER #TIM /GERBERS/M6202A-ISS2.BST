G04*
G04  File:            M6202A-ISS2.BST, Thu Feb 08 16:48:21 2007*
G04  Source:          P-CAD 2002 PCB, Version 17.01.22, (H:\OPEN GEAR\M62XX\M6202\M6202A-iss2.pcb)*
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
%INM6202A-ISS2.BST*%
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
G04  D14 : "Ellipse X16.0mil Y16.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0160*
%ADD14C, 0.0160*%
G04  D15 : "Ellipse X2.0mil Y2.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0020*
%ADD15C, 0.0020*%
G04  D16 : "Ellipse X2.4mil Y2.4mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0024*
%ADD16C, 0.0024*%
G04  D17 : "Ellipse X20.0mil Y20.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0200*
%ADD17C, 0.0200*%
G04  D18 : "Ellipse X22.0mil Y22.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0220*
%ADD18C, 0.0220*%
G04  D19 : "Ellipse X24.0mil Y24.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0240*
%ADD19C, 0.0240*%
G04  D20 : "Ellipse X25.0mil Y25.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0250*
%ADD20C, 0.0250*%
G04  D21 : "Ellipse X3.1mil Y3.1mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0031*
%ADD21C, 0.0031*%
G04  D22 : "Ellipse X30.0mil Y30.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0300*
%ADD22C, 0.0300*%
G04  D23 : "Ellipse X35.0mil Y35.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0350*
%ADD23C, 0.0350*%
G04  D24 : "Ellipse X40.0mil Y40.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0400*
%ADD24C, 0.0400*%
G04  D25 : "Ellipse X5.0mil Y5.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0050*
%ADD25C, 0.0050*%
G04  D26 : "Ellipse X50.0mil Y50.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0500*
%ADD26C, 0.0500*%
G04  D27 : "Ellipse X6.0mil Y6.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0060*
%ADD27C, 0.0060*%
G04  D28 : "Ellipse X60.0mil Y60.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0600*
%ADD28C, 0.0600*%
G04  D29 : "Ellipse X7.0mil Y7.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0070*
%ADD29C, 0.0070*%
G04  D30 : "Ellipse X7.9mil Y7.9mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0079*
%ADD30C, 0.0079*%
G04  D31 : "Ellipse X8.0mil Y8.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0080*
%ADD31C, 0.0080*%
G04  D32 : "Ellipse X8.0mil Y8.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0080*
%ADD32C, 0.0080*%
G04  D33 : "Ellipse X102.0mil Y102.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.1020*
%ADD33C, 0.1020*%
G04  D34 : "Ellipse X114.0mil Y114.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.1140*
%ADD34C, 0.1140*%
G04  D35 : "Ellipse X118.1mil Y118.1mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.1181*
%ADD35C, 0.1181*%
G04  D36 : "Ellipse X122.1mil Y122.1mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.1221*
%ADD36C, 0.1221*%
G04  D37 : "Ellipse X20.1mil Y20.1mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0201*
%ADD37C, 0.0201*%
G04  D38 : "Ellipse X24.1mil Y24.1mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0241*
%ADD38C, 0.0241*%
G04  D39 : "Ellipse X50.0mil Y50.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0500*
%ADD39C, 0.0500*%
G04  D40 : "Ellipse X50.0mil Y60.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Irregular Polygon: DimX=0.0500, DimY=0.0600, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%AMIRREGPOLYD40*
4,1,16,
0.0250, 0.0000,
0.0231, 0.0115,
0.0177, 0.0212,
0.0096, 0.0277,
0.0000, 0.0300,
-0.0096, 0.0277,
-0.0177, 0.0212,
-0.0231, 0.0115,
-0.0250, 0.0000,
-0.0231, -0.0115,
-0.0177, -0.0212,
-0.0096, -0.0277,
0.0000, -0.0300,
0.0096, -0.0277,
0.0177, -0.0212,
0.0231, -0.0115,
0.0250, 0.0000,
$1*%
%ADD40IRREGPOLYD40, 0.0*%
G04  D41 : "Ellipse X54.0mil Y54.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0540*
%ADD41C, 0.0540*%
G04  D42 : "Ellipse X54.0mil Y64.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Irregular Polygon: DimX=0.0540, DimY=0.0640, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%AMIRREGPOLYD42*
4,1,16,
0.0270, 0.0000,
0.0249, 0.0122,
0.0191, 0.0226,
0.0103, 0.0296,
0.0000, 0.0320,
-0.0103, 0.0296,
-0.0191, 0.0226,
-0.0249, 0.0122,
-0.0270, 0.0000,
-0.0249, -0.0122,
-0.0191, -0.0226,
-0.0103, -0.0296,
0.0000, -0.0320,
0.0103, -0.0296,
0.0191, -0.0226,
0.0249, -0.0122,
0.0270, 0.0000,
$1*%
%ADD42IRREGPOLYD42, 0.0*%
G04  D43 : "Ellipse X60.0mil Y60.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0600*
%ADD43C, 0.0600*%
G04  D44 : "Ellipse X64.0mil Y64.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0640*
%ADD44C, 0.0640*%
G04  D45 : "Ellipse X68.0mil Y68.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0680*
%ADD45C, 0.0680*%
G04  D46 : "Ellipse X74.0mil Y74.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0740*
%ADD46C, 0.0740*%
G04  D47 : "Ellipse X78.0mil Y78.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0780*
%ADD47C, 0.0780*%
G04  D48 : "Ellipse X80.0mil Y80.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0800*
%ADD48C, 0.0800*%
G04  D49 : "Ellipse X84.0mil Y84.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0840*
%ADD49C, 0.0840*%
G04  D50 : "Mounting Hole X110.0mil Y110.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Mounting Hole: Diameter=0.1100, Rotation=0.0, LineWidth=0.0050 *
%ADD50MTHOLE, 0.1100 X0.0900 X0.0050 X0.0*%
G04  D51 : "Mounting Hole X64.0mil Y64.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Mounting Hole: Diameter=0.0640, Rotation=0.0, LineWidth=0.0050 *
%ADD51MTHOLE, 0.0640 X0.0440 X0.0050 X0.0*%
G04  D52 : "Mounting Hole X98.0mil Y98.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Mounting Hole: Diameter=0.0980, Rotation=0.0, LineWidth=0.0050 *
%ADD52MTHOLE, 0.0980 X0.0780 X0.0050 X0.0*%
G04  D53 : "Rounded Rectangle X118.1mil Y23.5mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.1181, DimY=0.0235, CornerRad=0.0059, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD53ROUNDRECTNOHOLE, 0.1181 X0.0235 X0.0 X0.0118 X-0.0532 X-0.0059 X-0.0532 X0.0059*%
G04  D54 : "Rounded Rectangle X122.1mil Y27.5mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.1221, DimY=0.0275, CornerRad=0.0069, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD54ROUNDRECTNOHOLE, 0.1221 X0.0275 X0.0 X0.0138 X-0.0542 X-0.0069 X-0.0542 X0.0069*%
G04  D55 : "Rounded Rectangle X13.8mil Y21.7mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0138, DimY=0.0217, CornerRad=0.0034, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD55ROUNDRECTNOHOLE, 0.0138 X0.0217 X0.0 X0.0069 X-0.0034 X-0.0074 X-0.0034 X0.0074*%
G04  D56 : "Rounded Rectangle X21.7mil Y13.8mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0217, DimY=0.0138, CornerRad=0.0034, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD56ROUNDRECTNOHOLE, 0.0217 X0.0138 X0.0 X0.0069 X-0.0074 X-0.0034 X-0.0074 X0.0034*%
G04  D57 : "Rounded Rectangle X17.8mil Y25.7mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0178, DimY=0.0257, CornerRad=0.0044, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD57ROUNDRECTNOHOLE, 0.0178 X0.0257 X0.0 X0.0089 X-0.0044 X-0.0084 X-0.0044 X0.0084*%
G04  D58 : "Rounded Rectangle X25.7mil Y17.8mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0257, DimY=0.0178, CornerRad=0.0044, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD58ROUNDRECTNOHOLE, 0.0257 X0.0178 X0.0 X0.0089 X-0.0084 X-0.0044 X-0.0084 X0.0044*%
G04  D59 : "Rounded Rectangle X88.2mil Y23.5mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0882, DimY=0.0235, CornerRad=0.0059, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD59ROUNDRECTNOHOLE, 0.0882 X0.0235 X0.0 X0.0118 X-0.0382 X-0.0059 X-0.0382 X0.0059*%
G04  D60 : "Rounded Rectangle X92.2mil Y27.5mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0922, DimY=0.0275, CornerRad=0.0069, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD60ROUNDRECTNOHOLE, 0.0922 X0.0275 X0.0 X0.0138 X-0.0392 X-0.0069 X-0.0392 X0.0069*%
G04  D61 : "Rectangle X48.1mil Y100.1mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0481, DimY=0.1001, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD61R, 0.0481 X0.1001*%
G04  D62 : "Rectangle X102.4mil Y102.4mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Square: Side=0.1024, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000*
%ADD62R, 0.1024 X0.1024*%
G04  D63 : "Rectangle X106.3mil Y106.3mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Square: Side=0.1063, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000*
%ADD63R, 0.1063 X0.1063*%
G04  D64 : "Rectangle X110.3mil Y110.3mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Square: Side=0.1103, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000*
%ADD64R, 0.1103 X0.1103*%
G04  D65 : "Rectangle X130.0mil Y100.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.1300, DimY=0.1000, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD65R, 0.1300 X0.1000*%
G04  D66 : "Rectangle X100.0mil Y130.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.1000, DimY=0.1300, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD66R, 0.1000 X0.1300*%
G04  D67 : "Rectangle X134.0mil Y104.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.1340, DimY=0.1040, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD67R, 0.1340 X0.1040*%
G04  D68 : "Rectangle X104.0mil Y134.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.1040, DimY=0.1340, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD68R, 0.1040 X0.1340*%
G04  D69 : "Rectangle X150.0mil Y45.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.1500, DimY=0.0450, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD69R, 0.1500 X0.0450*%
G04  D70 : "Rectangle X154.0mil Y49.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.1540, DimY=0.0490, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD70R, 0.1540 X0.0490*%
G04  D71 : "Rectangle X175.0mil Y24.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.1750, DimY=0.0240, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD71R, 0.1750 X0.0240*%
G04  D72 : "Rectangle X179.0mil Y28.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.1790, DimY=0.0280, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD72R, 0.1790 X0.0280*%
G04  D73 : "Rectangle X30.0mil Y40.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0300, DimY=0.0400, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD73R, 0.0300 X0.0400*%
G04  D74 : "Rectangle X40.0mil Y30.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0400, DimY=0.0300, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD74R, 0.0400 X0.0300*%
G04  D75 : "Rectangle X32.0mil Y32.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Square: Side=0.0320, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000*
%ADD75R, 0.0320 X0.0320*%
G04  D76 : "Rectangle X34.0mil Y44.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0340, DimY=0.0440, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD76R, 0.0340 X0.0440*%
G04  D77 : "Rectangle X44.0mil Y34.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0440, DimY=0.0340, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD77R, 0.0440 X0.0340*%
G04  D78 : "Rectangle X35.0mil Y40.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0350, DimY=0.0400, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD78R, 0.0350 X0.0400*%
G04  D79 : "Rectangle X36.0mil Y36.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Square: Side=0.0360, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000*
%ADD79R, 0.0360 X0.0360*%
G04  D80 : "Rectangle X39.0mil Y44.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0390, DimY=0.0440, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD80R, 0.0390 X0.0440*%
G04  D81 : "Rectangle X39.4mil Y3.9mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0394, DimY=0.0039, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD81R, 0.0394 X0.0039*%
G04  D82 : "Rectangle X43.3mil Y47.2mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0433, DimY=0.0472, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD82R, 0.0433 X0.0472*%
G04  D83 : "Rectangle X43.4mil Y7.9mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0434, DimY=0.0079, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD83R, 0.0434 X0.0079*%
G04  D84 : "Rectangle X50.0mil Y44.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0500, DimY=0.0440, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD84R, 0.0500 X0.0440*%
G04  D85 : "Rectangle X47.3mil Y51.2mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0473, DimY=0.0512, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD85R, 0.0473 X0.0512*%
G04  D86 : "Rectangle X54.0mil Y48.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0540, DimY=0.0480, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD86R, 0.0540 X0.0480*%
G04  D87 : "Rectangle X50.0mil Y10.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0500, DimY=0.0100, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD87R, 0.0500 X0.0100*%
G04  D88 : "Rectangle X10.0mil Y50.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0100, DimY=0.0500, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD88R, 0.0100 X0.0500*%
G04  D89 : "Rectangle X50.0mil Y18.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0500, DimY=0.0180, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD89R, 0.0500 X0.0180*%
G04  D90 : "Rectangle X18.0mil Y50.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0180, DimY=0.0500, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD90R, 0.0180 X0.0500*%
G04  D91 : "Rectangle X50.0mil Y25.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0500, DimY=0.0250, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD91R, 0.0500 X0.0250*%
G04  D92 : "Rectangle X50.0mil Y60.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0500, DimY=0.0600, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD92R, 0.0500 X0.0600*%
G04  D93 : "Rectangle X60.0mil Y50.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0600, DimY=0.0500, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD93R, 0.0600 X0.0500*%
G04  D94 : "Rectangle X51.2mil Y35.4mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0512, DimY=0.0354, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD94R, 0.0512 X0.0354*%
G04  D95 : "Rectangle X35.4mil Y51.2mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0354, DimY=0.0512, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD95R, 0.0354 X0.0512*%
G04  D96 : "Rectangle X54.0mil Y14.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0540, DimY=0.0140, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD96R, 0.0540 X0.0140*%
G04  D97 : "Rectangle X14.0mil Y54.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0140, DimY=0.0540, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD97R, 0.0140 X0.0540*%
G04  D98 : "Rectangle X54.0mil Y22.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0540, DimY=0.0220, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD98R, 0.0540 X0.0220*%
G04  D99 : "Rectangle X22.0mil Y54.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0220, DimY=0.0540, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD99R, 0.0220 X0.0540*%
G04  D100 : "Rectangle X54.0mil Y29.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0540, DimY=0.0290, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD100R, 0.0540 X0.0290*%
G04  D101 : "Rectangle X54.0mil Y64.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0540, DimY=0.0640, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD101R, 0.0540 X0.0640*%
G04  D102 : "Rectangle X64.0mil Y54.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0640, DimY=0.0540, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD102R, 0.0640 X0.0540*%
G04  D103 : "Rectangle X55.2mil Y39.4mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0552, DimY=0.0394, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD103R, 0.0552 X0.0394*%
G04  D104 : "Rectangle X39.4mil Y55.2mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0394, DimY=0.0552, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD104R, 0.0394 X0.0552*%
G04  D105 : "Rectangle X60.0mil Y60.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Square: Side=0.0600, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000*
%ADD105R, 0.0600 X0.0600*%
G04  D106 : "Rectangle X64.0mil Y59.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0640, DimY=0.0590, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD106R, 0.0640 X0.0590*%
G04  D107 : "Rectangle X64.0mil Y64.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Square: Side=0.0640, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000*
%ADD107R, 0.0640 X0.0640*%
G04  D108 : "Rectangle X65.0mil Y45.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0650, DimY=0.0450, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD108R, 0.0650 X0.0450*%
G04  D109 : "Rectangle X68.0mil Y63.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0680, DimY=0.0630, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD109R, 0.0680 X0.0630*%
G04  D110 : "Rectangle X68.0mil Y68.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Square: Side=0.0680, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000*
%ADD110R, 0.0680 X0.0680*%
G04  D111 : "Rectangle X69.0mil Y49.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0690, DimY=0.0490, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD111R, 0.0690 X0.0490*%
G04  D112 : "Rectangle X70.0mil Y90.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0700, DimY=0.0900, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD112R, 0.0700 X0.0900*%
G04  D113 : "Rectangle X90.0mil Y70.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0900, DimY=0.0700, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD113R, 0.0900 X0.0700*%
G04  D114 : "Rectangle X78.7mil Y70.9mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0787, DimY=0.0709, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD114R, 0.0787 X0.0709*%
G04  D115 : "Rectangle X74.0mil Y94.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0740, DimY=0.0940, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD115R, 0.0740 X0.0940*%
G04  D116 : "Rectangle X94.0mil Y74.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0940, DimY=0.0740, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD116R, 0.0940 X0.0740*%
G04  D117 : "Rectangle X82.7mil Y74.9mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0827, DimY=0.0749, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD117R, 0.0827 X0.0749*%
G04  D118 : "Rectangle X80.0mil Y26.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0800, DimY=0.0260, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD118R, 0.0800 X0.0260*%
G04  D119 : "Rectangle X26.0mil Y80.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0260, DimY=0.0800, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD119R, 0.0260 X0.0800*%
G04  D120 : "Rectangle X80.0mil Y40.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0800, DimY=0.0400, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD120R, 0.0800 X0.0400*%
G04  D121 : "Rectangle X40.0mil Y80.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0400, DimY=0.0800, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD121R, 0.0400 X0.0800*%
G04  D122 : "Rectangle X84.0mil Y30.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0840, DimY=0.0300, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD122R, 0.0840 X0.0300*%
G04  D123 : "Rectangle X30.0mil Y84.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0300, DimY=0.0840, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD123R, 0.0300 X0.0840*%
G04  D124 : "Rectangle X84.0mil Y44.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0840, DimY=0.0440, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD124R, 0.0840 X0.0440*%
G04  D125 : "Rectangle X44.0mil Y84.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0440, DimY=0.0840, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD125R, 0.0440 X0.0840*%
G04  D126 : "Rectangle X86.6mil Y51.2mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0866, DimY=0.0512, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD126R, 0.0866 X0.0512*%
G04  D127 : "Rectangle X51.2mil Y86.6mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0512, DimY=0.0866, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD127R, 0.0512 X0.0866*%
G04  D128 : "Rectangle X90.6mil Y55.2mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0906, DimY=0.0552, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD128R, 0.0906 X0.0552*%
G04  D129 : "Rectangle X55.2mil Y90.6mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0552, DimY=0.0906, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD129R, 0.0552 X0.0906*%
G04  D130 : "Rectangle X44.1mil Y96.1mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0441, DimY=0.0961, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD130R, 0.0441 X0.0961*%
G04  D131 : "Rectangle X98.4mil Y98.4mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Square: Side=0.0984, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000*
%ADD131R, 0.0984 X0.0984*%
G04  D132 : "Ellipse X22.0mil Y22.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0220*
%ADD132C, 0.0220*%
G04  D133 : "Ellipse X30.0mil Y30.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0300*
%ADD133C, 0.0300*%
G04  D134 : "Ellipse X34.0mil Y34.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0340*
%ADD134C, 0.0340*%
G04  D135 : "Ellipse X40.0mil Y40.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0400*
%ADD135C, 0.0400*%
G04  D136 : "Ellipse X44.0mil Y44.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0440*
%ADD136C, 0.0440*%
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
D39*
X26650Y83500D3*
D95*
X79800Y81650D3*
X79000D3*
D94*
X121200Y82900D3*
Y83700D3*
X139500Y64800D3*
Y64000D3*
D95*
X139100Y67650D3*
X138300D3*
D94*
X106800Y74750D3*
Y73950D3*
D95*
X109527Y81417D3*
X110327D3*
X112400Y81400D3*
X111600D3*
D94*
X121950Y83700D3*
Y82900D3*
D107*
X128050Y77800D3*
Y76460D3*
D94*
X130814Y80950D3*
Y80150D3*
D93*
X129960Y80984D3*
Y79734D3*
D94*
X133014Y79100D3*
Y78300D3*
X134214Y78100D3*
Y77300D3*
X136250Y66600D3*
Y65800D3*
X137000Y66600D3*
Y65800D3*
X135500Y66600D3*
Y65800D3*
X143385Y72401D3*
Y71601D3*
D95*
X142874Y69212D3*
X142074D3*
X145657Y69215D3*
X144857D3*
D39*
X144700Y84250D3*
D95*
X148413Y69215D3*
X147613D3*
D94*
X106054Y73940D3*
Y74740D3*
X117850Y73900D3*
Y74700D3*
X118650Y73900D3*
Y74700D3*
D95*
X142389Y73270D3*
X141589D3*
X145145D3*
X144345D3*
X145736D3*
X146536D3*
D39*
X36250Y58250D3*
D107*
X116306Y61075D3*
X117646D3*
D95*
X115669Y67795D3*
X116469D3*
X111692D3*
X112492D3*
D94*
X116850Y70250D3*
Y69450D3*
X118774Y69950D3*
Y70750D3*
D95*
X115946Y72947D3*
X115146D3*
Y73697D3*
X115946D3*
X130100Y59450D3*
X129300D3*
X130900Y65000D3*
X130100D3*
X130900Y64250D3*
X130100D3*
X136850Y59450D3*
X136050D3*
X137450D3*
X138250D3*
X139100Y70550D3*
X138300D3*
X82650Y75050D3*
X83450D3*
X79800Y80900D3*
X79000D3*
D94*
X99950Y69950D3*
Y69150D3*
X105124Y70050D3*
Y70850D3*
D95*
X107992Y81417D3*
X108792D3*
D94*
X99150Y75000D3*
Y74200D3*
X105140Y78200D3*
Y79000D3*
D107*
X116956Y65775D3*
X118296D3*
D120*
X115946Y70247D3*
Y71147D3*
D66*
X113446Y71137D3*
D120*
X115946Y72047D3*
D94*
X116850Y71150D3*
Y71950D3*
D121*
X116056Y62125D3*
X116956D3*
D65*
X116946Y64625D3*
D121*
X117856Y62125D3*
D95*
X115708Y81417D3*
X116508D3*
X113543D3*
X114343D3*
D94*
X118850Y78250D3*
Y79050D3*
D95*
X130100Y60200D3*
X129300D3*
D119*
X128850Y66300D3*
X129350D3*
X128350D3*
X127350D3*
X127850D3*
X125850D3*
X126350D3*
X128850Y64100D3*
X129350D3*
X128350D3*
X127350D3*
X127850D3*
X125850D3*
X126350D3*
X126850Y66300D3*
Y64100D3*
D94*
X125850Y63200D3*
Y62400D3*
D92*
X130514Y78850D3*
X129264D3*
D94*
X126400Y83750D3*
Y84550D3*
D107*
X123350Y78700D3*
Y77360D3*
D120*
X124427Y78705D3*
Y77805D3*
D66*
X126927Y77815D3*
D120*
X124427Y76905D3*
D94*
X131504Y79100D3*
Y78300D3*
X132254D3*
Y79100D3*
D95*
X138300Y69400D3*
X139100D3*
X138300Y68400D3*
X139100D3*
D94*
X142480Y72401D3*
Y71601D3*
D95*
X144279Y69215D3*
X143479D3*
D75*
X139630Y69400D3*
X140500Y69800D3*
Y69000D3*
X140470Y68050D3*
X139600Y67650D3*
Y68450D3*
D94*
X137750Y66600D3*
Y65800D3*
D93*
X135064Y78150D3*
Y76900D3*
D59*
X149750Y58909D3*
D53*
X149900Y59224D3*
D59*
X149750Y59539D3*
D53*
X149900Y59854D3*
Y60169D3*
Y60484D3*
D59*
X149750Y57650D3*
D53*
X149900Y58279D3*
Y57964D3*
Y58594D3*
D94*
X146208Y72404D3*
Y71604D3*
D95*
X146248Y69215D3*
X147048D3*
D63*
X62600Y58600D3*
Y61355D3*
D94*
X105304Y73940D3*
Y74740D3*
X117100Y73900D3*
Y74700D3*
D120*
X122900Y84650D3*
Y83750D3*
D66*
X125400Y83760D3*
D120*
X122900Y82850D3*
D95*
X143767Y73270D3*
X142967D3*
X147901D3*
X147101D3*
D71*
X151520Y82041D3*
Y79285D3*
Y79679D3*
Y80072D3*
Y80466D3*
Y80860D3*
Y81253D3*
Y76135D3*
Y76529D3*
Y76923D3*
Y77316D3*
Y77710D3*
Y78104D3*
Y78498D3*
Y72986D3*
Y73379D3*
Y73773D3*
Y74167D3*
Y74561D3*
Y74954D3*
Y75348D3*
Y70230D3*
Y71017D3*
Y71411D3*
Y71805D3*
Y72198D3*
D81*
Y70624D3*
D71*
Y67080D3*
Y67474D3*
Y67868D3*
Y68261D3*
Y68655D3*
Y69049D3*
Y69442D3*
Y64324D3*
Y64718D3*
Y65112D3*
Y65505D3*
Y65899D3*
Y66293D3*
Y62750D3*
Y63143D3*
Y63537D3*
Y72592D3*
Y75742D3*
Y78891D3*
Y81647D3*
Y63931D3*
Y66687D3*
Y69836D3*
D95*
X107834Y67795D3*
X108634D3*
D73*
X132764Y81650D3*
X132264D3*
D95*
X122050Y84650D3*
X121250D3*
X85750Y81400D3*
X84950D3*
D119*
X135650Y62600D3*
X135150D3*
X136150D3*
X137150D3*
X136650D3*
X138650D3*
X138150D3*
X135650Y64800D3*
X135150D3*
X136150D3*
X137150D3*
X136650D3*
X138650D3*
X138150D3*
X137650Y62600D3*
Y64800D3*
X145000Y70200D3*
X144000D3*
X144500D3*
X145000Y72400D3*
X144000D3*
X144500D3*
X145500Y70200D3*
Y72400D3*
D02M02*
