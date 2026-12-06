function scr48_GenerateDungeonPrizeAtom()
{
    var newAtom = scr48_InitAtom();
    newAtom.itemType = ITEM_MAP;
    var atomNum = scrIRandomRange(1, 3);
    
    if (dungeonItems[0] == ITEM_BOOMERANG || dungeonItems[1] == ITEM_BOOMERANG)
        atomNum = 4;
    
    switch (atomNum)
    {
        case 1:
            newAtom.map += "000000000";
            newAtom.map += "00000i000";
            newAtom.map += "..e.....e";
            newAtom.map += ".000.....";
            newAtom.map += ".00......";
            newAtom.map += ".........";
            break;
        
        case 2:
            newAtom.map += "...00000.";
            newAtom.map += ".i.000e..";
            newAtom.map += "e........";
            newAtom.map += "0000000..";
            newAtom.map += ".........";
            newAtom.map += ".........";
            break;
        
        case 3:
            newAtom.map += ".e.000.e.";
            newAtom.map += "...0i0...";
            newAtom.map += ".........";
            newAtom.map += ".0.....0.";
            newAtom.map += ".........";
            newAtom.map += ".........";
            break;
        
        case 4:
            newAtom.map += "XXHH...HX";
            newAtom.map += ".eHH.i.HH";
            newAtom.map += "...HHHHHH";
            newAtom.map += "......e..";
            newAtom.map += ".X...XX..";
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
