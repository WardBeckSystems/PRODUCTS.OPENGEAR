G04*
G04  File:            M6205A-ISS4.BST, Mon Nov 09 08:43:23 2009*
G04  Source:          P-CAD 2002 PCB, Version 17.01.22, (H:\OPEN GEAR\M62XX\M6205\PCB\M6205A-iss4.pcb)*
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
%INM6205A-ISS4.BST*%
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
G04  D27 : "Ellipse X50.0mil Y50.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0500*
%ADD27C, 0.0500*%
G04  D28 : "Ellipse X6.0mil Y6.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0060*
%ADD28C, 0.0060*%
G04  D29 : "Ellipse X60.0mil Y60.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0600*
%ADD29C, 0.0600*%
G04  D30 : "Ellipse X7.0mil Y7.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0070*
%ADD30C, 0.0070*%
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
G04  D35 : "Ellipse X125.0mil Y125.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.1250*
%ADD35C, 0.1250*%
G04  D36 : "Ellipse X129.0mil Y129.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.1290*
%ADD36C, 0.1290*%
G04  D37 : "Ellipse X19.3mil Y19.3mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0193*
%ADD37C, 0.0193*%
G04  D38 : "Ellipse X19.7mil Y19.7mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0197*
%ADD38C, 0.0197*%
G04  D39 : "Ellipse X23.3mil Y23.3mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0233*
%ADD39C, 0.0233*%
G04  D40 : "Ellipse X23.7mil Y23.7mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0237*
%ADD40C, 0.0237*%
G04  D41 : "Ellipse X40.0mil Y40.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0400*
%ADD41C, 0.0400*%
G04  D42 : "Ellipse X50.0mil Y50.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0500*
%ADD42C, 0.0500*%
G04  D43 : "Ellipse X50.0mil Y60.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Irregular Polygon: DimX=0.0500, DimY=0.0600, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%AMIRREGPOLYD43*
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
%ADD43IRREGPOLYD43, 0.0*%
G04  D44 : "Ellipse X54.0mil Y54.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0540*
%ADD44C, 0.0540*%
G04  D45 : "Ellipse X54.0mil Y64.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Irregular Polygon: DimX=0.0540, DimY=0.0640, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%AMIRREGPOLYD45*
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
%ADD45IRREGPOLYD45, 0.0*%
G04  D46 : "Ellipse X60.0mil Y60.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0600*
%ADD46C, 0.0600*%
G04  D47 : "Ellipse X64.0mil Y64.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0640*
%ADD47C, 0.0640*%
G04  D48 : "Ellipse X68.0mil Y68.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0680*
%ADD48C, 0.0680*%
G04  D49 : "Ellipse X70.0mil Y70.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0700*
%ADD49C, 0.0700*%
G04  D50 : "Ellipse X80.0mil Y80.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0800*
%ADD50C, 0.0800*%
G04  D51 : "Ellipse X84.0mil Y84.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0840*
%ADD51C, 0.0840*%
G04  D52 : "Mounting Hole X110.0mil Y110.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Mounting Hole: Diameter=0.1100, Rotation=0.0, LineWidth=0.0050 *
%ADD52MTHOLE, 0.1100 X0.0900 X0.0050 X0.0*%
G04  D53 : "Mounting Hole X64.0mil Y64.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Mounting Hole: Diameter=0.0640, Rotation=0.0, LineWidth=0.0050 *
%ADD53MTHOLE, 0.0640 X0.0440 X0.0050 X0.0*%
G04  D54 : "Mounting Hole X98.0mil Y98.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Mounting Hole: Diameter=0.0980, Rotation=0.0, LineWidth=0.0050 *
%ADD54MTHOLE, 0.0980 X0.0780 X0.0050 X0.0*%
G04  D55 : "Rounded Rectangle X128.0mil Y23.5mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.1280, DimY=0.0235, CornerRad=0.0059, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD55ROUNDRECTNOHOLE, 0.1280 X0.0235 X0.0 X0.0118 X-0.0581 X-0.0059 X-0.0581 X0.0059*%
G04  D56 : "Rounded Rectangle X13.8mil Y21.7mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0138, DimY=0.0217, CornerRad=0.0034, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD56ROUNDRECTNOHOLE, 0.0138 X0.0217 X0.0 X0.0069 X-0.0034 X-0.0074 X-0.0034 X0.0074*%
G04  D57 : "Rounded Rectangle X21.7mil Y13.8mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0217, DimY=0.0138, CornerRad=0.0034, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD57ROUNDRECTNOHOLE, 0.0217 X0.0138 X0.0 X0.0069 X-0.0074 X-0.0034 X-0.0074 X0.0034*%
G04  D58 : "Rounded Rectangle X132.0mil Y27.5mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.1320, DimY=0.0275, CornerRad=0.0069, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD58ROUNDRECTNOHOLE, 0.1320 X0.0275 X0.0 X0.0138 X-0.0591 X-0.0069 X-0.0591 X0.0069*%
G04  D59 : "Rounded Rectangle X158.0mil Y23.5mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.1580, DimY=0.0235, CornerRad=0.0059, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD59ROUNDRECTNOHOLE, 0.1580 X0.0235 X0.0 X0.0118 X-0.0731 X-0.0059 X-0.0731 X0.0059*%
G04  D60 : "Rounded Rectangle X162.0mil Y27.5mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.1620, DimY=0.0275, CornerRad=0.0069, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD60ROUNDRECTNOHOLE, 0.1620 X0.0275 X0.0 X0.0138 X-0.0741 X-0.0069 X-0.0741 X0.0069*%
G04  D61 : "Rounded Rectangle X17.8mil Y25.7mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0178, DimY=0.0257, CornerRad=0.0044, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD61ROUNDRECTNOHOLE, 0.0178 X0.0257 X0.0 X0.0089 X-0.0044 X-0.0084 X-0.0044 X0.0084*%
G04  D62 : "Rounded Rectangle X25.7mil Y17.8mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0257, DimY=0.0178, CornerRad=0.0044, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD62ROUNDRECTNOHOLE, 0.0257 X0.0178 X0.0 X0.0089 X-0.0084 X-0.0044 X-0.0084 X0.0044*%
G04  D63 : "Rounded Rectangle X175.0mil Y24.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.1750, DimY=0.0240, CornerRad=0.0060, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD63ROUNDRECTNOHOLE, 0.1750 X0.0240 X0.0 X0.0120 X-0.0815 X-0.0060 X-0.0815 X0.0060*%
G04  D64 : "Rounded Rectangle X179.0mil Y28.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.1790, DimY=0.0280, CornerRad=0.0070, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD64ROUNDRECTNOHOLE, 0.1790 X0.0280 X0.0 X0.0140 X-0.0825 X-0.0070 X-0.0825 X0.0070*%
G04  D65 : "Rounded Rectangle X40.0mil Y72.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0400, DimY=0.0720, CornerRad=0.0100, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD65ROUNDRECTNOHOLE, 0.0400 X0.0720 X0.0 X0.0200 X-0.0100 X-0.0260 X-0.0100 X0.0260*%
G04  D66 : "Rounded Rectangle X44.0mil Y76.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0440, DimY=0.0760, CornerRad=0.0110, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD66ROUNDRECTNOHOLE, 0.0440 X0.0760 X0.0 X0.0220 X-0.0110 X-0.0270 X-0.0110 X0.0270*%
G04  D67 : "Rounded Rectangle X12.0mil Y50.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0120, DimY=0.0500, CornerRad=0.0030, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD67ROUNDRECTNOHOLE, 0.0120 X0.0500 X0.0 X0.0060 X-0.0030 X-0.0220 X-0.0030 X0.0220*%
G04  D68 : "Rounded Rectangle X16.0mil Y54.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0160, DimY=0.0540, CornerRad=0.0040, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD68ROUNDRECTNOHOLE, 0.0160 X0.0540 X0.0 X0.0080 X-0.0040 X-0.0230 X-0.0040 X0.0230*%
G04  D69 : "Rounded Rectangle X60.0mil Y10.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0600, DimY=0.0100, CornerRad=0.0025, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD69ROUNDRECTNOHOLE, 0.0600 X0.0100 X0.0 X0.0050 X-0.0275 X-0.0025 X-0.0275 X0.0025*%
G04  D70 : "Rounded Rectangle X10.0mil Y60.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0100, DimY=0.0600, CornerRad=0.0025, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD70ROUNDRECTNOHOLE, 0.0100 X0.0600 X0.0 X0.0050 X-0.0025 X-0.0275 X-0.0025 X0.0275*%
G04  D71 : "Rounded Rectangle X64.0mil Y14.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0640, DimY=0.0140, CornerRad=0.0035, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD71ROUNDRECTNOHOLE, 0.0640 X0.0140 X0.0 X0.0070 X-0.0285 X-0.0035 X-0.0285 X0.0035*%
G04  D72 : "Rounded Rectangle X14.0mil Y64.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0140, DimY=0.0640, CornerRad=0.0035, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD72ROUNDRECTNOHOLE, 0.0140 X0.0640 X0.0 X0.0070 X-0.0035 X-0.0285 X-0.0035 X0.0285*%
G04  D73 : "Rounded Rectangle X66.9mil Y13.8mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0669, DimY=0.0138, CornerRad=0.0034, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD73ROUNDRECTNOHOLE, 0.0669 X0.0138 X0.0 X0.0069 X-0.0300 X-0.0034 X-0.0300 X0.0034*%
G04  D74 : "Rounded Rectangle X16.0mil Y70.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0160, DimY=0.0700, CornerRad=0.0040, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD74ROUNDRECTNOHOLE, 0.0160 X0.0700 X0.0 X0.0080 X-0.0040 X-0.0310 X-0.0040 X0.0310*%
G04  D75 : "Rounded Rectangle X70.0mil Y18.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0700, DimY=0.0180, CornerRad=0.0045, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD75ROUNDRECTNOHOLE, 0.0700 X0.0180 X0.0 X0.0090 X-0.0305 X-0.0045 X-0.0305 X0.0045*%
G04  D76 : "Rounded Rectangle X18.0mil Y70.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0180, DimY=0.0700, CornerRad=0.0045, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD76ROUNDRECTNOHOLE, 0.0180 X0.0700 X0.0 X0.0090 X-0.0045 X-0.0305 X-0.0045 X0.0305*%
G04  D77 : "Rounded Rectangle X70.9mil Y17.8mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0709, DimY=0.0178, CornerRad=0.0044, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD77ROUNDRECTNOHOLE, 0.0709 X0.0178 X0.0 X0.0089 X-0.0310 X-0.0044 X-0.0310 X0.0044*%
G04  D78 : "Rounded Rectangle X20.0mil Y74.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0200, DimY=0.0740, CornerRad=0.0050, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD78ROUNDRECTNOHOLE, 0.0200 X0.0740 X0.0 X0.0100 X-0.0050 X-0.0320 X-0.0050 X0.0320*%
G04  D79 : "Rounded Rectangle X74.0mil Y22.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0740, DimY=0.0220, CornerRad=0.0055, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD79ROUNDRECTNOHOLE, 0.0740 X0.0220 X0.0 X0.0110 X-0.0315 X-0.0055 X-0.0315 X0.0055*%
G04  D80 : "Rounded Rectangle X22.0mil Y74.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0220, DimY=0.0740, CornerRad=0.0055, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD80ROUNDRECTNOHOLE, 0.0220 X0.0740 X0.0 X0.0110 X-0.0055 X-0.0315 X-0.0055 X0.0315*%
G04  D81 : "Rounded Rectangle X15.0mil Y75.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0150, DimY=0.0750, CornerRad=0.0037, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD81ROUNDRECTNOHOLE, 0.0150 X0.0750 X0.0 X0.0075 X-0.0037 X-0.0338 X-0.0037 X0.0338*%
G04  D82 : "Rounded Rectangle X19.0mil Y79.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0190, DimY=0.0790, CornerRad=0.0047, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD82ROUNDRECTNOHOLE, 0.0190 X0.0790 X0.0 X0.0095 X-0.0047 X-0.0348 X-0.0047 X0.0348*%
G04  D83 : "Rounded Rectangle X80.0mil Y26.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0800, DimY=0.0260, CornerRad=0.0065, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD83ROUNDRECTNOHOLE, 0.0800 X0.0260 X0.0 X0.0130 X-0.0335 X-0.0065 X-0.0335 X0.0065*%
G04  D84 : "Rounded Rectangle X26.0mil Y80.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0260, DimY=0.0800, CornerRad=0.0065, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD84ROUNDRECTNOHOLE, 0.0260 X0.0800 X0.0 X0.0130 X-0.0065 X-0.0335 X-0.0065 X0.0335*%
G04  D85 : "Rounded Rectangle X84.0mil Y30.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0840, DimY=0.0300, CornerRad=0.0075, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD85ROUNDRECTNOHOLE, 0.0840 X0.0300 X0.0 X0.0150 X-0.0345 X-0.0075 X-0.0345 X0.0075*%
G04  D86 : "Rounded Rectangle X30.0mil Y84.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0300, DimY=0.0840, CornerRad=0.0075, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD86ROUNDRECTNOHOLE, 0.0300 X0.0840 X0.0 X0.0150 X-0.0075 X-0.0345 X-0.0075 X0.0345*%
G04  D87 : "Rectangle X48.1mil Y100.1mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0481, DimY=0.1001, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD87R, 0.0481 X0.1001*%
G04  D88 : "Rectangle X102.4mil Y102.4mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Square: Side=0.1024, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000*
%ADD88R, 0.1024 X0.1024*%
G04  D89 : "Rectangle X106.3mil Y106.3mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Square: Side=0.1063, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000*
%ADD89R, 0.1063 X0.1063*%
G04  D90 : "Rectangle X110.3mil Y110.3mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Square: Side=0.1103, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000*
%ADD90R, 0.1103 X0.1103*%
G04  D91 : "Rectangle X50.0mil Y126.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0500, DimY=0.1260, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD91R, 0.0500 X0.1260*%
G04  D92 : "Rectangle X54.0mil Y130.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0540, DimY=0.1300, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD92R, 0.0540 X0.1300*%
G04  D93 : "Rectangle X55.0mil Y180.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0550, DimY=0.1800, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD93R, 0.0550 X0.1800*%
G04  D94 : "Rectangle X59.0mil Y184.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0590, DimY=0.1840, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD94R, 0.0590 X0.1840*%
G04  D95 : "Rectangle X30.0mil Y40.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0300, DimY=0.0400, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD95R, 0.0300 X0.0400*%
G04  D96 : "Rectangle X40.0mil Y30.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0400, DimY=0.0300, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD96R, 0.0400 X0.0300*%
G04  D97 : "Rectangle X32.0mil Y32.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Square: Side=0.0320, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000*
%ADD97R, 0.0320 X0.0320*%
G04  D98 : "Rectangle X34.0mil Y44.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0340, DimY=0.0440, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD98R, 0.0340 X0.0440*%
G04  D99 : "Rectangle X44.0mil Y34.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0440, DimY=0.0340, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD99R, 0.0440 X0.0340*%
G04  D100 : "Rectangle X35.0mil Y40.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0350, DimY=0.0400, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD100R, 0.0350 X0.0400*%
G04  D101 : "Rectangle X40.0mil Y35.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0400, DimY=0.0350, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD101R, 0.0400 X0.0350*%
G04  D102 : "Rectangle X36.0mil Y36.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Square: Side=0.0360, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000*
%ADD102R, 0.0360 X0.0360*%
G04  D103 : "Rectangle X39.0mil Y44.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0390, DimY=0.0440, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD103R, 0.0390 X0.0440*%
G04  D104 : "Rectangle X44.0mil Y39.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0440, DimY=0.0390, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD104R, 0.0440 X0.0390*%
G04  D105 : "Rectangle X39.4mil Y3.9mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0394, DimY=0.0039, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD105R, 0.0394 X0.0039*%
G04  D106 : "Rectangle X40.0mil Y72.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0400, DimY=0.0720, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD106R, 0.0400 X0.0720*%
G04  D107 : "Rectangle X43.3mil Y47.2mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0433, DimY=0.0472, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD107R, 0.0433 X0.0472*%
G04  D108 : "Rectangle X47.2mil Y43.3mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0472, DimY=0.0433, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD108R, 0.0472 X0.0433*%
G04  D109 : "Rectangle X43.4mil Y7.9mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0434, DimY=0.0079, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD109R, 0.0434 X0.0079*%
G04  D110 : "Rectangle X50.0mil Y44.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0500, DimY=0.0440, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD110R, 0.0500 X0.0440*%
G04  D111 : "Rectangle X44.0mil Y76.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0440, DimY=0.0760, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD111R, 0.0440 X0.0760*%
G04  D112 : "Rectangle X55.0mil Y45.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0550, DimY=0.0450, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD112R, 0.0550 X0.0450*%
G04  D113 : "Rectangle X47.3mil Y51.2mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0473, DimY=0.0512, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD113R, 0.0473 X0.0512*%
G04  D114 : "Rectangle X51.2mil Y47.3mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0512, DimY=0.0473, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD114R, 0.0512 X0.0473*%
G04  D115 : "Rectangle X54.0mil Y48.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0540, DimY=0.0480, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD115R, 0.0540 X0.0480*%
G04  D116 : "Rectangle X59.0mil Y49.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0590, DimY=0.0490, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD116R, 0.0590 X0.0490*%
G04  D117 : "Rectangle X50.0mil Y60.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0500, DimY=0.0600, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD117R, 0.0500 X0.0600*%
G04  D118 : "Rectangle X60.0mil Y50.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0600, DimY=0.0500, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD118R, 0.0600 X0.0500*%
G04  D119 : "Rectangle X52.0mil Y40.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0520, DimY=0.0400, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD119R, 0.0520 X0.0400*%
G04  D120 : "Rectangle X40.0mil Y52.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0400, DimY=0.0520, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD120R, 0.0400 X0.0520*%
G04  D121 : "Rectangle X25.6mil Y53.1mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0256, DimY=0.0531, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD121R, 0.0256 X0.0531*%
G04  D122 : "Rectangle X54.0mil Y64.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0540, DimY=0.0640, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD122R, 0.0540 X0.0640*%
G04  D123 : "Rectangle X64.0mil Y54.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0640, DimY=0.0540, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD123R, 0.0640 X0.0540*%
G04  D124 : "Rectangle X56.0mil Y44.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0560, DimY=0.0440, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD124R, 0.0560 X0.0440*%
G04  D125 : "Rectangle X44.0mil Y56.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0440, DimY=0.0560, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD125R, 0.0440 X0.0560*%
G04  D126 : "Rectangle X29.6mil Y57.1mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0296, DimY=0.0571, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD126R, 0.0296 X0.0571*%
G04  D127 : "Rectangle X64.0mil Y64.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Square: Side=0.0640, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000*
%ADD127R, 0.0640 X0.0640*%
G04  D128 : "Rectangle X68.0mil Y68.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Square: Side=0.0680, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000*
%ADD128R, 0.0680 X0.0680*%
G04  D129 : "Rectangle X70.0mil Y90.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0700, DimY=0.0900, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD129R, 0.0700 X0.0900*%
G04  D130 : "Rectangle X70.9mil Y157.5mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0709, DimY=0.1575, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD130R, 0.0709 X0.1575*%
G04  D131 : "Rectangle X78.7mil Y70.9mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0787, DimY=0.0709, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD131R, 0.0787 X0.0709*%
G04  D132 : "Rectangle X74.0mil Y94.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0740, DimY=0.0940, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD132R, 0.0740 X0.0940*%
G04  D133 : "Rectangle X74.9mil Y161.5mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0749, DimY=0.1615, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD133R, 0.0749 X0.1615*%
G04  D134 : "Rectangle X82.7mil Y74.9mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0827, DimY=0.0749, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD134R, 0.0827 X0.0749*%
G04  D135 : "Rectangle X75.0mil Y75.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Square: Side=0.0750, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000*
%ADD135R, 0.0750 X0.0750*%
G04  D136 : "Rectangle X79.0mil Y79.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Square: Side=0.0790, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000*
%ADD136R, 0.0790 X0.0790*%
G04  D137 : "Rectangle X86.6mil Y51.2mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0866, DimY=0.0512, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD137R, 0.0866 X0.0512*%
G04  D138 : "Rectangle X51.2mil Y86.6mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0512, DimY=0.0866, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD138R, 0.0512 X0.0866*%
G04  D139 : "Rectangle X90.0mil Y110.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0900, DimY=0.1100, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD139R, 0.0900 X0.1100*%
G04  D140 : "Rectangle X90.6mil Y55.2mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0906, DimY=0.0552, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD140R, 0.0906 X0.0552*%
G04  D141 : "Rectangle X55.2mil Y90.6mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0552, DimY=0.0906, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD141R, 0.0552 X0.0906*%
G04  D142 : "Rectangle X94.0mil Y114.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0940, DimY=0.1140, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD142R, 0.0940 X0.1140*%
G04  D143 : "Rectangle X44.1mil Y96.1mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0441, DimY=0.0961, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD143R, 0.0441 X0.0961*%
G04  D144 : "Rectangle X98.4mil Y98.4mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Square: Side=0.0984, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000*
%ADD144R, 0.0984 X0.0984*%
G04  D145 : "Ellipse X22.0mil Y22.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0220*
%ADD145C, 0.0220*%
G04  D146 : "Ellipse X30.0mil Y30.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0300*
%ADD146C, 0.0300*%
G04  D147 : "Ellipse X34.0mil Y34.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0340*
%ADD147C, 0.0340*%
G04  D148 : "Ellipse X44.0mil Y44.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0440*
%ADD148C, 0.0440*%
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
X152800Y85900*
X152200Y86500D1*
X30400Y56250D2*
X29800Y56850D1*
X29150Y60900D2*
X29245Y60907D1*
X29338Y60928*
X29427Y60963*
X29510Y61011*
X29585Y61070*
X29650Y61140*
X29704Y61220*
X29745Y61306*
X29773Y61397*
X29788Y61492*
Y61587*
X29773Y61682*
X29745Y61773*
X29704Y61860*
X29650Y61939*
X29585Y62009*
X29510Y62068*
X29427Y62116*
X29338Y62151*
X29245Y62172*
X29150Y62180*
X29790Y61570D2*
Y61500D1*
X28520Y70620D2*
Y70590D1*
X28340Y70450D2*
X28425Y70472D1*
X28487Y70535*
X28510Y70620*
X28487Y70705*
X28425Y70767*
X28340Y70790*
X30400Y86500D2*
X29800Y85900D1*
X27010Y57630D2*
X27410Y57230D1*
X25300Y62180D2*
X24900Y62580D1*
X27430Y60900D2*
X27010Y60480D1*
X25300Y70790D2*
X24900Y71190D1*
X25320Y70450D2*
X24900Y70030D1*
X25300Y82580D2*
X24900Y82180D1*
X29800Y57230D2*
Y56850D1*
X27010Y60480D2*
Y57630D1*
X24900Y70030D2*
Y62580D1*
X152800Y60500D2*
Y85900D1*
X29800Y82580D2*
Y85900D1*
X24900Y71190D2*
Y82180D1*
X29800Y57230D2*
X27410D1*
X29150Y62180D2*
X25300D1*
X29150Y60900D2*
X27430D1*
X28340Y70790D2*
X25300D1*
X28340Y70450D2*
X25320D1*
X29800Y82580D2*
X25300D1*
X152800Y60500D2*
X148550Y56250D1*
X30400*
X152200Y86500D2*
X30400D1*
%LNBot Paste*%
D2*
D119*
X80188Y72715D3*
Y73465D3*
X71046Y82677D3*
Y83427D3*
X66085Y82677D3*
Y83427D3*
X62070Y82677D3*
Y83427D3*
D101*
X60101Y76889D3*
Y77389D3*
D95*
X57200Y70200D3*
X56700D3*
D96*
X55250Y73550D3*
Y74050D3*
D100*
X53802Y76811D3*
X54302D3*
D119*
X46755Y64330D3*
Y65080D3*
X106759Y81754D3*
Y82504D3*
X107800Y81750D3*
Y82500D3*
X103809Y81754D3*
Y82504D3*
X104800Y81750D3*
Y82500D3*
X101400Y75450D3*
Y74700D3*
X101759Y81754D3*
Y82504D3*
X99200Y81750D3*
Y82500D3*
X98200Y81750D3*
Y82500D3*
X95100Y72350D3*
Y73100D3*
X80198Y69255D3*
Y68505D3*
X80178Y72005D3*
Y71255D3*
D120*
X77668Y65685D3*
X76918D3*
X74348Y74265D3*
X75098D3*
D119*
X71448Y70755D3*
Y71505D3*
X71518Y68503D3*
Y67753D3*
Y66338D3*
Y67088D3*
D96*
X61676Y71665D3*
Y72165D3*
D101*
X61282Y69448D3*
Y69948D3*
D96*
X62475Y79376D3*
Y78876D3*
X61885Y79376D3*
Y78876D3*
X58526Y74578D3*
Y75078D3*
X59314Y74578D3*
Y75078D3*
Y79555D3*
Y79055D3*
D119*
X60180Y78897D3*
Y78147D3*
X56100Y69600D3*
Y68850D3*
D95*
X56096Y75700D3*
X56596D3*
D96*
X46912Y84237D3*
Y83737D3*
D119*
X47030Y81060D3*
Y81810D3*
X46300Y78220D3*
Y78970D3*
D120*
X43644Y77755D3*
X44394D3*
D119*
X44786Y78976D3*
Y78226D3*
X34611Y76136D3*
Y75386D3*
X32250Y72300D3*
Y71550D3*
X32111Y77786D3*
Y78536D3*
X32911Y77786D3*
Y78536D3*
D42*
X33000Y84250D3*
D119*
X83520Y83665D3*
Y84415D3*
X71448Y72255D3*
Y73005D3*
D96*
X58526Y73728D3*
Y73228D3*
X59314Y73728D3*
Y73228D3*
D97*
X43030Y72650D3*
X43900Y72250D3*
Y73050D3*
D119*
X44600D3*
Y72300D3*
D42*
X141450Y58250D3*
D120*
X83600Y76650D3*
X82850D3*
D119*
X83480Y78990D3*
Y79740D3*
X84189Y78990D3*
Y79740D3*
D120*
X82772Y79108D3*
X82022D3*
X82063Y82957D3*
X82813D3*
X84268Y82799D3*
X83518D3*
X79198Y69705D3*
X78448D3*
X78729Y76605D3*
X77979D3*
X78611Y79400D3*
X77861D3*
X60553Y61110D3*
X59803D3*
X66518Y62125D3*
X65768D3*
D95*
X60231Y70078D3*
X60731D3*
X64274Y73718D3*
X63774D3*
X60467Y72519D3*
X60967D3*
X56845Y72677D3*
X57345D3*
D96*
X61296Y76150D3*
Y75650D3*
X56912Y76783D3*
Y77283D3*
X58723Y79555D3*
Y79055D3*
D95*
X61310Y78700D3*
X60810D3*
D119*
X64100Y82750D3*
Y83500D3*
D117*
X60603Y84527D3*
X59353D3*
D120*
X48841Y63661D3*
X49591D3*
X48014Y64370D3*
X48764D3*
X48014Y65039D3*
X48764D3*
X48750Y67150D3*
X48000D3*
D96*
X54650Y73550D3*
Y74050D3*
D120*
X42400Y72900D3*
X41650D3*
X42400Y73650D3*
X41650D3*
X30652Y70866D3*
X31402D3*
D119*
X31011Y76136D3*
Y75386D3*
D120*
X30711Y78586D3*
X31461D3*
D42*
X151050Y83500D3*
D119*
X108809Y81754D3*
Y82504D3*
X105809Y81754D3*
Y82504D3*
X102809Y81754D3*
Y82504D3*
X100200Y81750D3*
Y82500D3*
X97200Y81750D3*
Y82500D3*
D120*
X83713Y81206D3*
X82963D3*
X81984Y78163D3*
X82734D3*
X84228D3*
X83478D3*
X73600Y65690D3*
X72850D3*
X75460D3*
X74710D3*
X79400D3*
X78650D3*
D119*
X78448Y69085D3*
Y68335D3*
X79148Y69085D3*
Y68335D3*
X72975Y77007D3*
Y77757D3*
D120*
X72218Y74265D3*
X72968D3*
X79288D3*
X78538D3*
X78600Y81200D3*
X77850D3*
X78611Y83975D3*
X77861D3*
X60553Y60027D3*
X59803D3*
X66203Y59960D3*
X65453D3*
D100*
X57250Y68950D3*
X56750D3*
D95*
X60243Y69466D3*
X60743D3*
X64296Y74332D3*
X63796D3*
X64577Y77874D3*
X64077D3*
X61310Y78149D3*
X60810D3*
D96*
X46007Y65877D3*
Y66377D3*
X45298Y65877D3*
Y66377D3*
D120*
X48014Y65748D3*
X48764D3*
X48014Y66456D3*
X48764D3*
X46125Y68307D3*
X46875D3*
X46125Y67637D3*
X46875D3*
D95*
X45074Y81496D3*
X45574D3*
D117*
X49147Y79094D3*
X47897D3*
D118*
X47818Y82153D3*
Y80903D3*
D96*
X54272Y75761D3*
Y76261D3*
X54862Y75761D3*
Y76261D3*
D119*
X45534Y78976D3*
Y78226D3*
X33011Y71536D3*
Y72286D3*
D120*
X42400Y72200D3*
X41650D3*
D118*
X42778Y76505D3*
Y77755D3*
D119*
X33911Y76136D3*
Y75386D3*
X33644Y78543D3*
Y77793D3*
X31450Y72300D3*
Y71550D3*
X84228Y83665D3*
Y84415D3*
D120*
X61353Y61850D3*
X60603D3*
X81400Y76650D3*
X82150D3*
X67306Y61377D3*
X66556D3*
X45219Y68267D3*
X44469D3*
X45219Y67598D3*
X44469D3*
D95*
X57200Y69600D3*
X56700D3*
D120*
X31461Y72986D3*
X32211D3*
X32111Y77086D3*
X32861D3*
X69196Y84763D3*
X69946D3*
X82850Y83705D3*
X82100D3*
X81513Y81206D3*
X82263D3*
D95*
X56137Y71653D3*
X56637D3*
D83*
X68211Y79090D3*
Y77090D3*
Y77590D3*
Y78090D3*
Y78590D3*
Y80090D3*
Y80590D3*
X72011Y79090D3*
Y77090D3*
Y77590D3*
Y78090D3*
Y78590D3*
Y80090D3*
Y80590D3*
X68211Y79590D3*
X72011D3*
D89*
X115416Y59763D3*
Y62519D3*
D84*
X32211Y73936D3*
X33211D3*
X32711D3*
X32211Y76136D3*
X33211D3*
X32711D3*
X31711Y73936D3*
Y76136D3*
D02M02*
