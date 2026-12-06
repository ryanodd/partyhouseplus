function scr48_GenerateFillerAtom()
{
    var newAtom = scr48_InitAtom();
    var atomNum = scrIRandomRange(1, 23);
    
    switch (atomNum)
    {
        case 1:
            newAtom.map += "0........";
            newAtom.map += ".......r.";
            newAtom.map += "0000.....";
            newAtom.map += "0u....0G.";
            newAtom.map += "0i...00r0";
            newAtom.map += "00.0000r0";
            break;
        
        case 2:
            newAtom.map += ".........";
            newAtom.map += ".........";
            newAtom.map += ".h..00ir.";
            newAtom.map += ".hh.00u..";
            newAtom.map += ".rr......";
            newAtom.map += ".........";
            break;
        
        case 3:
            newAtom.map += ".......00";
            newAtom.map += ".....r.00";
            newAtom.map += "..ru...==";
            newAtom.map += ".....i.00";
            newAtom.map += "........r";
            newAtom.map += "...000000";
            break;
        
        case 4:
            newAtom.map += ".........";
            newAtom.map += "..00.....";
            newAtom.map += "..hh.i0..";
            newAtom.map += "....ur0..";
            newAtom.map += ".r.0000r.";
            newAtom.map += ".........";
            break;
        
        case 5:
            newAtom.map += ".00000hhh";
            newAtom.map += "...rr0.r.";
            newAtom.map += ".........";
            newAtom.map += "...0u....";
            newAtom.map += ".0i...0..";
            newAtom.map += ".........";
            break;
        
        case 6:
            newAtom.map += "XXX......";
            newAtom.map += ".........";
            newAtom.map += "..00..0..";
            newAtom.map += "..0rr.0..";
            newAtom.map += "..0uri0..";
            newAtom.map += "..00000..";
            break;
        
        case 7:
            newAtom.map += "0000.00..";
            newAtom.map += ".r0......";
            newAtom.map += ".r0...r..";
            newAtom.map += "..0......";
            newAtom.map += "......ui0";
            newAtom.map += "...0.0000";
            break;
        
        case 8:
            newAtom.map += "......0u.";
            newAtom.map += ".r....=ir";
            newAtom.map += ".r....000";
            newAtom.map += "0000.....";
            newAtom.map += "0000..000";
            newAtom.map += "0000..000";
            break;
        
        case 9:
            newAtom.map += ".........";
            newAtom.map += "0.....u0.";
            newAtom.map += ".r.0i....";
            newAtom.map += ".......0.";
            newAtom.map += "..r...0r.";
            newAtom.map += "..0......";
            break;
        
        case 10:
            newAtom.map += ".....00..";
            newAtom.map += ".r0..r0..";
            newAtom.map += "...u.....";
            newAtom.map += ".i.X.....";
            newAtom.map += "0.....00.";
            newAtom.map += "......r0.";
            break;
        
        case 11:
            newAtom.map += "...0...0.";
            newAtom.map += ".0...0r..";
            newAtom.map += "...h...u0";
            newAtom.map += "....r..i0";
            newAtom.map += "..r..0h..";
            newAtom.map += "..0......";
            break;
        
        case 12:
            newAtom.map += "0........";
            newAtom.map += "....0.u00";
            newAtom.map += "0r.......";
            newAtom.map += "...i.0r..";
            newAtom.map += ".0.0r....";
            newAtom.map += ".........";
            break;
        
        case 13:
            newAtom.map += ".........";
            newAtom.map += "..XXXX...";
            newAtom.map += "..rr.iX...";
            newAtom.map += "........X";
            newAtom.map += "..uXX..rx";
            newAtom.map += ".........";
            break;
        
        case 14:
            newAtom.map += "00.....00";
            newAtom.map += "00..r..00";
            newAtom.map += "...riu...";
            newAtom.map += "....r....";
            newAtom.map += "00.....00";
            newAtom.map += "00.....00";
            break;
        
        case 15:
            newAtom.map += ".........";
            newAtom.map += ".....r00.";
            newAtom.map += "0.0:.i0u.";
            newAtom.map += "..0:.r0..";
            newAtom.map += "..0:.r0..";
            newAtom.map += ".........";
            break;
        
        case 16:
            newAtom.map += "..0ru0...";
            newAtom.map += "..0G00r..";
            newAtom.map += ".........";
            newAtom.map += ".0i0.r...";
            newAtom.map += ".000=....";
            newAtom.map += ".........";
            break;
        
        case 17:
            newAtom.map += ".........";
            newAtom.map += "..Cr.....";
            newAtom.map += "..Ci.rCC.";
            newAtom.map += "......CC.";
            newAtom.map += ".CCCC....";
            newAtom.map += ".CruC....";
            break;
        
        case 18:
            newAtom.map += "..0......";
            newAtom.map += "..u...i0.";
            newAtom.map += "0....r0..";
            newAtom.map += "...0.....";
            newAtom.map += "0r...r.0.";
            newAtom.map += "....00...";
            break;
        
        case 19:
            newAtom.map += ".......0.";
            newAtom.map += "000..r...";
            newAtom.map += ".ua..0r..";
            newAtom.map += "..0..r...";
            newAtom.map += "000...i0.";
            newAtom.map += "....0....";
            break;
        
        case 20:
            newAtom.map += "........0";
            newAtom.map += "..XXXrX..";
            newAtom.map += "..uiXrX..";
            newAtom.map += "....XrX..";
            newAtom.map += "..0......";
            newAtom.map += "......0..";
            break;
        
        case 21:
            newAtom.map += ".........";
            newAtom.map += ".00..r0..";
            newAtom.map += "000u.....";
            newAtom.map += ".r.r.h...";
            newAtom.map += "..i00....";
            newAtom.map += ".........";
            break;
        
        case 22:
            newAtom.maxResources = true;
            newAtom.leanLeft = true;
            newAtom.map += "......0..";
            newAtom.map += ".r...r0i.";
            newAtom.map += "00:00....";
            newAtom.map += "0.r.0....";
            newAtom.map += "0.u.0r0..";
            newAtom.map += "00000....";
            break;
        
        case 23:
            newAtom.leanLeft = true;
            newAtom.map += ".........";
            newAtom.map += "..0....i.";
            newAtom.map += ".r...00:0";
            newAtom.map += "000000.r.";
            newAtom.map += "..r....u.";
            newAtom.map += "....0....";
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
    
    var mirror = scrIRandomRange(1, 4);
    
    if (mirror == 2 || mirror == 4)
        newAtom.map = scr48_MirrorMapHorizontal(newAtom.map);
    
    if (mirror == 3 || mirror == 4)
        newAtom.map = scr48_MirrorMapVertical(newAtom.map);
    
    return newAtom;
}
