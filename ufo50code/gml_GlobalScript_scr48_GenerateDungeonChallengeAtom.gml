function scr48_GenerateDungeonChallengeAtom(arg0)
{
    var newAtom = scr48_InitAtom();
    newAtom.gateItem = arg0;
    var atomNum;
    
    if (arg0 == ITEM_SHRINK_RAY)
        atomNum = scrChoose(1, 2, 3, 4, 5, 6, 10, 20, 22, 23, 24);
    
    if (arg0 == ITEM_PULSE_DEVICE)
        atomNum = scrChoose(1, 6, 7, 8, 9, 11, 12, 20, 22, 23, 25, 26);
    
    if (arg0 == ITEM_HAZARD_BOOTS)
        atomNum = scrChoose(2, 7, 13, 14, 15, 16, 21, 27);
    
    if (arg0 == ITEM_BOOMERANG)
        atomNum = scrChoose(6, 10, 13, 22, 23);
    
    if (arg0 == ITEM_BAIT)
        atomNum = scrChoose(3, 8, 9, 14, 17, 18, 21, 22, 23, 28);
    
    if (arg0 == ITEM_NAIL_GUN)
        atomNum = scrChoose(4, 6, 11, 15, 17, 19, 22, 23, 29);
    
    if (arg0 == ITEM_BOMB)
        atomNum = scrChoose(5, 12, 16, 18, 19, 20, 21, 30);
    
    switch (atomNum)
    {
        case 1:
            newAtom.map += "XX.....XX";
            newAtom.map += ".X.XXXGX.";
            newAtom.map += ".X%X...e.";
            newAtom.map += ".X....X..";
            newAtom.map += ".........";
            newAtom.map += ".........";
            break;
        
        case 2:
            newAtom.map += "X..XXX.XX";
            newAtom.map += "hhhh.X...";
            newAtom.map += "h....XXX%";
            newAtom.map += ".......e.";
            newAtom.map += ".X.....X.";
            newAtom.map += ".........";
            break;
        
        case 3:
            newAtom.map += ".XX..X%X.";
            newAtom.map += ".....XeX.";
            newAtom.map += "aXXXXX.XX";
            newAtom.map += "...0.....";
            newAtom.map += ".0.....0.";
            newAtom.map += ".........";
            break;
        
        case 4:
            newAtom.map += "CCCXX.CC.";
            newAtom.map += "C..XX....";
            newAtom.map += "...XX..%X";
            newAtom.map += ".e.XXXX%X";
            newAtom.map += ".C.......";
            newAtom.map += ".........";
            break;
        
        case 5:
            newAtom.map += ".00000000";
            newAtom.map += "..0...e..";
            newAtom.map += "0:00.....";
            newAtom.map += "0:0.....0";
            newAtom.map += "......000";
            newAtom.map += ".........";
            break;
        
        case 6:
            newAtom.map += "00:00.00:";
            newAtom.map += "..e00..e:";
            newAtom.map += "e0....0.:";
            newAtom.map += "....=...:";
            newAtom.map += ".........";
            newAtom.map += ".........";
            break;
        
        case 7:
            newAtom.resourceType = rarityRes[scrChoose(RARE, EXTRA_RARE)];
            newAtom.maxResources = true;
            newAtom.map += "XXGXXXhhX";
            newAtom.map += ".......e.";
            newAtom.map += "XXX....X.";
            newAtom.map += "rrG......";
            newAtom.map += "XXX..X..";
            newAtom.map += ".........";
            break;
        
        case 8:
            newAtom.map += "X.XXXXGGX";
            newAtom.map += "..X......";
            newAtom.map += "..a....e.";
            newAtom.map += "XXX....X.";
            newAtom.map += ".....X...";
            newAtom.map += ".........";
            break;
        
        case 9:
            newAtom.map += "00000.0.0";
            newAtom.map += "..e...e..";
            newAtom.map += "e....e...";
            newAtom.map += "........e";
            newAtom.map += "0..0000.0";
            newAtom.map += ".........";
            break;
        
        case 10:
            newAtom.resourceType = rarityRes[scrChoose(RARE, EXTRA_RARE)];
            newAtom.maxResources = true;
            newAtom.map += "00...0..0";
            newAtom.map += "..e....e.";
            newAtom.map += ".00.00:0.";
            newAtom.map += "e...0rr0.";
            newAtom.map += "....0000.";
            newAtom.map += ".........";
        
        case 11:
            newAtom.map += "XGXXXXGX.";
            newAtom.map += ".......X.";
            newAtom.map += ".eC....Xe";
            newAtom.map += "..C....CC";
            newAtom.map += "..CC....C";
            newAtom.map += ".........";
            break;
        
        case 12:
            newAtom.map += ".000..00.";
            newAtom.map += "...e...r.";
            newAtom.map += "0G000....";
            newAtom.map += "....00000";
            newAtom.map += ".........";
            newAtom.map += ".........";
        
        case 13:
            newAtom.resourceType = rarityRes[scrChoose(RARE, EXTRA_RARE)];
            newAtom.maxResources = true;
            newAtom.map += "hhh..0hhh";
            newAtom.map += "rrhe.00hh";
            newAtom.map += "hhh...0hh";
            newAtom.map += "..e...0hh";
            newAtom.map += "..0...0hh";
            newAtom.map += ".........";
        
        case 14:
            newAtom.map += "XXhXXXaXX";
            newAtom.map += "XXhX.....";
            newAtom.map += ".....e.X.";
            newAtom.map += ".....X...";
            newAtom.map += "..X......";
            newAtom.map += ".........";
        
        case 15:
            newAtom.map += "hChhhhCCC";
            newAtom.map += "hhh....CC";
            newAtom.map += "......e..";
            newAtom.map += "......CC.";
            newAtom.map += "..C......";
            newAtom.map += ".........";
        
        case 16:
            newAtom.map += ".......0h";
            newAtom.map += "..000000h";
            newAtom.map += "000......";
            newAtom.map += ".e.....0.";
            newAtom.map += "..0..h...";
            newAtom.map += ".........";
        
        case 17:
            newAtom.map += ".........";
            newAtom.map += "XaXaXX.C.";
            newAtom.map += "..X..X..e";
            newAtom.map += ".....XCCC";
            newAtom.map += ".........";
            newAtom.map += ".........";
            break;
        
        case 18:
            newAtom.map += "...000...";
            newAtom.map += "0....00r.";
            newAtom.map += "........0";
            newAtom.map += "..000a000";
            newAtom.map += "000......";
            newAtom.map += ".........";
            break;
        
        case 19:
            newAtom.map += ".0...C.0.";
            newAtom.map += "...CCC....";
            newAtom.map += "00.CC0..e";
            newAtom.map += "0000..000";
            newAtom.map += ".r0.....C";
            newAtom.map += ".........";
            break;
        
        case 20:
            newAtom.map += "00.....00";
            newAtom.map += ".0.000G0.";
            newAtom.map += ".0:0...e.";
            newAtom.map += "......0..";
            newAtom.map += ".........";
            newAtom.map += ".........";
            break;
        
        case 21:
            newAtom.map += "00h000a00";
            newAtom.map += "00h0.....";
            newAtom.map += ".....e.0.";
            newAtom.map += ".....0...";
            newAtom.map += "..0......";
            newAtom.map += ".........";
        
        case 22:
            newAtom.maxEnemies = true;
            newAtom.map += "00000.000";
            newAtom.map += "......e..";
            newAtom.map += ".e0...0.e";
            newAtom.map += "....0....";
            newAtom.map += ".0.....0.";
            newAtom.map += ".........";
            break;
        
        case 23:
            newAtom.maxEnemies = true;
            newAtom.map += "X.XXXXXXX";
            newAtom.map += "..e....e.";
            newAtom.map += "..X...XX.";
            newAtom.map += "e.X....X.";
            newAtom.map += "....X....";
            newAtom.map += ".........";
            break;
        
        case 24:
            newAtom.map += "XXXXXXX.X";
            newAtom.map += "..e....e.";
            newAtom.map += "....X%XXX";
            newAtom.map += "....X...r";
            newAtom.map += "X%XXXXX..";
            newAtom.map += ".........";
            break;
        
        case 25:
            newAtom.map += ".XXXXXXXX";
            newAtom.map += ".........";
            newAtom.map += "..XX.....";
            newAtom.map += ".XXXGXXX.";
            newAtom.map += "XX.....XX";
            newAtom.map += ".........";
            break;
        
        case 26:
            newAtom.maxEnemies = true;
            newAtom.map += "0000000.0";
            newAtom.map += ".e.....e.";
            newAtom.map += "...e....e";
            newAtom.map += "e......e.";
            newAtom.map += ".........";
            newAtom.map += ".........";
            break;
        
        case 27:
            newAtom.map += "00h0000h0";
            newAtom.map += "ehhhhhhhe";
            newAtom.map += "hhhh0hhhh";
            newAtom.map += "hhhh.hhhh";
            newAtom.map += "...0.0...";
            newAtom.map += ".........";
            break;
        
        case 28:
            newAtom.map += ".e...XXXX";
            newAtom.map += ".....Xrr.";
            newAtom.map += "XXXaXX...";
            newAtom.map += "e....XXX.";
            newAtom.map += ".........";
            newAtom.map += ".........";
            break;
        
        case 29:
            newAtom.map += "CCCCCCCCC";
            newAtom.map += ".e.C....e";
            newAtom.map += "..CC..eC.";
            newAtom.map += "......C..";
            newAtom.map += ".C.......";
            newAtom.map += ".........";
            break;
        
        case 30:
            newAtom.map += "000000000";
            newAtom.map += "000000000";
            newAtom.map += "000000000";
            newAtom.map += "......000";
            newAtom.map += ".h.......";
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
