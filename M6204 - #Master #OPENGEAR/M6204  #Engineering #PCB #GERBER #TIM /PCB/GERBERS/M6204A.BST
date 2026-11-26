G04*
G04  File:            M6204A.BST, Tue Jul 31 15:24:56 2007*
G04  Source:          P-CAD 2002 PCB, Version 17.01.22, (H:\OPEN GEAR\M62XX\M6204\PCB\M6204A.pcb)*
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
G04                   Board*
G04                   Bot Paste*
G04*
%INM6204A.BST*%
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
G04  D11 : "Ellipse X11.0mil Y11.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0110*
%ADD11C, 0.0110*%
G04  D12 : "Ellipse X12.0mil Y12.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0120*
%ADD12C, 0.0120*%
G04  D13 : "Ellipse X12.8mil Y12.8mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0128*
%ADD13C, 0.0128*%
G04  D14 : "Ellipse X14.0mil Y14.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0140*
%ADD14C, 0.0140*%
G04  D15 : "Ellipse X15.0mil Y15.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0150*
%ADD15C, 0.0150*%
G04  D16 : "Ellipse X16.0mil Y16.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0160*
%ADD16C, 0.0160*%
G04  D17 : "Ellipse X2.0mil Y2.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0020*
%ADD17C, 0.0020*%
G04  D18 : "Ellipse X2.4mil Y2.4mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0024*
%ADD18C, 0.0024*%
G04  D19 : "Ellipse X20.0mil Y20.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0200*
%ADD19C, 0.0200*%
G04  D20 : "Ellipse X22.0mil Y22.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0220*
%ADD20C, 0.0220*%
G04  D21 : "Ellipse X24.0mil Y24.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0240*
%ADD21C, 0.0240*%
G04  D22 : "Ellipse X25.0mil Y25.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0250*
%ADD22C, 0.0250*%
G04  D23 : "Ellipse X3.1mil Y3.1mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0031*
%ADD23C, 0.0031*%
G04  D24 : "Ellipse X30.0mil Y30.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0300*
%ADD24C, 0.0300*%
G04  D25 : "Ellipse X40.0mil Y40.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0400*
%ADD25C, 0.0400*%
G04  D26 : "Ellipse X5.0mil Y5.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0050*
%ADD26C, 0.0050*%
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
G04  D33 : "Ellipse X100.0mil Y100.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.1000*
%ADD33C, 0.1000*%
G04  D34 : "Ellipse X102.0mil Y102.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.1020*
%ADD34C, 0.1020*%
G04  D35 : "Ellipse X114.0mil Y114.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.1140*
%ADD35C, 0.1140*%
G04  D36 : "Ellipse X118.1mil Y118.1mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.1181*
%ADD36C, 0.1181*%
G04  D37 : "Ellipse X122.1mil Y122.1mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.1221*
%ADD37C, 0.1221*%
G04  D38 : "Ellipse X20.1mil Y20.1mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0201*
%ADD38C, 0.0201*%
G04  D39 : "Ellipse X24.1mil Y24.1mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0241*
%ADD39C, 0.0241*%
G04  D40 : "Ellipse X40.0mil Y40.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0400*
%ADD40C, 0.0400*%
G04  D41 : "Ellipse X50.0mil Y50.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0500*
%ADD41C, 0.0500*%
G04  D42 : "Ellipse X50.0mil Y60.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Irregular Polygon: DimX=0.0500, DimY=0.0600, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%AMIRREGPOLYD42*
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
%ADD42IRREGPOLYD42, 0.0*%
G04  D43 : "Ellipse X54.0mil Y64.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Irregular Polygon: DimX=0.0540, DimY=0.0640, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%AMIRREGPOLYD43*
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
%ADD43IRREGPOLYD43, 0.0*%
G04  D44 : "Ellipse X60.0mil Y60.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0600*
%ADD44C, 0.0600*%
G04  D45 : "Ellipse X64.0mil Y64.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0640*
%ADD45C, 0.0640*%
G04  D46 : "Ellipse X68.0mil Y68.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0680*
%ADD46C, 0.0680*%
G04  D47 : "Ellipse X70.0mil Y70.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0700*
%ADD47C, 0.0700*%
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
G04  D59 : "Rounded Rectangle X66.9mil Y13.8mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0669, DimY=0.0138, CornerRad=0.0034, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD59ROUNDRECTNOHOLE, 0.0669 X0.0138 X0.0 X0.0069 X-0.0300 X-0.0034 X-0.0300 X0.0034*%
G04  D60 : "Rounded Rectangle X70.9mil Y17.8mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0709, DimY=0.0178, CornerRad=0.0044, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD60ROUNDRECTNOHOLE, 0.0709 X0.0178 X0.0 X0.0089 X-0.0310 X-0.0044 X-0.0310 X0.0044*%
G04  D61 : "Rounded Rectangle X88.2mil Y23.5mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0882, DimY=0.0235, CornerRad=0.0059, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD61ROUNDRECTNOHOLE, 0.0882 X0.0235 X0.0 X0.0118 X-0.0382 X-0.0059 X-0.0382 X0.0059*%
G04  D62 : "Rounded Rectangle X92.2mil Y27.5mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0922, DimY=0.0275, CornerRad=0.0069, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD62ROUNDRECTNOHOLE, 0.0922 X0.0275 X0.0 X0.0138 X-0.0392 X-0.0069 X-0.0392 X0.0069*%
G04  D63 : "Rectangle X102.4mil Y102.4mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Square: Side=0.1024, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000*
%ADD63R, 0.1024 X0.1024*%
G04  D64 : "Rectangle X106.3mil Y106.3mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Square: Side=0.1063, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000*
%ADD64R, 0.1063 X0.1063*%
G04  D65 : "Rectangle X110.3mil Y110.3mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Square: Side=0.1103, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000*
%ADD65R, 0.1103 X0.1103*%
G04  D66 : "Rectangle X125.0mil Y125.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Square: Side=0.1250, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000*
%ADD66R, 0.1250 X0.1250*%
G04  D67 : "Rectangle X50.0mil Y126.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0500, DimY=0.1260, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD67R, 0.0500 X0.1260*%
G04  D68 : "Rectangle X129.0mil Y129.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Square: Side=0.1290, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000*
%ADD68R, 0.1290 X0.1290*%
G04  D69 : "Rectangle X54.0mil Y130.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0540, DimY=0.1300, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD69R, 0.0540 X0.1300*%
G04  D70 : "Rectangle X175.0mil Y24.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.1750, DimY=0.0240, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD70R, 0.1750 X0.0240*%
G04  D71 : "Rectangle X179.0mil Y28.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.1790, DimY=0.0280, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD71R, 0.1790 X0.0280*%
G04  D72 : "Rectangle X55.0mil Y180.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0550, DimY=0.1800, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD72R, 0.0550 X0.1800*%
G04  D73 : "Rectangle X59.0mil Y184.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0590, DimY=0.1840, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD73R, 0.0590 X0.1840*%
G04  D74 : "Rectangle X32.0mil Y32.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Square: Side=0.0320, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000*
%ADD74R, 0.0320 X0.0320*%
G04  D75 : "Rectangle X35.0mil Y40.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0350, DimY=0.0400, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD75R, 0.0350 X0.0400*%
G04  D76 : "Rectangle X40.0mil Y35.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0400, DimY=0.0350, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD76R, 0.0400 X0.0350*%
G04  D77 : "Rectangle X36.0mil Y36.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Square: Side=0.0360, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000*
%ADD77R, 0.0360 X0.0360*%
G04  D78 : "Rectangle X39.0mil Y44.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0390, DimY=0.0440, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD78R, 0.0390 X0.0440*%
G04  D79 : "Rectangle X44.0mil Y39.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0440, DimY=0.0390, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD79R, 0.0440 X0.0390*%
G04  D80 : "Rectangle X39.4mil Y11.8mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0394, DimY=0.0118, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD80R, 0.0394 X0.0118*%
G04  D81 : "Rectangle X39.4mil Y3.9mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0394, DimY=0.0039, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD81R, 0.0394 X0.0039*%
G04  D82 : "Rectangle X40.0mil Y72.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0400, DimY=0.0720, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD82R, 0.0400 X0.0720*%
G04  D83 : "Rectangle X43.3mil Y47.2mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0433, DimY=0.0472, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD83R, 0.0433 X0.0472*%
G04  D84 : "Rectangle X47.2mil Y43.3mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0472, DimY=0.0433, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD84R, 0.0472 X0.0433*%
G04  D85 : "Rectangle X43.4mil Y15.8mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0434, DimY=0.0158, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD85R, 0.0434 X0.0158*%
G04  D86 : "Rectangle X43.4mil Y7.9mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0434, DimY=0.0079, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD86R, 0.0434 X0.0079*%
G04  D87 : "Rectangle X50.0mil Y44.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0500, DimY=0.0440, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD87R, 0.0500 X0.0440*%
G04  D88 : "Rectangle X44.0mil Y76.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0440, DimY=0.0760, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD88R, 0.0440 X0.0760*%
G04  D89 : "Rectangle X55.0mil Y45.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0550, DimY=0.0450, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD89R, 0.0550 X0.0450*%
G04  D90 : "Rectangle X46.0mil Y15.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0460, DimY=0.0150, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD90R, 0.0460 X0.0150*%
G04  D91 : "Rectangle X47.3mil Y51.2mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0473, DimY=0.0512, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD91R, 0.0473 X0.0512*%
G04  D92 : "Rectangle X51.2mil Y47.3mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0512, DimY=0.0473, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD92R, 0.0512 X0.0473*%
G04  D93 : "Rectangle X54.0mil Y48.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0540, DimY=0.0480, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD93R, 0.0540 X0.0480*%
G04  D94 : "Rectangle X59.0mil Y49.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0590, DimY=0.0490, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD94R, 0.0590 X0.0490*%
G04  D95 : "Rectangle X50.0mil Y18.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0500, DimY=0.0180, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD95R, 0.0500 X0.0180*%
G04  D96 : "Rectangle X18.0mil Y50.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0180, DimY=0.0500, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD96R, 0.0180 X0.0500*%
G04  D97 : "Rectangle X50.0mil Y19.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0500, DimY=0.0190, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD97R, 0.0500 X0.0190*%
G04  D98 : "Rectangle X25.0mil Y50.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0250, DimY=0.0500, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD98R, 0.0250 X0.0500*%
G04  D99 : "Rectangle X50.0mil Y60.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0500, DimY=0.0600, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD99R, 0.0500 X0.0600*%
G04  D100 : "Rectangle X60.0mil Y50.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0600, DimY=0.0500, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD100R, 0.0600 X0.0500*%
G04  D101 : "Rectangle X51.2mil Y35.4mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0512, DimY=0.0354, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD101R, 0.0512 X0.0354*%
G04  D102 : "Rectangle X35.4mil Y51.2mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0354, DimY=0.0512, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD102R, 0.0354 X0.0512*%
G04  D103 : "Rectangle X54.0mil Y22.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0540, DimY=0.0220, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD103R, 0.0540 X0.0220*%
G04  D104 : "Rectangle X22.0mil Y54.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0220, DimY=0.0540, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD104R, 0.0220 X0.0540*%
G04  D105 : "Rectangle X29.0mil Y54.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0290, DimY=0.0540, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD105R, 0.0290 X0.0540*%
G04  D106 : "Rectangle X54.0mil Y64.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0540, DimY=0.0640, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD106R, 0.0540 X0.0640*%
G04  D107 : "Rectangle X64.0mil Y54.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0640, DimY=0.0540, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD107R, 0.0640 X0.0540*%
G04  D108 : "Rectangle X55.2mil Y39.4mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0552, DimY=0.0394, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD108R, 0.0552 X0.0394*%
G04  D109 : "Rectangle X39.4mil Y55.2mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0394, DimY=0.0552, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD109R, 0.0394 X0.0552*%
G04  D110 : "Rectangle X64.0mil Y64.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Square: Side=0.0640, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000*
%ADD110R, 0.0640 X0.0640*%
G04  D111 : "Rectangle X68.0mil Y68.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Square: Side=0.0680, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000*
%ADD111R, 0.0680 X0.0680*%
G04  D112 : "Rectangle X70.0mil Y90.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0700, DimY=0.0900, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD112R, 0.0700 X0.0900*%
G04  D113 : "Rectangle X70.9mil Y157.5mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0709, DimY=0.1575, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD113R, 0.0709 X0.1575*%
G04  D114 : "Rectangle X78.7mil Y70.9mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0787, DimY=0.0709, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD114R, 0.0787 X0.0709*%
G04  D115 : "Rectangle X74.0mil Y94.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0740, DimY=0.0940, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD115R, 0.0740 X0.0940*%
G04  D116 : "Rectangle X74.9mil Y161.5mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0749, DimY=0.1615, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD116R, 0.0749 X0.1615*%
G04  D117 : "Rectangle X82.7mil Y74.9mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0827, DimY=0.0749, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD117R, 0.0827 X0.0749*%
G04  D118 : "Rectangle X80.0mil Y15.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0800, DimY=0.0150, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD118R, 0.0800 X0.0150*%
G04  D119 : "Rectangle X80.0mil Y26.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0800, DimY=0.0260, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD119R, 0.0800 X0.0260*%
G04  D120 : "Rectangle X26.0mil Y80.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0260, DimY=0.0800, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD120R, 0.0260 X0.0800*%
G04  D121 : "Rectangle X84.0mil Y19.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0840, DimY=0.0190, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD121R, 0.0840 X0.0190*%
G04  D122 : "Rectangle X84.0mil Y30.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0840, DimY=0.0300, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD122R, 0.0840 X0.0300*%
G04  D123 : "Rectangle X30.0mil Y84.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0300, DimY=0.0840, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD123R, 0.0300 X0.0840*%
G04  D124 : "Rectangle X86.6mil Y51.2mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0866, DimY=0.0512, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD124R, 0.0866 X0.0512*%
G04  D125 : "Rectangle X51.2mil Y86.6mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0512, DimY=0.0866, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD125R, 0.0512 X0.0866*%
G04  D126 : "Rectangle X90.6mil Y55.2mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0906, DimY=0.0552, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD126R, 0.0906 X0.0552*%
G04  D127 : "Rectangle X55.2mil Y90.6mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0552, DimY=0.0906, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD127R, 0.0552 X0.0906*%
G04  D128 : "Rectangle X98.4mil Y98.4mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Square: Side=0.0984, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000*
%ADD128R, 0.0984 X0.0984*%
G04  D129 : "Ellipse X22.0mil Y22.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0220*
%ADD129C, 0.0220*%
G04  D130 : "Ellipse X30.0mil Y30.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0300*
%ADD130C, 0.0300*%
G04  D131 : "Ellipse X34.0mil Y34.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0340*
%ADD131C, 0.0340*%
G04  D132 : "Ellipse X44.0mil Y44.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0440*
%ADD132C, 0.0440*%
G04*
%FSLAX44Y44*%
%SFA1B1*%
%OFA0.0000B0.0000*%
G04*
G70*
G90*
G01*
D2*
%LNBoard*%
D17*
X24900Y85900*
X25500Y86500D1*
X147300Y56250D2*
X147900Y56850D1*
X148550Y60880D2*
X148453Y60887D1*
X148358Y60908*
X148267Y60944*
X148183Y60992*
X148107Y61053*
X148041Y61124*
X147987Y61205*
X147944Y61292*
X147916Y61385*
X147901Y61481*
Y61578*
X147916Y61674*
X147944Y61767*
X147987Y61855*
X148041Y61935*
X148107Y62006*
X148183Y62067*
X148267Y62115*
X148358Y62151*
X148453Y62172*
X148550Y62180*
X147900Y61570D2*
Y61500D1*
X149360Y70430D2*
X149270Y70454D1*
X149204Y70520*
X149180Y70610*
X149204Y70700*
X149270Y70765*
X149360Y70790*
X149180Y70620D2*
Y70590D1*
X147300Y86500D2*
X147900Y85900D1*
X150690Y57630D2*
X150290Y57230D1*
Y60880D2*
X150690Y60480D1*
X152400Y62180D2*
X152800Y62580D1*
X152400Y70790D2*
X152800Y71190D1*
X152400Y70430D2*
X152800Y70030D1*
X152400Y82580D2*
X152800Y82180D1*
X147900Y57230D2*
Y56850D1*
X150690Y60480D2*
Y57630D1*
X152800Y70030D2*
Y62580D1*
X24900Y60500D2*
Y85900D1*
X147900Y82580D2*
Y85900D1*
X152800Y71190D2*
Y82180D1*
X147900Y57230D2*
X150290D1*
X148550Y62180D2*
X152400D1*
X148550Y60880D2*
X150290D1*
X149360Y70790D2*
X152400D1*
X149360Y70430D2*
X152400D1*
X147900Y82580D2*
X152400D1*
X24900Y60500D2*
X29150Y56250D1*
X147300*
X25500Y86500D2*
X147300D1*
%LNBot Paste*%
D2*
D12*
X45073Y53317*
X45586D1*
X45814Y53659D2*
Y53060D1*
X46070*
X46156Y53089*
X46184Y53117*
X46213Y53174*
Y53260*
X46184Y53317*
X46156Y53345*
X46070Y53374*
X46156Y53402*
X46184Y53431*
X46213Y53488*
Y53545*
X46184Y53602*
X46156Y53630*
X46070Y53659*
X45814*
Y53374D2*
X46070D1*
X46554Y53659D2*
X46498Y53630D1*
X46441Y53573*
X46412Y53516*
X46384Y53431*
Y53288*
X46412Y53203*
X46441Y53146*
X46498Y53089*
X46554Y53060*
X46668*
X46725Y53089*
X46782Y53146*
X46811Y53203*
X46839Y53288*
Y53431*
X46811Y53516*
X46782Y53573*
X46725Y53630*
X46668Y53659*
X46554*
X47153D2*
Y53060D1*
X46953Y53659D2*
X47352D1*
X47608D2*
Y53060D1*
X47409Y53659D2*
X47808D1*
X48092D2*
X48036Y53630D1*
X47979Y53573*
X47950Y53516*
X47922Y53431*
Y53288*
X47950Y53203*
X47979Y53146*
X48036Y53089*
X48092Y53060*
X48206*
X48263Y53089*
X48320Y53146*
X48349Y53203*
X48377Y53288*
Y53431*
X48349Y53516*
X48320Y53573*
X48263Y53630*
X48206Y53659*
X48092*
X49032Y53060D2*
Y53659D1*
X48805Y53060*
X48577Y53659*
Y53060*
X50001Y53573D2*
X49944Y53630D1*
X49858Y53659*
X49744*
X49659Y53630*
X49602Y53573*
Y53516*
X49630Y53459*
X49659Y53431*
X49716Y53402*
X49887Y53345*
X49944Y53317*
X49972Y53288*
X50001Y53231*
Y53146*
X49944Y53089*
X49858Y53060*
X49744*
X49659Y53089*
X49602Y53146*
X50314Y53659D2*
Y53060D1*
X50115Y53659D2*
X50513D1*
X51026D2*
X50656D1*
Y53060*
X51026*
X50656Y53374D2*
X50884D1*
X51596Y53659D2*
Y53060D1*
X51197Y53659*
Y53060*
X52222Y53516D2*
X52194Y53573D1*
X52137Y53630*
X52080Y53659*
X51966*
X51909Y53630*
X51852Y53573*
X51824Y53516*
X51795Y53431*
Y53288*
X51824Y53203*
X51852Y53146*
X51909Y53089*
X51966Y53060*
X52080*
X52137Y53089*
X52194Y53146*
X52222Y53203*
X52422Y53659D2*
Y53060D1*
X52650Y53659D2*
Y53060D1*
X52991*
X53504Y53659D2*
Y53060D1*
X53903Y53659D2*
Y53060D1*
X53504Y53374D2*
X53903D1*
X54501Y53060D2*
X54273Y53659D1*
X54045Y53060*
X54131Y53260D2*
X54415D1*
X54558Y53659D2*
X54786Y53060D1*
X55013Y53659*
X55526D2*
X55156D1*
Y53060*
X55526*
X55156Y53374D2*
X55384D1*
X56181Y53659D2*
Y53060D1*
X55982Y53659D2*
X56381D1*
X56665D2*
X56608Y53630D1*
X56551Y53573*
X56523Y53516*
X56495Y53431*
Y53288*
X56523Y53203*
X56551Y53146*
X56608Y53089*
X56665Y53060*
X56779*
X56836Y53089*
X56893Y53146*
X56922Y53203*
X56950Y53288*
Y53431*
X56922Y53516*
X56893Y53573*
X56836Y53630*
X56779Y53659*
X56665*
X57520D2*
Y53060D1*
X57776*
X57862Y53089*
X57890Y53117*
X57919Y53174*
Y53260*
X57890Y53317*
X57862Y53345*
X57776Y53374*
X57862Y53402*
X57890Y53431*
X57919Y53488*
Y53545*
X57890Y53602*
X57862Y53630*
X57776Y53659*
X57520*
Y53374D2*
X57776D1*
X58488Y53659D2*
X58118D1*
Y53060*
X58488*
X58118Y53374D2*
X58346D1*
X59485Y53060D2*
Y53659D1*
X59257Y53060*
X59029Y53659*
Y53060*
X59713Y53659D2*
Y53060D1*
X59941Y53374D2*
X60197D1*
X60283Y53402*
X60311Y53431*
X60340Y53488*
Y53545*
X60311Y53602*
X60283Y53630*
X60197Y53659*
X59941*
Y53060*
X60140Y53374D2*
X60340Y53060D1*
X60539Y53374D2*
X60795D1*
X60881Y53402*
X60909Y53431*
X60938Y53488*
Y53545*
X60909Y53602*
X60881Y53630*
X60795Y53659*
X60539*
Y53060*
X60738Y53374D2*
X60938Y53060D1*
X61279Y53659D2*
X61222Y53630D1*
X61165Y53573*
X61137Y53516*
X61109Y53431*
Y53288*
X61137Y53203*
X61165Y53146*
X61222Y53089*
X61279Y53060*
X61393*
X61450Y53089*
X61507Y53146*
X61536Y53203*
X61564Y53288*
Y53431*
X61536Y53516*
X61507Y53573*
X61450Y53630*
X61393Y53659*
X61279*
X61764Y53374D2*
X62020D1*
X62105Y53402*
X62134Y53431*
X62162Y53488*
Y53545*
X62134Y53602*
X62105Y53630*
X62020Y53659*
X61764*
Y53060*
X61963Y53374D2*
X62162Y53060D1*
X62732Y53659D2*
X62362D1*
Y53060*
X62732*
X62362Y53374D2*
X62590D1*
X62903Y53659D2*
Y53060D1*
X63102*
X63188Y53089*
X63245Y53146*
X63273Y53203*
X63302Y53288*
Y53431*
X63273Y53516*
X63245Y53573*
X63188Y53630*
X63102Y53659*
X62903*
D2*
D101*
X85841Y64723D3*
Y65523D3*
X85436Y76732D3*
Y77532D3*
X85852Y79220D3*
Y80020D3*
X88286Y76782D3*
Y77582D3*
D102*
X88292Y81930D3*
X89092D3*
D101*
X94736Y76732D3*
Y77532D3*
X95079Y79297D3*
Y80097D3*
X96614Y67362D3*
Y66562D3*
D102*
X97552Y81906D3*
X98352D3*
D101*
X108543Y82716D3*
Y83516D3*
D75*
X111644Y73700D3*
X112244D3*
X115678Y72519D3*
X115078D3*
D76*
X114750Y76250D3*
Y75650D3*
D75*
X119300Y72677D3*
X118700D3*
D76*
X119133Y76683D3*
Y77283D3*
D101*
X84571Y69966D3*
Y70766D3*
X85801Y66927D3*
Y66127D3*
X84935Y66140D3*
Y66940D3*
X85852Y81424D3*
Y80624D3*
X89271Y69966D3*
Y70766D3*
X89496Y66145D3*
Y66945D3*
X88332Y80558D3*
Y79758D3*
X92021Y70016D3*
Y70816D3*
X92007Y67440D3*
Y66640D3*
X92078Y81976D3*
Y81176D3*
X92087Y79770D3*
Y80570D3*
X90504Y81441D3*
Y80641D3*
X93871Y69966D3*
Y70766D3*
X94971Y66946D3*
Y66146D3*
X94131D3*
Y66946D3*
X95052Y81486D3*
Y80686D3*
X96653Y69966D3*
Y70766D3*
X98421Y70016D3*
Y70816D3*
X96641Y65173D3*
Y65973D3*
X97562Y80513D3*
Y79713D3*
X96722D3*
Y80513D3*
X97519Y76732D3*
Y77532D3*
X101226Y65257D3*
Y66057D3*
X99641Y64684D3*
Y65484D3*
X99631Y66914D3*
Y66114D3*
X101235Y79785D3*
Y80585D3*
X99639Y81441D3*
Y80641D3*
X101225Y82015D3*
Y81215D3*
D102*
X109094Y59960D3*
X109894D3*
D101*
X112047Y82677D3*
Y83477D3*
D75*
X111650Y74332D3*
X112250D3*
D102*
X115472Y80314D3*
X116272D3*
D101*
X116062Y82677D3*
Y83477D3*
D75*
X114636Y79094D3*
X115236D3*
X114636Y79685D3*
X115236D3*
D76*
X116181Y79655D3*
Y79055D3*
X117519Y74478D3*
Y75078D3*
X121820Y77570D3*
Y76970D3*
D101*
X130944Y64330D3*
Y65130D3*
X130669Y81060D3*
Y81860D3*
X131420Y78172D3*
Y78972D3*
D76*
X130787Y84337D3*
Y83737D3*
D101*
X132913Y78976D3*
Y78176D3*
X134055Y77755D3*
Y76955D3*
D41*
X144700Y84250D3*
D76*
X117519Y73828D3*
Y73228D3*
D41*
X36250Y58250D3*
D102*
X84975Y65471D3*
X84175D3*
X84975Y64762D3*
X84175D3*
X76327Y79800D3*
X75527D3*
X94141Y65483D3*
X93341D3*
D101*
X90441Y64723D3*
Y65523D3*
D102*
X89614Y65471D3*
X88814D3*
D101*
X90512Y79258D3*
Y80058D3*
D102*
X92905Y81936D3*
X93705D3*
D101*
X101220Y67440D3*
Y66640D3*
X101299Y70006D3*
Y70806D3*
X99646Y79258D3*
Y80058D3*
D102*
X102115Y81985D3*
X102915D3*
X115060Y61110D3*
X115860D3*
X114260Y61850D3*
X115060D3*
D75*
X116021Y68443D3*
X115421D3*
D76*
X117322Y79655D3*
Y79055D3*
D102*
X128858Y63661D3*
X128058D3*
X129685Y64370D3*
X128885D3*
X129685Y65039D3*
X128885D3*
X128897Y67125D3*
X129697D3*
X131574Y67637D3*
X130774D3*
D75*
X122961Y76852D3*
X122361D3*
X122961Y77443D3*
X122361D3*
D41*
X26650Y83500D3*
D101*
X87421Y70016D3*
Y70816D3*
X94921Y64753D3*
Y65553D3*
D102*
X94141Y64753D3*
X93341D3*
D101*
X92016Y65257D3*
Y66057D3*
X90433Y66929D3*
Y66129D3*
D102*
X89614Y64762D3*
X88814D3*
D101*
X87416Y65274D3*
Y66074D3*
Y67479D3*
Y66679D3*
X93023Y80553D3*
Y79753D3*
X87426Y81976D3*
Y81176D3*
Y79771D3*
Y80571D3*
D102*
X88292Y81221D3*
X89092D3*
D101*
X90136Y76732D3*
Y77532D3*
X92886Y76782D3*
Y77582D3*
D102*
X92905Y81228D3*
X93705D3*
D101*
X96772Y81906D3*
Y81106D3*
X98791Y66114D3*
Y66914D3*
X107519Y82716D3*
Y83516D3*
X102075Y80585D3*
Y79785D3*
X99286Y76782D3*
Y77582D3*
X102164Y76771D3*
Y77571D3*
X105590Y76968D3*
Y77768D3*
D102*
X102115Y81255D3*
X102915D3*
D101*
X104566Y83582D3*
Y84382D3*
D74*
X106066Y83982D3*
X105196Y83582D3*
Y84382D3*
D102*
X120349Y60090D3*
X121149D3*
X115060Y60027D3*
X115860D3*
D75*
X116033Y69055D3*
X115433D3*
D76*
X114370Y71801D3*
Y72401D3*
D75*
X119891Y71771D3*
X119291D3*
D76*
X114870Y68394D3*
Y68994D3*
D101*
X114015Y82677D3*
Y83477D3*
D76*
X116732Y74478D3*
Y75078D3*
X114161Y79476D3*
Y78876D3*
D75*
X120050Y75700D3*
X119450D3*
D76*
X113570Y79476D3*
Y78876D3*
X116732Y79655D3*
Y79055D3*
D75*
X111368Y77874D3*
X111968D3*
D102*
X129685Y65748D3*
X128885D3*
X129685Y66456D3*
X128885D3*
X131574Y68307D3*
X130774D3*
D76*
X132401Y65777D3*
Y66377D3*
X131732Y65777D3*
Y66377D3*
D101*
X132165Y78976D3*
Y78176D3*
D99*
X129803Y79094D3*
X128553D3*
D100*
X129881Y80903D3*
Y82153D3*
D75*
X132760Y81500D3*
X132160D3*
D101*
X144133Y71850D3*
Y71050D3*
D100*
X134921Y77755D3*
Y76505D3*
D76*
X116732Y73828D3*
Y73228D3*
D102*
X98751Y65444D3*
X97951D3*
X73227Y73450D3*
X74027D3*
X108779Y62125D3*
X109579D3*
X107992Y61377D3*
X108792D3*
X119921Y61929D3*
X120721D3*
X120354Y61141D3*
X121154D3*
X132480Y67598D3*
X133280D3*
D75*
X122596Y74033D3*
X121996D3*
X122596Y73403D3*
X121996D3*
D102*
X109370Y84763D3*
X108570D3*
X98751Y64714D3*
X97951D3*
X97552Y81176D3*
X98352D3*
X132480Y68267D3*
X133280D3*
D119*
X110354Y77051D3*
Y77551D3*
Y78051D3*
Y78551D3*
Y79051D3*
Y80051D3*
Y80551D3*
X106554Y77051D3*
Y77551D3*
Y78051D3*
Y78551D3*
Y79051D3*
Y80051D3*
Y80551D3*
X110354Y79551D3*
X106554D3*
D64*
X62283Y59763D3*
Y62519D3*
D02M02*
