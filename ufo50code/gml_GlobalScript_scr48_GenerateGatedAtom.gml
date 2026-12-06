function scr48_GenerateGatedAtom(arg0, arg1, arg2, arg3)
{
    newAtom = scr48_InitAtom();
    newAtom.gateType = arg2;
    newAtom.gateItem = arg0;
    
    if (!arg3)
    {
        if (arg1 == GATE_MIDDLE)
        {
            if (arg0 == ITEM_SHRINK_RAY)
            {
                newAtom.map += "......u..";
                newAtom.map += "0.rXXXX..";
                newAtom.map += "...X*.Xi.";
                newAtom.map += "..eX..X..";
                newAtom.map += "...XX%X..";
                newAtom.map += ".0.......";
            }
            
            if (arg0 == ITEM_PULSE_DEVICE)
            {
                newAtom.map += "XXXX.....";
                newAtom.map += "X.*X.u...";
                newAtom.map += "XXGX.ri..";
                newAtom.map += ".........";
                newAtom.map += ".0..e00..";
                newAtom.map += "....00...";
            }
            
            if (arg0 == ITEM_HAZARD_BOOTS)
            {
                newAtom.map += "....hh...";
                newAtom.map += ".ihhhhh..";
                newAtom.map += ".hhh*hh.0";
                newAtom.map += ".r0hhh..0";
                newAtom.map += "....hh0u.";
                newAtom.map += ".........";
            }
            
            if (arg0 == ITEM_BOOMERANG)
            {
                newAtom.map += "..00u....";
                newAtom.map += "..0HHHH..";
                newAtom.map += "r.HH.*H..";
                newAtom.map += "..HHHHH..";
                newAtom.map += "..i......";
                newAtom.map += ".0...00..";
            }
            
            if (arg0 == ITEM_BAIT)
            {
                newAtom.map += ".........";
                newAtom.map += "..rXXX00.";
                newAtom.map += "...X*X00.";
                newAtom.map += "...XaXi..";
                newAtom.map += ".u.......";
                newAtom.map += ".000.....";
            }
            
            if (arg0 == ITEM_NAIL_GUN)
            {
                newAtom.map += "....Cr...";
                newAtom.map += "...iCC...";
                newAtom.map += ".CCr..e..";
                newAtom.map += "C*CC...C.";
                newAtom.map += "C..C..u..";
                newAtom.map += "CCC......";
            }
            
            if (arg0 == ITEM_BOMB)
            {
                newAtom.map += ".........";
                newAtom.map += "..00000..";
                newAtom.map += ".00.*00..";
                newAtom.map += ".00000i..";
                newAtom.map += "...r.u...";
                newAtom.map += ".........";
            }
            
            var mirror = scrIRandomRange(1, 4);
            
            if (mirror == 2 || mirror == 4)
                newAtom.map = scr48_MirrorMapHorizontal(newAtom.map);
            
            if ((mirror == 3 || mirror == 4) && arg2 != GATE_TO_DUNGEON)
                newAtom.map = scr48_MirrorMapVertical(newAtom.map);
        }
        
        if (arg1 == GATE_SOUTH)
        {
            if (arg0 == ITEM_SHRINK_RAY)
            {
                newAtom.map += ".....0...";
                newAtom.map += ".0i......";
                newAtom.map += "......e0.";
                newAtom.map += "..X%X.0r.";
                newAtom.map += ".uX.X....";
                newAtom.map += "XXXvXXXXX";
            }
            
            if (arg0 == ITEM_PULSE_DEVICE)
            {
                newAtom.map += "..0......";
                newAtom.map += "..i...0..";
                newAtom.map += "..0e..0r.";
                newAtom.map += ".........";
                newAtom.map += "0u.XGX...";
                newAtom.map += "...XvX...";
            }
            
            if (arg0 == ITEM_HAZARD_BOOTS)
            {
                newAtom.map += "..00.....";
                newAtom.map += ".....i0..";
                newAtom.map += ".u0......";
                newAtom.map += "....hhhh.";
                newAtom.map += ".r00hhhh.";
                newAtom.map += ".000vvhh.";
            }
            
            if (arg0 == ITEM_BOOMERANG)
            {
                newAtom.map += ".........";
                newAtom.map += "..00000..";
                newAtom.map += "...i00u..";
                newAtom.map += "....e....";
                newAtom.map += "......r..";
                newAtom.map += "..vv.....";
            }
            
            if (arg0 == ITEM_BAIT)
            {
                newAtom.map += ".........";
                newAtom.map += "..00i..0.";
                newAtom.map += "..00..u..";
                newAtom.map += ".........";
                newAtom.map += ".r0...XXX";
                newAtom.map += "......avX";
            }
            
            if (arg0 == ITEM_NAIL_GUN)
            {
                newAtom.map += ".........";
                newAtom.map += "..r.uCCC.";
                newAtom.map += "..C....r.";
                newAtom.map += "......iC.";
                newAtom.map += "..CCC....";
                newAtom.map += "..CvC....";
            }
            
            if (arg0 == ITEM_BOMB)
            {
                newAtom.map += "...00....";
                newAtom.map += "...00r...";
                newAtom.map += ".r...ie..";
                newAtom.map += ".........";
                newAtom.map += ".0000u0..";
                newAtom.map += "00vv000..";
            }
            
            if (scrChoose(0, 1) == 1)
                newAtom.map = scr48_MirrorMapHorizontal(newAtom.map);
        }
        
        if (arg1 == GATE_NORTH)
        {
            if (arg0 == ITEM_SHRINK_RAY)
            {
                newAtom.map += "XXiuXXX^X";
                newAtom.map += "....rXX%X";
                newAtom.map += ".Xe..xX%X";
                newAtom.map += ".x....e..";
                newAtom.map += "....X....";
                newAtom.map += ".........";
            }
            
            if (arg0 == ITEM_PULSE_DEVICE)
            {
                newAtom.map += ".X.^.G.u.";
                newAtom.map += ".X..XX...";
                newAtom.map += ".XXGXr...";
                newAtom.map += "........0";
                newAtom.map += "..e..00i0";
                newAtom.map += ".....0000";
            }
            
            if (arg0 == ITEM_HAZARD_BOOTS)
            {
                newAtom.map += ".huhh^hhh";
                newAtom.map += ".hhhhhhhh";
                newAtom.map += "..hhhhhi.";
                newAtom.map += "0..rhh0..";
                newAtom.map += "..h......";
                newAtom.map += ".00...00.";
            }
            
            if (arg0 == ITEM_BOOMERANG)
            {
                newAtom.map += ".i....^..";
                newAtom.map += ".000..e..";
                newAtom.map += ".0u0.....";
                newAtom.map += ".0:0.....";
                newAtom.map += ".....r0..";
                newAtom.map += "....000..";
            }
            
            if (arg0 == ITEM_BAIT)
            {
                newAtom.map += "CuX^^XX..";
                newAtom.map += "C.X..XXr.";
                newAtom.map += "CCX...a..";
                newAtom.map += "..XXXXX..";
                newAtom.map += "..i......";
                newAtom.map += ".0..00...";
            }
            
            if (arg0 == ITEM_NAIL_GUN)
            {
                newAtom.map += ".C^^CC^Ci";
                newAtom.map += ".CCCCCCC.";
                newAtom.map += ".rCCC....";
                newAtom.map += ".....e.C.";
                newAtom.map += ".CC....u.";
                newAtom.map += ".CC......";
            }
            
            if (arg0 == ITEM_BOMB)
            {
                newAtom.map += "000^^^^00";
                newAtom.map += "000000000";
                newAtom.map += ".r0000u0i";
                newAtom.map += "...e.000.";
                newAtom.map += "0u.......";
                newAtom.map += "00.......";
            }
            
            if (scrChoose(0, 1) == 1)
                newAtom.map = scr48_MirrorMapHorizontal(newAtom.map);
        }
        
        if (arg1 == GATE_EAST)
        {
            if (arg0 == ITEM_SHRINK_RAY)
            {
                newAtom.map += "........X";
                newAtom.map += "......X%X";
                newAtom.map += "..e...X.>";
                newAtom.map += "..00iXX.X";
                newAtom.map += "..u...X.>";
                newAtom.map += "0.....XXX";
            }
            
            if (arg0 == ITEM_PULSE_DEVICE)
            {
                newAtom.map += ".........";
                newAtom.map += "...iXXXXX";
                newAtom.map += ".u.XX....";
                newAtom.map += ".r.G....>";
                newAtom.map += ".r.XXXGXX";
                newAtom.map += ".........";
            }
            
            if (arg0 == ITEM_HAZARD_BOOTS)
            {
                newAtom.map += "...00..rr";
                newAtom.map += "..u...000";
                newAtom.map += ".00...hhh";
                newAtom.map += ".00e..hh>";
                newAtom.map += "..i..hhhh";
                newAtom.map += ".......00";
            }
            
            if (arg0 == ITEM_BOOMERANG)
            {
                newAtom.map += "..0......";
                newAtom.map += "...r..0..";
                newAtom.map += "..XXe...u";
                newAtom.map += "........0";
                newAtom.map += ".0r..0i.>";
                newAtom.map += ".........";
            }
            
            if (arg0 == ITEM_BAIT)
            {
                newAtom.map += ".XX...XXX";
                newAtom.map += ".......a>";
                newAtom.map += "..u0...XX";
                newAtom.map += ".h......X";
                newAtom.map += "...0..i.X";
                newAtom.map += ".........";
            }
            
            if (arg0 == ITEM_NAIL_GUN)
            {
                newAtom.map += "......CCC";
                newAtom.map += "..i...CCr";
                newAtom.map += "..0e...C>";
                newAtom.map += ".......CC";
                newAtom.map += "0u.rr....";
                newAtom.map += "00.......";
            }
            
            if (arg0 == ITEM_BOMB)
            {
                newAtom.map += "....00000";
                newAtom.map += "....000..";
                newAtom.map += "....r0...";
                newAtom.map += "..e..000>";
                newAtom.map += "..0..u000";
                newAtom.map += ".....00ri";
            }
            
            if (arg2 != GATE_TO_DUNGEON)
            {
                if (scrChoose(0, 1) == 1)
                    newAtom.map = scr48_MirrorMapVertical(newAtom.map);
            }
        }
        
        if (arg1 == GATE_WEST)
        {
            if (arg0 == ITEM_SHRINK_RAY)
            {
                newAtom.map += "i........";
                newAtom.map += "%X..000..";
                newAtom.map += "%X.e0u0r0";
                newAtom.map += ".X..000..";
                newAtom.map += "<X.......";
                newAtom.map += "XX...0.0.";
            }
            
            if (arg0 == ITEM_PULSE_DEVICE)
            {
                newAtom.map += ".r.0.....";
                newAtom.map += "...0..e..";
                newAtom.map += "XX.0.....";
                newAtom.map += "<G.00.000";
                newAtom.map += "XX..u.0i.";
                newAtom.map += "......0..";
            }
            
            if (arg0 == ITEM_HAZARD_BOOTS)
            {
                newAtom.map += "hhi..CCC.";
                newAtom.map += "hhh..CuC.";
                newAtom.map += "<hhh.CC..";
                newAtom.map += "hhhh..e..";
                newAtom.map += "hhhhh....";
                newAtom.map += "hhr.....0";
            }
            
            if (arg0 == ITEM_BOOMERANG)
            {
                newAtom.map += "<........";
                newAtom.map += "..e..hhu0";
                newAtom.map += "i....hhr0";
                newAtom.map += "00.......";
                newAtom.map += "00...e.0.";
                newAtom.map += "00.......";
            }
            
            if (arg0 == ITEM_BAIT)
            {
                newAtom.map += "u......00";
                newAtom.map += "XXXX.....";
                newAtom.map += "<..a..0..";
                newAtom.map += "XXXX.....";
                newAtom.map += "r....0i..";
                newAtom.map += "........0";
            }
            
            if (arg0 == ITEM_NAIL_GUN)
            {
                newAtom.map += "..ih.uh..";
                newAtom.map += "...hhhh..";
                newAtom.map += "r........";
                newAtom.map += "CCCCCC...";
                newAtom.map += "<....CC..";
                newAtom.map += "XXXCCCC..";
            }
            
            if (arg0 == ITEM_BOMB)
            {
                newAtom.map += "....00..0";
                newAtom.map += "0u..=0..0";
                newAtom.map += "<0...0e..";
                newAtom.map += "00...00..";
                newAtom.map += "i..0r....";
                newAtom.map += "0..00....";
            }
            
            if (arg2 != GATE_TO_DUNGEON)
            {
                if (scrChoose(0, 1) == 1)
                    newAtom.map = scr48_MirrorMapVertical(newAtom.map);
            }
        }
    }
    else
    {
        clueMessage = "clue_dir_" + string(arg1) + "_item_" + string(arg0);
        
        if (arg1 == GATE_SOUTH)
        {
            if (arg0 == ITEM_SHRINK_RAY)
            {
                newAtom.map += ".........";
                newAtom.map += ".........";
                newAtom.map += ".h..00ir.";
                newAtom.map += ".hh.00u..";
                newAtom.map += ".rr......";
                newAtom.map += ".!!!!!!!.";
            }
            
            if (arg0 == ITEM_PULSE_DEVICE)
            {
                newAtom.map += ".........";
                newAtom.map += "..00.....";
                newAtom.map += "..hh.i0..";
                newAtom.map += "....ur0..";
                newAtom.map += ".r.0000r.";
                newAtom.map += "...!!!...";
            }
            
            if (arg0 == ITEM_BOOMERANG)
            {
                newAtom.map += ".....00..";
                newAtom.map += ".r0..r0..";
                newAtom.map += "...u.....";
                newAtom.map += ".i.X.....";
                newAtom.map += "0.....00.";
                newAtom.map += "...!..r0.";
            }
            
            if (arg0 == ITEM_NAIL_GUN)
            {
                newAtom.map += ".........";
                newAtom.map += "0.....u0.";
                newAtom.map += ".r.0i....";
                newAtom.map += ".......0.";
                newAtom.map += "..r...0r.";
                newAtom.map += "..0.!....";
            }
            
            if (arg0 == ITEM_BOMB)
            {
                newAtom.map += ".........";
                newAtom.map += ".00..r0..";
                newAtom.map += "000u.....";
                newAtom.map += ".r.r.h...";
                newAtom.map += "..i00....";
                newAtom.map += ".....!...";
            }
            
            if (scrChoose(0, 1) == 1)
                newAtom.map = scr48_MirrorMapHorizontal(newAtom.map);
        }
        
        if (arg1 == GATE_NORTH)
        {
            if (arg0 == ITEM_SHRINK_RAY)
            {
                newAtom.map += "r@@@@@@@.";
                newAtom.map += ".......r.";
                newAtom.map += "uHH....e.";
                newAtom.map += "HHH..HHHH";
                newAtom.map += ".....rHHH";
                newAtom.map += "........i";
            }
            
            if (arg0 == ITEM_PULSE_DEVICE)
            {
                newAtom.map += "r...iX@Xu";
                newAtom.map += "..XXXX.X.";
                newAtom.map += "..X.r..X.";
                newAtom.map += ".XX.XXXX.";
                newAtom.map += "......rX.";
                newAtom.map += "..XXX....";
            }
            
            if (arg0 == ITEM_BOOMERANG)
            {
                newAtom.map += "0@@@.....";
                newAtom.map += ".i...e...";
                newAtom.map += ".CCC.....";
                newAtom.map += "..Cr..u0.";
                newAtom.map += "..rr..00.";
                newAtom.map += ".........";
            }
            
            if (arg0 == ITEM_NAIL_GUN)
            {
                newAtom.map += "00..@..i0";
                newAtom.map += "0u.....00";
                newAtom.map += "...00e..r";
                newAtom.map += "..r00.r0.";
                newAtom.map += ".......0.";
                newAtom.map += ".........";
            }
            
            if (arg0 == ITEM_BOMB)
            {
                newAtom.map += "..@@@.000";
                newAtom.map += "..ri....r";
                newAtom.map += "...ur..0.";
                newAtom.map += "..HHHe.0.";
                newAtom.map += "..HHr..00";
                newAtom.map += ".........";
            }
            
            if (scrChoose(0, 1) == 1)
                newAtom.map = scr48_MirrorMapHorizontal(newAtom.map);
        }
        
        if (arg1 == GATE_EAST)
        {
            if (arg0 == ITEM_SHRINK_RAY)
            {
                newAtom.map += ".........";
                newAtom.map += "........#";
                newAtom.map += ".h..00ir#";
                newAtom.map += ".hh.00u.#";
                newAtom.map += ".rr.....#";
                newAtom.map += ".........";
            }
            
            if (arg0 == ITEM_PULSE_DEVICE)
            {
                newAtom.map += ".........";
                newAtom.map += "..00....#";
                newAtom.map += "..hh.i0.#";
                newAtom.map += "....ur0.#";
                newAtom.map += ".r.0000r#";
                newAtom.map += ".........";
            }
            
            if (arg0 == ITEM_BOOMERANG)
            {
                newAtom.map += ".....00..";
                newAtom.map += ".r0..r0..";
                newAtom.map += "...u.....";
                newAtom.map += ".i.X....#";
                newAtom.map += "0.....00.";
                newAtom.map += "......r0.";
            }
            
            if (arg0 == ITEM_NAIL_GUN)
            {
                newAtom.map += ".........";
                newAtom.map += "0.....u0.";
                newAtom.map += ".r.0i...#";
                newAtom.map += ".......0#";
                newAtom.map += "..r...0r.";
                newAtom.map += "..0......";
            }
            
            if (arg0 == ITEM_BOMB)
            {
                newAtom.map += ".........";
                newAtom.map += ".00..r0..";
                newAtom.map += "000u.....";
                newAtom.map += ".r.rh...#";
                newAtom.map += "..i00....";
                newAtom.map += ".........";
            }
            
            if (arg2 != GATE_TO_DUNGEON)
            {
                if (scrChoose(0, 1) == 1)
                    newAtom.map = scr48_MirrorMapVertical(newAtom.map);
            }
        }
        
        if (arg1 == GATE_WEST)
        {
            if (arg0 == ITEM_SHRINK_RAY)
            {
                newAtom.map += ".........";
                newAtom.map += "&.00u..0.";
                newAtom.map += "&er000...";
                newAtom.map += "&..i00...";
                newAtom.map += "&.0....r0";
                newAtom.map += "r.0......";
            }
            
            if (arg0 == ITEM_PULSE_DEVICE)
            {
                newAtom.map += ".........";
                newAtom.map += "&.....0r.";
                newAtom.map += "u.i00.e..";
                newAtom.map += "r.00e....";
                newAtom.map += "..00.r0..";
                newAtom.map += ".....00..";
            }
            
            if (arg0 == ITEM_BOOMERANG)
            {
                newAtom.map += ".....00r.";
                newAtom.map += "..i..00r.";
                newAtom.map += "uCCC..e..";
                newAtom.map += ".CCCr....";
                newAtom.map += "&.....0..";
                newAtom.map += ".........";
            }
            
            if (arg0 == ITEM_NAIL_GUN)
            {
                newAtom.map += "......0..";
                newAtom.map += "iu00.....";
                newAtom.map += "&re...r0.";
                newAtom.map += "&........";
                newAtom.map += "...0r.0..";
                newAtom.map += "........0";
            }
            
            if (arg0 == ITEM_BOMB)
            {
                newAtom.map += ".........";
                newAtom.map += "&r.HHH...";
                newAtom.map += "&r.HHHr0.";
                newAtom.map += "&..iHH...";
                newAtom.map += "00..ue...";
                newAtom.map += "00.....0.";
            }
            
            if (arg2 != GATE_TO_DUNGEON)
            {
                if (scrChoose(0, 1) == 1)
                    newAtom.map = scr48_MirrorMapVertical(newAtom.map);
            }
        }
    }
    
    return newAtom;
}
