function scr48_GenerateStartAtom()
{
    var newAtom = scr48_InitAtom();
    newAtom.startRoom = true;
    var atomNum = scrIRandomRange(1, 25);
    
    switch (atomNum)
    {
        case 1:
            newAtom.map += "....00.,.";
            newAtom.map += "..00000r.";
            newAtom.map += ",...U.0.0";
            newAtom.map += "......0.0";
            newAtom.map += ".r..p...,";
            newAtom.map += ".000,....";
            break;
        
        case 2:
            newAtom.map += "00..,...0";
            newAtom.map += "0....00:0";
            newAtom.map += "..U..r0:.";
            newAtom.map += ",........";
            newAtom.map += "..p....r,";
            newAtom.map += "....,00..";
            break;
        
        case 3:
            newAtom.map += ".,000...,";
            newAtom.map += "..0r....0";
            newAtom.map += "......U.0";
            newAtom.map += ",.r.....0";
            newAtom.map += ".XXXX.p.0";
            newAtom.map += ".....,...";
            break;
        
        case 4:
            newAtom.map += ".0.,.....";
            newAtom.map += "...r0000.";
            newAtom.map += "..000U...";
            newAtom.map += ",.r.....,";
            newAtom.map += ".0...p0..";
            newAtom.map += ".....,...";
            break;
        
        case 5:
            newAtom.map += ".....,...";
            newAtom.map += "..00..0r,";
            newAtom.map += ",..U..00.";
            newAtom.map += ".0.......";
            newAtom.map += ".0.p..r..";
            newAtom.map += "..,......";
            break;
        
        case 6:
            newAtom.map += "....,....";
            newAtom.map += ".XXX...r.";
            newAtom.map += ",.U...XX.";
            newAtom.map += "......r.,";
            newAtom.map += "..pXX....";
            newAtom.map += "..,......";
            break;
        
        case 7:
            newAtom.map += ".....,...";
            newAtom.map += ".0000..r.";
            newAtom.map += "00..U....";
            newAtom.map += ",r....000";
            newAtom.map += "..00p00.,";
            newAtom.map += "....,....";
            break;
        
        case 8:
            newAtom.map += "..00,00..";
            newAtom.map += "...U.....";
            newAtom.map += ",r....00.";
            newAtom.map += "...p..00.";
            newAtom.map += "......r.,";
            newAtom.map += "...00,...";
            break;
        
        case 9:
            newAtom.map += "...,0000.";
            newAtom.map += ".0...U.0.";
            newAtom.map += ".0..0..r,";
            newAtom.map += ",r...p...";
            newAtom.map += ".0.......";
            newAtom.map += ".......,.";
            break;
        
        case 10:
            newAtom.map += ".0,....00";
            newAtom.map += ",...U.r..";
            newAtom.map += ".X...XX..";
            newAtom.map += ".X..p...,";
            newAtom.map += ".......0r";
            newAtom.map += "..000,...";
            break;
        
        case 11:
            newAtom.map += ".....,...";
            newAtom.map += "..0r..U..";
            newAtom.map += ",.......0";
            newAtom.map += ".r....p..";
            newAtom.map += "...0....,";
            newAtom.map += "...,.....";
            break;
        
        case 12:
            newAtom.map += "..r...,..";
            newAtom.map += ".HHHHHHH.";
            newAtom.map += ".HH.U.HH.";
            newAtom.map += ".HH...HH,";
            newAtom.map += ",...p...r";
            newAtom.map += "......,..";
            break;
        
        case 13:
            newAtom.map += "...,.....";
            newAtom.map += ".CC.U.0..";
            newAtom.map += ".CC.....,";
            newAtom.map += ".C..p.0..";
            newAtom.map += ",........";
            newAtom.map += "..0000.,.";
            break;
        
        case 14:
            newAtom.map += "....,.0..";
            newAtom.map += "......Gr.";
            newAtom.map += "..U...000";
            newAtom.map += ",......r,";
            newAtom.map += "..p....C.";
            newAtom.map += ".,.....C.";
            break;
        
        case 15:
            newAtom.map += "..,00000.";
            newAtom.map += ".U.0rr.0.";
            newAtom.map += "...000.0.";
            newAtom.map += ".p.....0,";
            newAtom.map += ",..00000.";
            newAtom.map += "....,....";
            break;
        
        case 16:
            newAtom.map += "...,00...";
            newAtom.map += "00..00...";
            newAtom.map += "00..U...,";
            newAtom.map += ",r....00.";
            newAtom.map += ".r..p.00.";
            newAtom.map += "..,......";
            break;
        
        case 17:
            newAtom.map += "0000...,0";
            newAtom.map += "00U....r0";
            newAtom.map += ",.......,";
            newAtom.map += "..p...000";
            newAtom.map += "0.....r00";
            newAtom.map += "00.,..000";
            break;
        
        case 18:
            newAtom.map += "......,..";
            newAtom.map += ".X.XUX.X.";
            newAtom.map += ",......r.";
            newAtom.map += ".X.XpX.X.";
            newAtom.map += "........,";
            newAtom.map += ".XrX,X.X.";
            break;
        
        case 19:
            newAtom.map += "..000,...";
            newAtom.map += "..0U....,";
            newAtom.map += "..0..00r.";
            newAtom.map += ",..p..0r.";
            newAtom.map += ".00...0..";
            newAtom.map += ".....,...";
            break;
        
        case 20:
            newAtom.map += ".....,000";
            newAtom.map += "....r.0U0";
            newAtom.map += ",.h.....,";
            newAtom.map += ".hhh...p.";
            newAtom.map += "..hh.....";
            newAtom.map += ".....r,..";
            break;
        
        case 21:
            newAtom.map += "....,....";
            newAtom.map += "..00....0";
            newAtom.map += "...U.0rr.";
            newAtom.map += ".....00r.";
            newAtom.map += ",..p....,";
            newAtom.map += ".0...,..";
            break;
        
        case 22:
            newAtom.map += ".,.......";
            newAtom.map += "..0000r..";
            newAtom.map += "..0.U00.,";
            newAtom.map += ",r...00..";
            newAtom.map += ".r..p.0..";
            newAtom.map += "...,.....";
            break;
        
        case 23:
            newAtom.map += ".0000.,XX";
            newAtom.map += ".00U...XX";
            newAtom.map += "........,";
            newAtom.map += ",..p..0r.";
            newAtom.map += ".r0.0.0..";
            newAtom.map += ".....,...";
            break;
        
        case 24:
            newAtom.map += "..,.....,";
            newAtom.map += "....00000";
            newAtom.map += ".rr.00U00";
            newAtom.map += ",.......0";
            newAtom.map += "......p.0";
            newAtom.map += ".0,......";
            break;
        
        case 25:
            newAtom.map += "....,....";
            newAtom.map += "...C.....";
            newAtom.map += ",r.C.U..,";
            newAtom.map += "CC.....C.";
            newAtom.map += "CCr..p.C.";
            newAtom.map += "....,....";
            break;
        
        case 100:
            newAtom.map += ".........";
            newAtom.map += ".........";
            newAtom.map += ".........";
            newAtom.map += ".........";
            newAtom.map += ".........";
            newAtom.map += ".........";
            break;
    }
    
    if (scrChoose(0, 1) == 1)
        newAtom.map = scr48_MirrorMapHorizontal(newAtom.map);
    
    return newAtom;
}
