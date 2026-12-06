function scr48_GeneratePrizeAtom(arg0, arg1, arg2, arg3)
{
    newAtom = scr48_InitAtom();
    newAtom.gateType = arg2;
    newAtom.gateItem = arg0;
    newAtom.jutOut = true;
    newAtom.jutDirection = arg1;
    
    if (arg1 == GATE_SOUTH)
    {
        var atomNum = scrIRandomRange(1, 3);
        
        if (arg0 == ITEM_BOOMERANG && !arg3)
            atomNum = 4;
        
        if (atomNum == 1)
        {
            newAtom.map += ".........";
            newAtom.map += "0.......0";
            newAtom.map += "000.*...0";
            newAtom.map += "000...000";
            newAtom.map += "000000000";
            newAtom.map += "000000000";
        }
        
        if (atomNum == 2)
        {
            newAtom.map += ".........";
            newAtom.map += "0.......0";
            newAtom.map += "00...0..0";
            newAtom.map += "0e.0.*..0";
            newAtom.map += "00....000";
            newAtom.map += "000000000";
        }
        
        if (atomNum == 3)
        {
            newAtom.map += ".........";
            newAtom.map += "0.......0";
            newAtom.map += "0..0..000";
            newAtom.map += "0.00..0*0";
            newAtom.map += "0rr.....0";
            newAtom.map += "000000000";
        }
        
        if (atomNum == 4)
        {
            newAtom.map += ".........";
            newAtom.map += "........0";
            newAtom.map += "HHHHH..00";
            newAtom.map += "0.*HH..00";
            newAtom.map += "0..HH..00";
            newAtom.map += "000HH0000";
        }
        
        var roll = scrChoose(0, 1);
        
        if (roll == 1)
            newAtom.map = scr48_MirrorMapHorizontal(newAtom.map);
    }
    
    if (arg1 == GATE_NORTH)
    {
        var atomNum = scrIRandomRange(1, 3);
        
        if (arg0 == ITEM_BOOMERANG && !arg3)
            atomNum = 4;
        
        if (atomNum == 1)
        {
            newAtom.map += "MMMM..MMM";
            newAtom.map += "MMM....*M";
            newAtom.map += "MM.e....M";
            newAtom.map += "MM.....MM";
            newAtom.map += "M.......M";
            newAtom.map += ".........";
        }
        
        if (atomNum == 2)
        {
            newAtom.map += "00HH*HHHH";
            newAtom.map += "HHHH.HHHH";
            newAtom.map += "HHHH.HHHH";
            newAtom.map += "HHH...HHr";
            newAtom.map += ".e.......";
            newAtom.map += ".........";
        }
        
        if (atomNum == 3)
        {
            roll = scrChoose(RARE, EXTRA_RARE);
            newAtom.resourceType = rarityRes[roll];
            newAtom.maxResources = true;
            newAtom.map += "..*.000r0";
            newAtom.map += "....000r0";
            newAtom.map += "..00000:0";
            newAtom.map += ".........";
            newAtom.map += ".......e.";
            newAtom.map += ".........";
        }
        
        if (atomNum == 4)
        {
            newAtom.map += "MMMMMMMMM";
            newAtom.map += "e..HH.*HH";
            newAtom.map += "...HH..HH";
            newAtom.map += "...HHHHHH";
            newAtom.map += ".........";
            newAtom.map += ".........";
        }
        
        var roll = scrChoose(0, 1);
        
        if (roll == 1)
            newAtom.map = scr48_MirrorMapHorizontal(newAtom.map);
    }
    
    if (arg1 == GATE_EAST)
    {
        var atomNum = scrIRandomRange(1, 3);
        
        if (arg0 == ITEM_BOOMERANG && !arg3)
            atomNum = 4;
        
        if (atomNum == 1)
        {
            newAtom.map += ".00000000";
            newAtom.map += "..XX*XXX0";
            newAtom.map += "........0";
            newAtom.map += "..0r.e0.0";
            newAtom.map += ".......r0";
            newAtom.map += ".00000000";
        }
        
        if (atomNum == 2)
        {
            newAtom.map += ".00000000";
            newAtom.map += ".....err0";
            newAtom.map += "...000rr0";
            newAtom.map += ".....00*0";
            newAtom.map += "..0.....0";
            newAtom.map += ".00000000";
        }
        
        if (atomNum == 3)
        {
            newAtom.map += ".00000000";
            newAtom.map += "..0*....0";
            newAtom.map += "..0...0.0";
            newAtom.map += "..00000r0";
            newAtom.map += "...r.r..0";
            newAtom.map += ".00000000";
        }
        
        if (atomNum == 4)
        {
            newAtom.map += ".....HHHH";
            newAtom.map += ".....HH..";
            newAtom.map += ".....HH*.";
            newAtom.map += ".....HHHH";
            newAtom.map += ".....HHHH";
            newAtom.map += ".......r.";
        }
        
        if (arg2 != GATE_TO_DUNGEON)
        {
            var roll = scrChoose(0, 1);
            
            if (roll == 1)
                newAtom.map = scr48_MirrorMapVertical(newAtom.map);
        }
    }
    
    if (arg1 == GATE_WEST)
    {
        var atomNum = scrIRandomRange(1, 3);
        
        if (arg0 == ITEM_BOOMERANG && !arg3)
            atomNum = 4;
        
        if (atomNum == 1)
        {
            newAtom.map += "hhhhhhh..";
            newAtom.map += "h....*h..";
            newAtom.map += "h.hh..h..";
            newAtom.map += "h.hhhhh..";
            newAtom.map += "h........";
            newAtom.map += "hhhhhhh..";
        }
        
        if (atomNum == 2)
        {
            newAtom.map += "MMMM.....";
            newAtom.map += "000......";
            newAtom.map += "00*......";
            newAtom.map += "00..00...";
            newAtom.map += "r0000....";
            newAtom.map += "......e..";
        }
        
        if (atomNum == 3)
        {
            newAtom.map += "00..CC...";
            newAtom.map += "0...CC...";
            newAtom.map += "*........";
            newAtom.map += ".........";
            newAtom.map += "000......";
            newAtom.map += "000..e...";
        }
        
        if (atomNum == 4)
        {
            newAtom.map += "XXX..H...";
            newAtom.map += "X.*..H...";
            newAtom.map += "X....H...";
            newAtom.map += "....HH...";
            newAtom.map += ".e..H....";
            newAtom.map += "....H....";
        }
        
        if (arg2 != GATE_TO_DUNGEON)
        {
            var roll = scrChoose(0, 1);
            
            if (roll == 1)
                newAtom.map = scr48_MirrorMapVertical(newAtom.map);
        }
    }
    
    return newAtom;
}
