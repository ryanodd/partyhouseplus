function scr48_GenerateEnemyAtom()
{
    var newAtom = scr48_InitAtom();
    var atomNum = scrIRandomRange(1, 16);
    
    switch (atomNum)
    {
        case 1:
            newAtom.map += "0........";
            newAtom.map += ".......r.";
            newAtom.map += "0000e....";
            newAtom.map += "0r....00.";
            newAtom.map += "0r....iu0";
            newAtom.map += "00.000000";
            break;
        
        case 2:
            newAtom.map += ".........";
            newAtom.map += ".....u...";
            newAtom.map += ".h.0:0i..";
            newAtom.map += ".h.e:0r..";
            newAtom.map += "......e..";
            newAtom.map += ".........";
            break;
        
        case 3:
            newAtom.map += ".........";
            newAtom.map += "..00e....";
            newAtom.map += ".ihh..0..";
            newAtom.map += ".....u0..";
            newAtom.map += ".r.0000r.";
            newAtom.map += ".........";
            break;
        
        case 4:
            newAtom.map += "......0..";
            newAtom.map += ".u....0i.";
            newAtom.map += "...e..0:0";
            newAtom.map += "0000.....";
            newAtom.map += "0000..000";
            newAtom.map += "0000..000";
            break;
        
        case 5:
            newAtom.map += ".........";
            newAtom.map += "0..e..u0.";
            newAtom.map += ".r.0.....";
            newAtom.map += ".....ei0.";
            newAtom.map += "..e...0r.";
            newAtom.map += ".r0......";
            break;
        
        case 6:
            newAtom.map += ".......00";
            newAtom.map += "..0..r.r0";
            newAtom.map += "..i..0...";
            newAtom.map += "..e..0e..";
            newAtom.map += ".00...u0.";
            newAtom.map += ".........";
            break;
        
        case 7:
            newAtom.map += "000.00.00";
            newAtom.map += ".ir....u.";
            newAtom.map += "......e..";
            newAtom.map += ".000.....";
            newAtom.map += ".00e..0r.";
            newAtom.map += "......00.";
            break;
        
        case 8:
            newAtom.map += "0000.....";
            newAtom.map += "00ui.....";
            newAtom.map += "0000..e..";
            newAtom.map += ".........";
            newAtom.map += "0....rr..";
            newAtom.map += "0........";
            break;
        
        case 9:
            newAtom.map += "...0.0...";
            newAtom.map += "..e...i0.";
            newAtom.map += ".0...0u..";
            newAtom.map += "...0..e..";
            newAtom.map += ".0.e..0..";
            newAtom.map += ".........";
            break;
        
        case 10:
            newAtom.map += "000...000";
            newAtom.map += ".r.....i0";
            newAtom.map += "...000e..";
            newAtom.map += "..e00u...";
            newAtom.map += ".........";
            newAtom.map += "..rr.....";
            break;
        
        case 11:
            newAtom.map += ".........";
            newAtom.map += "0........";
            newAtom.map += "0.e0000i.";
            newAtom.map += "0.00re00.";
            newAtom.map += "..0rur.0.";
            newAtom.map += "..0000.0.";
            break;
        
        case 12:
            newAtom.map += ".........";
            newAtom.map += "..00e....";
            newAtom.map += "..r0..ri.";
            newAtom.map += "..e...00.";
            newAtom.map += "..0..u00.";
            newAtom.map += ".........";
            break;
        
        case 13:
            newAtom.map += "...0000..";
            newAtom.map += "....rr0..";
            newAtom.map += "..e...0i.";
            newAtom.map += ".....r0..";
            newAtom.map += "..u....e.";
            newAtom.map += "...00....";
            break;
        
        case 14:
            newAtom.map += ".........";
            newAtom.map += "...00e...";
            newAtom.map += ".0a000r..";
            newAtom.map += ".....u...";
            newAtom.map += "..r0i..e.";
            newAtom.map += "..00.....";
            break;
        
        case 15:
            newAtom.map += ".........";
            newAtom.map += ".00....e.";
            newAtom.map += ".00...000";
            newAtom.map += ".0e...000";
            newAtom.map += ".0i....au";
            newAtom.map += ".......0.";
            break;
        
        case 16:
            newAtom.map += ".........";
            newAtom.map += ".u...0i..";
            newAtom.map += "0..e00r..";
            newAtom.map += "0r.0000e.";
            newAtom.map += "0...a00..";
            newAtom.map += ".........";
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
