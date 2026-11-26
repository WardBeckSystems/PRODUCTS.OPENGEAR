G04*
G04  File:            M6204A-ISS3.BST, Thu Nov 26 14:18:04 2009*
G04  Source:          P-CAD 2002 PCB, Version 17.01.22, (H:\OPEN GEAR\M62XX\M6204\PCB\M6204A-iss3.pcb)*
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
G04                   Mirror Image*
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
%INM6204A-ISS3.BST*%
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
G04  D11 : "Ellipse X1.0mil Y1.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0010*
%ADD11C, 0.0010*%
G04  D12 : "Ellipse X11.0mil Y11.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0110*
%ADD12C, 0.0110*%
G04  D13 : "Ellipse X12.0mil Y12.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0120*
%ADD13C, 0.0120*%
G04  D14 : "Ellipse X12.8mil Y12.8mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0128*
%ADD14C, 0.0128*%
G04  D15 : "Ellipse X14.0mil Y14.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0140*
%ADD15C, 0.0140*%
G04  D16 : "Ellipse X15.0mil Y15.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0150*
%ADD16C, 0.0150*%
G04  D17 : "Ellipse X16.0mil Y16.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0160*
%ADD17C, 0.0160*%
G04  D18 : "Ellipse X2.0mil Y2.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0020*
%ADD18C, 0.0020*%
G04  D19 : "Ellipse X2.4mil Y2.4mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0024*
%ADD19C, 0.0024*%
G04  D20 : "Ellipse X20.0mil Y20.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0200*
%ADD20C, 0.0200*%
G04  D21 : "Ellipse X22.0mil Y22.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0220*
%ADD21C, 0.0220*%
G04  D22 : "Ellipse X24.0mil Y24.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0240*
%ADD22C, 0.0240*%
G04  D23 : "Ellipse X25.0mil Y25.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0250*
%ADD23C, 0.0250*%
G04  D24 : "Ellipse X28.8mil Y28.8mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0288*
%ADD24C, 0.0288*%
G04  D25 : "Ellipse X3.1mil Y3.1mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0031*
%ADD25C, 0.0031*%
G04  D26 : "Ellipse X30.0mil Y30.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0300*
%ADD26C, 0.0300*%
G04  D27 : "Ellipse X40.0mil Y40.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0400*
%ADD27C, 0.0400*%
G04  D28 : "Ellipse X5.0mil Y5.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0050*
%ADD28C, 0.0050*%
G04  D29 : "Ellipse X50.0mil Y50.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0500*
%ADD29C, 0.0500*%
G04  D30 : "Ellipse X6.0mil Y6.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0060*
%ADD30C, 0.0060*%
G04  D31 : "Ellipse X60.0mil Y60.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0600*
%ADD31C, 0.0600*%
G04  D32 : "Ellipse X7.0mil Y7.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0070*
%ADD32C, 0.0070*%
G04  D33 : "Ellipse X8.0mil Y8.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0080*
%ADD33C, 0.0080*%
G04  D34 : "Ellipse X8.0mil Y8.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0080*
%ADD34C, 0.0080*%
G04  D35 : "Ellipse X100.0mil Y100.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.1000*
%ADD35C, 0.1000*%
G04  D36 : "Ellipse X102.0mil Y102.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.1020*
%ADD36C, 0.1020*%
G04  D37 : "Ellipse X114.0mil Y114.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.1140*
%ADD37C, 0.1140*%
G04  D38 : "Ellipse X125.0mil Y125.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.1250*
%ADD38C, 0.1250*%
G04  D39 : "Ellipse X129.0mil Y129.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.1290*
%ADD39C, 0.1290*%
G04  D40 : "Ellipse X19.3mil Y19.3mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0193*
%ADD40C, 0.0193*%
G04  D41 : "Ellipse X19.7mil Y19.7mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0197*
%ADD41C, 0.0197*%
G04  D42 : "Ellipse X23.3mil Y23.3mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0233*
%ADD42C, 0.0233*%
G04  D43 : "Ellipse X23.7mil Y23.7mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0237*
%ADD43C, 0.0237*%
G04  D44 : "Ellipse X40.0mil Y40.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0400*
%ADD44C, 0.0400*%
G04  D45 : "Ellipse X44.0mil Y44.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0440*
%ADD45C, 0.0440*%
G04  D46 : "Ellipse X50.0mil Y50.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0500*
%ADD46C, 0.0500*%
G04  D47 : "Ellipse X50.0mil Y60.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Irregular Polygon: DimX=0.0500, DimY=0.0600, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%AMIRREGPOLYD47*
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
%ADD47IRREGPOLYD47, 0.0*%
G04  D48 : "Ellipse X54.0mil Y54.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0540*
%ADD48C, 0.0540*%
G04  D49 : "Ellipse X54.0mil Y64.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Irregular Polygon: DimX=0.0540, DimY=0.0640, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%AMIRREGPOLYD49*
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
%ADD49IRREGPOLYD49, 0.0*%
G04  D50 : "Ellipse X60.0mil Y60.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0600*
%ADD50C, 0.0600*%
G04  D51 : "Ellipse X64.0mil Y64.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0640*
%ADD51C, 0.0640*%
G04  D52 : "Ellipse X68.0mil Y68.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0680*
%ADD52C, 0.0680*%
G04  D53 : "Ellipse X70.0mil Y70.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0700*
%ADD53C, 0.0700*%
G04  D54 : "Ellipse X80.0mil Y80.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0800*
%ADD54C, 0.0800*%
G04  D55 : "Ellipse X84.0mil Y84.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0840*
%ADD55C, 0.0840*%
G04  D56 : "Mounting Hole X110.0mil Y110.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Mounting Hole: Diameter=0.1100, Rotation=0.0, LineWidth=0.0050 *
%ADD56MTHOLE, 0.1100 X0.0900 X0.0050 X0.0*%
G04  D57 : "Mounting Hole X64.0mil Y64.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Mounting Hole: Diameter=0.0640, Rotation=0.0, LineWidth=0.0050 *
%ADD57MTHOLE, 0.0640 X0.0440 X0.0050 X0.0*%
G04  D58 : "Mounting Hole X98.0mil Y98.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Mounting Hole: Diameter=0.0980, Rotation=0.0, LineWidth=0.0050 *
%ADD58MTHOLE, 0.0980 X0.0780 X0.0050 X0.0*%
G04  D59 : "Rounded Rectangle X128.0mil Y23.5mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.1280, DimY=0.0235, CornerRad=0.0059, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD59ROUNDRECTNOHOLE, 0.1280 X0.0235 X0.0 X0.0118 X-0.0581 X-0.0059 X-0.0581 X0.0059*%
G04  D60 : "Rounded Rectangle X13.8mil Y21.7mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0138, DimY=0.0217, CornerRad=0.0034, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD60ROUNDRECTNOHOLE, 0.0138 X0.0217 X0.0 X0.0069 X-0.0034 X-0.0074 X-0.0034 X0.0074*%
G04  D61 : "Rounded Rectangle X21.7mil Y13.8mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0217, DimY=0.0138, CornerRad=0.0034, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD61ROUNDRECTNOHOLE, 0.0217 X0.0138 X0.0 X0.0069 X-0.0074 X-0.0034 X-0.0074 X0.0034*%
G04  D62 : "Rounded Rectangle X132.0mil Y27.5mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.1320, DimY=0.0275, CornerRad=0.0069, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD62ROUNDRECTNOHOLE, 0.1320 X0.0275 X0.0 X0.0138 X-0.0591 X-0.0069 X-0.0591 X0.0069*%
G04  D63 : "Rounded Rectangle X158.0mil Y23.5mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.1580, DimY=0.0235, CornerRad=0.0059, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD63ROUNDRECTNOHOLE, 0.1580 X0.0235 X0.0 X0.0118 X-0.0731 X-0.0059 X-0.0731 X0.0059*%
G04  D64 : "Rounded Rectangle X162.0mil Y27.5mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.1620, DimY=0.0275, CornerRad=0.0069, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD64ROUNDRECTNOHOLE, 0.1620 X0.0275 X0.0 X0.0138 X-0.0741 X-0.0069 X-0.0741 X0.0069*%
G04  D65 : "Rounded Rectangle X17.8mil Y25.7mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0178, DimY=0.0257, CornerRad=0.0044, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD65ROUNDRECTNOHOLE, 0.0178 X0.0257 X0.0 X0.0089 X-0.0044 X-0.0084 X-0.0044 X0.0084*%
G04  D66 : "Rounded Rectangle X25.7mil Y17.8mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0257, DimY=0.0178, CornerRad=0.0044, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD66ROUNDRECTNOHOLE, 0.0257 X0.0178 X0.0 X0.0089 X-0.0084 X-0.0044 X-0.0084 X0.0044*%
G04  D67 : "Rounded Rectangle X40.0mil Y72.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0400, DimY=0.0720, CornerRad=0.0100, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD67ROUNDRECTNOHOLE, 0.0400 X0.0720 X0.0 X0.0200 X-0.0100 X-0.0260 X-0.0100 X0.0260*%
G04  D68 : "Rounded Rectangle X44.0mil Y76.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0440, DimY=0.0760, CornerRad=0.0110, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD68ROUNDRECTNOHOLE, 0.0440 X0.0760 X0.0 X0.0220 X-0.0110 X-0.0270 X-0.0110 X0.0270*%
G04  D69 : "Rounded Rectangle X50.0mil Y12.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0500, DimY=0.0120, CornerRad=0.0030, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD69ROUNDRECTNOHOLE, 0.0500 X0.0120 X0.0 X0.0060 X-0.0220 X-0.0030 X-0.0220 X0.0030*%
G04  D70 : "Rounded Rectangle X54.0mil Y16.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0540, DimY=0.0160, CornerRad=0.0040, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD70ROUNDRECTNOHOLE, 0.0540 X0.0160 X0.0 X0.0080 X-0.0230 X-0.0040 X-0.0230 X0.0040*%
G04  D71 : "Rounded Rectangle X66.9mil Y13.8mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0669, DimY=0.0138, CornerRad=0.0034, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD71ROUNDRECTNOHOLE, 0.0669 X0.0138 X0.0 X0.0069 X-0.0300 X-0.0034 X-0.0300 X0.0034*%
G04  D72 : "Rounded Rectangle X70.0mil Y16.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0700, DimY=0.0160, CornerRad=0.0040, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD72ROUNDRECTNOHOLE, 0.0700 X0.0160 X0.0 X0.0080 X-0.0310 X-0.0040 X-0.0310 X0.0040*%
G04  D73 : "Rounded Rectangle X70.0mil Y18.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0700, DimY=0.0180, CornerRad=0.0045, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD73ROUNDRECTNOHOLE, 0.0700 X0.0180 X0.0 X0.0090 X-0.0305 X-0.0045 X-0.0305 X0.0045*%
G04  D74 : "Rounded Rectangle X18.0mil Y70.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0180, DimY=0.0700, CornerRad=0.0045, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD74ROUNDRECTNOHOLE, 0.0180 X0.0700 X0.0 X0.0090 X-0.0045 X-0.0305 X-0.0045 X0.0305*%
G04  D75 : "Rounded Rectangle X70.9mil Y17.8mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0709, DimY=0.0178, CornerRad=0.0044, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD75ROUNDRECTNOHOLE, 0.0709 X0.0178 X0.0 X0.0089 X-0.0310 X-0.0044 X-0.0310 X0.0044*%
G04  D76 : "Rounded Rectangle X74.0mil Y20.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0740, DimY=0.0200, CornerRad=0.0050, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD76ROUNDRECTNOHOLE, 0.0740 X0.0200 X0.0 X0.0100 X-0.0320 X-0.0050 X-0.0320 X0.0050*%
G04  D77 : "Rounded Rectangle X74.0mil Y22.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0740, DimY=0.0220, CornerRad=0.0055, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD77ROUNDRECTNOHOLE, 0.0740 X0.0220 X0.0 X0.0110 X-0.0315 X-0.0055 X-0.0315 X0.0055*%
G04  D78 : "Rounded Rectangle X22.0mil Y74.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0220, DimY=0.0740, CornerRad=0.0055, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD78ROUNDRECTNOHOLE, 0.0220 X0.0740 X0.0 X0.0110 X-0.0055 X-0.0315 X-0.0055 X0.0315*%
G04  D79 : "Rounded Rectangle X75.0mil Y15.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0750, DimY=0.0150, CornerRad=0.0037, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD79ROUNDRECTNOHOLE, 0.0750 X0.0150 X0.0 X0.0075 X-0.0338 X-0.0037 X-0.0338 X0.0037*%
G04  D80 : "Rounded Rectangle X79.0mil Y19.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0790, DimY=0.0190, CornerRad=0.0047, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD80ROUNDRECTNOHOLE, 0.0790 X0.0190 X0.0 X0.0095 X-0.0348 X-0.0047 X-0.0348 X0.0047*%
G04  D81 : "Rounded Rectangle X80.0mil Y26.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0800, DimY=0.0260, CornerRad=0.0065, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD81ROUNDRECTNOHOLE, 0.0800 X0.0260 X0.0 X0.0130 X-0.0335 X-0.0065 X-0.0335 X0.0065*%
G04  D82 : "Rounded Rectangle X26.0mil Y80.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0260, DimY=0.0800, CornerRad=0.0065, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD82ROUNDRECTNOHOLE, 0.0260 X0.0800 X0.0 X0.0130 X-0.0065 X-0.0335 X-0.0065 X0.0335*%
G04  D83 : "Rounded Rectangle X84.0mil Y30.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0840, DimY=0.0300, CornerRad=0.0075, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD83ROUNDRECTNOHOLE, 0.0840 X0.0300 X0.0 X0.0150 X-0.0345 X-0.0075 X-0.0345 X0.0075*%
G04  D84 : "Rounded Rectangle X30.0mil Y84.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0300, DimY=0.0840, CornerRad=0.0075, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD84ROUNDRECTNOHOLE, 0.0300 X0.0840 X0.0 X0.0150 X-0.0075 X-0.0345 X-0.0075 X0.0345*%
G04  D85 : "Rectangle X48.1mil Y100.1mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0481, DimY=0.1001, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD85R, 0.0481 X0.1001*%
G04  D86 : "Rectangle X102.4mil Y102.4mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Square: Side=0.1024, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000*
%ADD86R, 0.1024 X0.1024*%
G04  D87 : "Rectangle X106.3mil Y106.3mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Square: Side=0.1063, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000*
%ADD87R, 0.1063 X0.1063*%
G04  D88 : "Rectangle X110.3mil Y110.3mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Square: Side=0.1103, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000*
%ADD88R, 0.1103 X0.1103*%
G04  D89 : "Rectangle X50.0mil Y126.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0500, DimY=0.1260, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD89R, 0.0500 X0.1260*%
G04  D90 : "Rectangle X54.0mil Y130.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0540, DimY=0.1300, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD90R, 0.0540 X0.1300*%
G04  D91 : "Rectangle X175.0mil Y24.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.1750, DimY=0.0240, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD91R, 0.1750 X0.0240*%
G04  D92 : "Rectangle X179.0mil Y28.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.1790, DimY=0.0280, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD92R, 0.1790 X0.0280*%
G04  D93 : "Rectangle X55.0mil Y180.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0550, DimY=0.1800, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD93R, 0.0550 X0.1800*%
G04  D94 : "Rectangle X59.0mil Y184.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0590, DimY=0.1840, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD94R, 0.0590 X0.1840*%
G04  D95 : "Rectangle X32.0mil Y32.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Square: Side=0.0320, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000*
%ADD95R, 0.0320 X0.0320*%
G04  D96 : "Rectangle X35.0mil Y40.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0350, DimY=0.0400, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD96R, 0.0350 X0.0400*%
G04  D97 : "Rectangle X40.0mil Y35.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0400, DimY=0.0350, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD97R, 0.0400 X0.0350*%
G04  D98 : "Rectangle X36.0mil Y36.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Square: Side=0.0360, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000*
%ADD98R, 0.0360 X0.0360*%
G04  D99 : "Rectangle X39.0mil Y44.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0390, DimY=0.0440, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD99R, 0.0390 X0.0440*%
G04  D100 : "Rectangle X44.0mil Y39.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0440, DimY=0.0390, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD100R, 0.0440 X0.0390*%
G04  D101 : "Rectangle X39.4mil Y3.9mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0394, DimY=0.0039, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD101R, 0.0394 X0.0039*%
G04  D102 : "Rectangle X43.3mil Y47.2mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0433, DimY=0.0472, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD102R, 0.0433 X0.0472*%
G04  D103 : "Rectangle X47.2mil Y43.3mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0472, DimY=0.0433, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD103R, 0.0472 X0.0433*%
G04  D104 : "Rectangle X43.4mil Y7.9mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0434, DimY=0.0079, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD104R, 0.0434 X0.0079*%
G04  D105 : "Rectangle X50.0mil Y44.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0500, DimY=0.0440, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD105R, 0.0500 X0.0440*%
G04  D106 : "Rectangle X55.0mil Y45.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0550, DimY=0.0450, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD106R, 0.0550 X0.0450*%
G04  D107 : "Rectangle X47.3mil Y51.2mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0473, DimY=0.0512, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD107R, 0.0473 X0.0512*%
G04  D108 : "Rectangle X51.2mil Y47.3mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0512, DimY=0.0473, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD108R, 0.0512 X0.0473*%
G04  D109 : "Rectangle X54.0mil Y48.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0540, DimY=0.0480, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD109R, 0.0540 X0.0480*%
G04  D110 : "Rectangle X59.0mil Y49.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0590, DimY=0.0490, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD110R, 0.0590 X0.0490*%
G04  D111 : "Rectangle X50.0mil Y60.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0500, DimY=0.0600, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD111R, 0.0500 X0.0600*%
G04  D112 : "Rectangle X60.0mil Y50.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0600, DimY=0.0500, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD112R, 0.0600 X0.0500*%
G04  D113 : "Rectangle X52.0mil Y40.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0520, DimY=0.0400, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD113R, 0.0520 X0.0400*%
G04  D114 : "Rectangle X40.0mil Y52.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0400, DimY=0.0520, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD114R, 0.0400 X0.0520*%
G04  D115 : "Rectangle X25.6mil Y53.1mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0256, DimY=0.0531, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD115R, 0.0256 X0.0531*%
G04  D116 : "Rectangle X54.0mil Y64.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0540, DimY=0.0640, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD116R, 0.0540 X0.0640*%
G04  D117 : "Rectangle X64.0mil Y54.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0640, DimY=0.0540, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD117R, 0.0640 X0.0540*%
G04  D118 : "Rectangle X56.0mil Y44.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0560, DimY=0.0440, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD118R, 0.0560 X0.0440*%
G04  D119 : "Rectangle X44.0mil Y56.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0440, DimY=0.0560, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD119R, 0.0440 X0.0560*%
G04  D120 : "Rectangle X29.6mil Y57.1mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0296, DimY=0.0571, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD120R, 0.0296 X0.0571*%
G04  D121 : "Rectangle X64.0mil Y64.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Square: Side=0.0640, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000*
%ADD121R, 0.0640 X0.0640*%
G04  D122 : "Rectangle X68.0mil Y68.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Square: Side=0.0680, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000*
%ADD122R, 0.0680 X0.0680*%
G04  D123 : "Rectangle X70.0mil Y90.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0700, DimY=0.0900, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD123R, 0.0700 X0.0900*%
G04  D124 : "Rectangle X70.9mil Y157.5mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0709, DimY=0.1575, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD124R, 0.0709 X0.1575*%
G04  D125 : "Rectangle X78.7mil Y70.9mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0787, DimY=0.0709, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD125R, 0.0787 X0.0709*%
G04  D126 : "Rectangle X74.0mil Y94.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0740, DimY=0.0940, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD126R, 0.0740 X0.0940*%
G04  D127 : "Rectangle X74.9mil Y161.5mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0749, DimY=0.1615, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD127R, 0.0749 X0.1615*%
G04  D128 : "Rectangle X82.7mil Y74.9mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0827, DimY=0.0749, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD128R, 0.0827 X0.0749*%
G04  D129 : "Rectangle X86.6mil Y51.2mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0866, DimY=0.0512, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD129R, 0.0866 X0.0512*%
G04  D130 : "Rectangle X51.2mil Y86.6mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0512, DimY=0.0866, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD130R, 0.0512 X0.0866*%
G04  D131 : "Rectangle X90.0mil Y110.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0900, DimY=0.1100, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD131R, 0.0900 X0.1100*%
G04  D132 : "Rectangle X90.6mil Y55.2mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0906, DimY=0.0552, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD132R, 0.0906 X0.0552*%
G04  D133 : "Rectangle X55.2mil Y90.6mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0552, DimY=0.0906, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD133R, 0.0552 X0.0906*%
G04  D134 : "Rectangle X94.0mil Y114.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0940, DimY=0.1140, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD134R, 0.0940 X0.1140*%
G04  D135 : "Rectangle X44.1mil Y96.1mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0441, DimY=0.0961, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD135R, 0.0441 X0.0961*%
G04  D136 : "Rectangle X98.4mil Y98.4mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Square: Side=0.0984, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000*
%ADD136R, 0.0984 X0.0984*%
G04  D137 : "Ellipse X22.0mil Y22.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0220*
%ADD137C, 0.0220*%
G04  D138 : "Ellipse X30.0mil Y30.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0300*
%ADD138C, 0.0300*%
G04  D139 : "Ellipse X34.0mil Y34.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0340*
%ADD139C, 0.0340*%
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
D18*
X149930Y85900*
X149330Y86500D1*
X27530Y56250D2*
X26930Y56850D1*
X26280Y60900D2*
X26375Y60907D1*
X26469Y60928*
X26558Y60963*
X26640Y61011*
X26715Y61070*
X26780Y61140*
X26834Y61220*
X26876Y61306*
X26904Y61397*
X26918Y61492*
Y61587*
X26904Y61682*
X26876Y61773*
X26834Y61860*
X26780Y61939*
X26715Y62009*
X26640Y62068*
X26558Y62116*
X26469Y62151*
X26375Y62172*
X26280Y62180*
X26920Y61570D2*
Y61500D1*
X25470Y70450D2*
X25555Y70472D1*
X25617Y70535*
X25640Y70620*
X25617Y70705*
X25555Y70767*
X25470Y70790*
X25650Y70620D2*
Y70590D1*
X27530Y86500D2*
X26930Y85900D1*
X24140Y57630D2*
X24540Y57230D1*
X24560Y60900D2*
X24140Y60480D1*
X22430Y62180D2*
X22030Y62580D1*
X22430Y70790D2*
X22030Y71190D1*
X22430Y70450D2*
X22030Y70050D1*
X22430Y82580D2*
X22030Y82180D1*
X26930Y57230D2*
Y56850D1*
X24140Y60480D2*
Y57630D1*
X22030Y70030D2*
Y62580D1*
X149930Y60500D2*
Y85900D1*
X26930Y82580D2*
Y85900D1*
X22030Y71190D2*
Y82180D1*
X26930Y57230D2*
X24540D1*
X26280Y60900D2*
X24560D1*
X26280Y62180D2*
X22430D1*
X25470Y70450D2*
X22430D1*
X25470Y70790D2*
X22430D1*
X26930Y82580D2*
X22430D1*
X149930Y60500D2*
X145680Y56250D1*
X27530*
X149330Y86500D2*
X27530D1*
%LNBot Paste*%
D2*
D113*
X88989Y64723D3*
Y65473D3*
X89393Y76732D3*
Y77482D3*
X88978Y79220D3*
Y79970D3*
X86543Y76782D3*
Y77532D3*
D114*
X86537Y81930D3*
X85787D3*
D113*
X79751Y79297D3*
Y80047D3*
X78216Y67362D3*
Y66612D3*
D114*
X77278Y81906D3*
X76528D3*
D113*
X66287Y82716D3*
Y83466D3*
D114*
X65460Y84763D3*
X66210D3*
D96*
X63186Y73700D3*
X62586D3*
D113*
X62783Y82716D3*
Y83466D3*
D96*
X58980Y70100D3*
X59580D3*
X59151Y72519D3*
X59751D3*
D97*
X58880Y77450D3*
Y76850D3*
D96*
X60080Y78800D3*
X59480D3*
D113*
X58767Y82677D3*
Y83427D3*
D96*
X56080Y70200D3*
X55480D3*
X55529Y72677D3*
X56129D3*
D97*
X55696Y76683D3*
Y77283D3*
X53480Y73550D3*
Y74150D3*
D96*
X53680Y76900D3*
X53080D3*
D97*
X52980Y75650D3*
Y76250D3*
D113*
X89894Y66140D3*
Y66890D3*
X89028Y66927D3*
Y66177D3*
X88978Y81424D3*
Y80674D3*
X85559Y69966D3*
Y70716D3*
X85333Y66145D3*
Y66895D3*
X86497Y80558D3*
Y79808D3*
D114*
X86537Y81221D3*
X85787D3*
D113*
X82809Y70016D3*
Y70766D3*
X82822Y67440D3*
Y66690D3*
X84326Y81441D3*
Y80691D3*
X82751Y81976D3*
Y81226D3*
X82743Y79770D3*
Y80520D3*
X80801Y69966D3*
Y70716D3*
D114*
X80689Y64753D3*
X81439D3*
D113*
X80699Y66146D3*
Y66896D3*
X79791Y66929D3*
Y66179D3*
Y64763D3*
Y65513D3*
X79778Y81486D3*
Y80736D3*
X80093Y76732D3*
Y77482D3*
X78189Y65173D3*
Y65923D3*
X78176Y69966D3*
Y70716D3*
X77311Y76732D3*
Y77482D3*
X77268Y80513D3*
Y79763D3*
X78200Y81900D3*
Y81150D3*
X78190Y79710D3*
Y80460D3*
X73603Y65257D3*
Y66007D3*
X75199Y66914D3*
Y66164D3*
X75189Y64684D3*
Y65434D3*
X75190Y81441D3*
Y80691D3*
X73604Y82015D3*
Y81265D3*
X73594Y79785D3*
Y80535D3*
D96*
X63180Y74332D3*
X62580D3*
X58980Y69500D3*
X59580D3*
D97*
X57080Y69150D3*
Y69750D3*
D96*
X56080Y69550D3*
X55480D3*
Y68900D3*
X56080D3*
D97*
X57310Y74478D3*
Y75078D3*
X53630Y75650D3*
Y76250D3*
D113*
X43885Y64330D3*
Y65080D3*
X44161Y81060D3*
Y81810D3*
X43409Y78172D3*
Y78922D3*
X41917Y78976D3*
Y78226D3*
X40775Y77755D3*
Y77005D3*
D46*
X30130Y84250D3*
D3*
D97*
X57310Y73828D3*
Y73228D3*
D46*
X138580Y58250D3*
D3*
D114*
X89855Y64762D3*
X90605D3*
X89855Y65471D3*
X90605D3*
X98502Y79600D3*
X99252D3*
X85215Y65471D3*
X85965D3*
X80689Y65483D3*
X81439D3*
D113*
X84389Y64723D3*
Y65473D3*
X84318Y79258D3*
Y80008D3*
D114*
X81924Y81936D3*
X81174D3*
X76079Y65444D3*
X76829D3*
D113*
X73609Y67440D3*
Y66690D3*
X73216Y70006D3*
Y70756D3*
X75184Y79258D3*
Y80008D3*
D114*
X72714Y81985D3*
X71964D3*
D113*
X67310Y82716D3*
Y83466D3*
D114*
X54909Y61929D3*
X54159D3*
X54476Y61141D3*
X53726D3*
D97*
X60180Y70100D3*
Y69500D3*
X54080Y73550D3*
Y74150D3*
X60080Y76250D3*
Y75650D3*
D113*
X60814Y82755D3*
Y83505D3*
D114*
X45972Y63661D3*
X46722D3*
X45145Y64370D3*
X45895D3*
X45145Y65039D3*
X45895D3*
X43255Y67637D3*
X44005D3*
X43255Y68307D3*
X44005D3*
X45932Y67125D3*
X45182D3*
D96*
X42280Y81810D3*
X42880D3*
D46*
X148180Y83500D3*
D113*
X90377Y69966D3*
Y70716D3*
X87527Y70016D3*
Y70766D3*
X87414Y65274D3*
Y66024D3*
D114*
X85215Y64762D3*
X85965D3*
D113*
X82814Y65257D3*
Y66007D3*
X87414Y67479D3*
Y66729D3*
X84397Y66929D3*
Y66179D3*
X81806Y80553D3*
Y79803D3*
X84693Y76732D3*
Y77482D3*
X81943Y76782D3*
Y77532D3*
X87403Y81976D3*
Y81226D3*
Y79771D3*
Y80521D3*
D114*
X81924Y81228D3*
X81174D3*
D113*
X76039Y66114D3*
Y66864D3*
D114*
X76079Y64714D3*
X76829D3*
D113*
X76094Y70016D3*
Y70766D3*
D95*
X68763Y83982D3*
X69633Y83582D3*
Y84382D3*
D113*
X72665Y76771D3*
Y77521D3*
D114*
X72714Y81255D3*
X71964D3*
D113*
X72754Y80585D3*
Y79835D3*
X69239Y76968D3*
Y77718D3*
X70263Y83582D3*
Y84332D3*
X75543Y76782D3*
Y77532D3*
D114*
X54481Y60090D3*
X53731D3*
D97*
X60460Y71801D3*
Y72401D3*
X57730Y69150D3*
Y69750D3*
D113*
X54830Y69600D3*
Y68850D3*
D97*
X58098Y74478D3*
Y75078D3*
X60669Y79476D3*
Y78876D3*
D96*
X54780Y75700D3*
X55380D3*
D97*
X61259Y79476D3*
Y78876D3*
D96*
X63461Y77874D3*
X62861D3*
D97*
X58098Y79655D3*
Y79055D3*
X57507Y79655D3*
Y79055D3*
D96*
X60080Y78150D3*
X59480D3*
D113*
X58830Y78850D3*
Y78100D3*
D97*
X42428Y65777D3*
Y66377D3*
X43098Y65777D3*
Y66377D3*
D114*
X45145Y65748D3*
X45895D3*
X45145Y66456D3*
X45895D3*
D111*
X46277Y79094D3*
X45027D3*
D112*
X44948Y82153D3*
Y80903D3*
D96*
X42280Y81170D3*
X42880D3*
D113*
X42665Y78976D3*
Y78226D3*
X30696Y71850D3*
Y71100D3*
D112*
X39909Y76505D3*
Y77755D3*
D87*
X112280Y59750D3*
Y62505D3*
D97*
X58098Y73828D3*
Y73228D3*
D114*
X101580Y73600D3*
X100830D3*
X42350Y68267D3*
X41600D3*
X42350Y67598D3*
X41600D3*
X77278Y81176D3*
X76528D3*
D96*
X54939Y71771D3*
X55539D3*
D81*
X64476Y79051D3*
Y77051D3*
Y77551D3*
Y78051D3*
Y78551D3*
Y80051D3*
Y80551D3*
X68276Y79051D3*
Y77051D3*
Y77551D3*
Y78051D3*
Y78551D3*
Y80051D3*
Y80551D3*
X64476Y79551D3*
X68276D3*
D02M02*
