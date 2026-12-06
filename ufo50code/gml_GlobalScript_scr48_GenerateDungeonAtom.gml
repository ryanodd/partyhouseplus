function scr48_GenerateDungeonAtom()
{
    var newAtom = scr48_InitAtom();
    var atomNum = scrIRandomRange(1, 12);
    
    switch (atomNum)
    {
        case 1:
            newAtom.map += "00e000000";
            newAtom.map += ".........";
            newAtom.map += "......0e.";
            newAtom.map += ".0....0..";
            newAtom.map += ".........";
            newAtom.map += ".........";
            break;
        
        case 2:
            newAtom.map += "000000e00";
            newAtom.map += ".........";
            newAtom.map += ".e....0..";
            newAtom.map += ".......e.";
            newAtom.map += ".0.....0.";
            newAtom.map += ".........";
            break;
        
        case 3:
            newAtom.map += "0000.0000";
            newAtom.map += ".e.0.e...";
            newAtom.map += "...000...";
            newAtom.map += ".........";
            newAtom.map += "..00000.0";
            newAtom.map += ".........";
            break;
        
        case 4:
            newAtom.map += "0e0000000";
            newAtom.map += ".........";
            newAtom.map += "...00..e.";
            newAtom.map += "...0000...";
            newAtom.map += ".........";
            newAtom.map += ".........";
            break;
        
        case 5:
            newAtom.map += "0000000e0";
            newAtom.map += "000......";
            newAtom.map += "0000.e...";
            newAtom.map += "000.....0";
            newAtom.map += "......000";
            newAtom.map += ".........";
            break;
        
        case 6:
            newAtom.map += "00.00e000";
            newAtom.map += "...00.000";
            newAtom.map += "..e00...0";
            newAtom.map += "....0...0";
            newAtom.map += ".........";
            newAtom.map += ".........";
            break;
        
        case 7:
            newAtom.map += "XX.XXXXeX";
            newAtom.map += ".........";
            newAtom.map += ".eX....X.";
            newAtom.map += ".........";
            newAtom.map += ".....X...";
            newAtom.map += ".........";
            break;
        
        case 8:
            newAtom.map += "000e00000";
            newAtom.map += "..G......";
            newAtom.map += ".00....e.";
            newAtom.map += ".00....0.";
            newAtom.map += ".....0...";
            newAtom.map += ".........";
            break;
        
        case 9:
            newAtom.map += "00000.0e0";
            newAtom.map += ".........";
            newAtom.map += ".e.....hh";
            newAtom.map += "..00000hh";
            newAtom.map += ".........";
            newAtom.map += ".........";
            break;
        
        case 10:
            newAtom.map += "0000000e0";
            newAtom.map += "........0";
            newAtom.map += ".e0.....e";
            newAtom.map += "..0..000.";
            newAtom.map += "..00.....";
            newAtom.map += ".........";
            break;
        
        case 11:
            newAtom.map += "0.000000c";
            newAtom.map += ".e0....cc";
            newAtom.map += "......ccc";
            newAtom.map += "....e..cc";
            newAtom.map += "....0....";
            newAtom.map += ".........";
            break;
        
        case 12:
            newAtom.map += "000000.00";
            newAtom.map += ".e.0..eh.";
            newAtom.map += "...hh....";
            newAtom.map += ".0....0hh";
            newAtom.map += ".h....0..";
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
    
    if (scrChoose(0, 1) == 1)
        newAtom.map = scr48_MirrorMapHorizontal(newAtom.map);
    
    return newAtom;
}
