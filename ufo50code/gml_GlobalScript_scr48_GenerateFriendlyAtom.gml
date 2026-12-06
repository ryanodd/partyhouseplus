function scr48_GenerateFriendlyAtom(arg0, arg1, arg2, arg3, arg4)
{
    var newAtom = scr48_InitAtom();
    newAtom.friendlySpecies = arg1;
    newAtom.friendlyRole = arg0;
    
    if (newAtom.friendlyRole == FRIENDLY_RAMBLER)
        newAtom.friendlyMessage = scr48_GenerateRamblerMessage(friendTypes[arg0].nature);
    
    if (newAtom.friendlyRole == FRIENDLY_TRADER)
    {
        var give = arg2;
        var get = arg4;
        var minGet = scr48_ExchangeRate(rarityRes[EXTRA_RARE], 1, get);
        var maxGet = scr48_ExchangeRate(rarityRes[EXTRA_RARE], 2, get);
        var getAmt = scrIRandomRange(minGet, maxGet);
        var giveAmt = scr48_ExchangeRate(get, getAmt, give);
        getAmt = max(getAmt + 1, getAmt * 1.5);
        getAmt = round(getAmt);
        newAtom.friendlyGetResource = get;
        newAtom.friendlyGetAmount = getAmt;
        newAtom.friendlyGiveResource = give;
        newAtom.friendlyGiveAmount = giveAmt;
        newAtom.friendlyMessage = "trader_open";
    }
    
    if (newAtom.friendlyRole == FRIENDLY_MERCHANT)
    {
        var give = arg2;
        var giveAmt;
        
        if (arg3 != ITEM_MAP)
            giveAmt = scr48_ExchangeRate(rarityRes[EXTRA_RARE], ITEM_TRADE_VALUE, give);
        else
            giveAmt = scr48_ExchangeRate(rarityRes[EXTRA_RARE], MAP_TRADE_VALUE, give);
        
        newAtom.friendlyGetResource = arg3;
        newAtom.friendlyGetAmount = 1;
        newAtom.friendlyGiveResource = give;
        newAtom.friendlyGiveAmount = giveAmt;
        newAtom.friendlyMessage = "merchant_open";
    }
    
    if (newAtom.friendlyRole == FRIENDLY_CLUE_GIVER)
    {
    }
    
    var atomNum = scrIRandomRange(1, 25);
    
    switch (atomNum)
    {
        case 1:
            newAtom.map += ".00000hhh";
            newAtom.map += "..fru0.F.";
            newAtom.map += ".....f...";
            newAtom.map += "...0.....";
            newAtom.map += ".0r..i0..";
            newAtom.map += ".........";
            break;
        
        case 2:
            newAtom.map += ".....00..";
            newAtom.map += ".r0..i0..";
            newAtom.map += ".u.......";
            newAtom.map += "..XX..00.";
            newAtom.map += "0..F..f0.";
            newAtom.map += ".......0.";
            break;
        
        case 3:
            newAtom.map += ".........";
            newAtom.map += "..00000r.";
            newAtom.map += "..0.F.0r.";
            newAtom.map += ".u0...0..";
            newAtom.map += "..f...i..";
            newAtom.map += ".........";
            break;
        
        case 4:
            newAtom.map += ".........";
            newAtom.map += ".000.....";
            newAtom.map += ".0F..00C0";
            newAtom.map += ".....0rru";
            newAtom.map += ".i0..0000";
            newAtom.map += ".........";
            break;
        
        case 5:
            newAtom.map += "..00..0..";
            newAtom.map += "...r..f..";
            newAtom.map += "0G000.r.0";
            newAtom.map += "0..F0u..0";
            newAtom.map += "....h.i..";
            newAtom.map += "....0....";
            break;
        
        case 6:
            newAtom.map += "X........";
            newAtom.map += "..rXXXi..";
            newAtom.map += "...fuXXr.";
            newAtom.map += ".Xr...F..";
            newAtom.map += ".f......X";
            newAtom.map += "....XXX.X";
            break;
        
        case 7:
            newAtom.map += ".........";
            newAtom.map += "...00000.";
            newAtom.map += ".r.h.F.0.";
            newAtom.map += ".i.0..00.";
            newAtom.map += ".r.00C0u.";
            newAtom.map += ".........";
            break;
        
        case 8:
            newAtom.map += ".........";
            newAtom.map += ".r..u....";
            newAtom.map += "0a0000.i.";
            newAtom.map += "....F0C00";
            newAtom.map += ".r0....f.";
            newAtom.map += ".........";
            break;
        
        case 9:
            newAtom.map += ".0000....";
            newAtom.map += ".0frr.u..";
            newAtom.map += ".0....0r.";
            newAtom.map += "......F..";
            newAtom.map += "..i00....";
            newAtom.map += ".......0.";
            break;
        
        case 10:
            newAtom.map += "..r..hh..";
            newAtom.map += ".000.000.";
            newAtom.map += ".uF0.i00.";
            newAtom.map += ".r....0f.";
            newAtom.map += ".0..0a0..";
            newAtom.map += "....0....";
            break;
        
        case 11:
            newAtom.map += ".....XXX.";
            newAtom.map += ".Xu..XFX.";
            newAtom.map += ".f.....i.";
            newAtom.map += "...Xrr.X.";
            newAtom.map += ".X.f.r.f.";
            newAtom.map += ".X.......";
            break;
        
        case 12:
            newAtom.map += ".......0.";
            newAtom.map += "..0..i.f.";
            newAtom.map += "0.f..0..0";
            newAtom.map += "...0.F..r";
            newAtom.map += ".u.f..r..";
            newAtom.map += ".....00..";
            break;
        
        case 13:
            newAtom.map += ".........";
            newAtom.map += "....u000.";
            newAtom.map += ".r.000000";
            newAtom.map += "...000rF.";
            newAtom.map += "...i00...";
            newAtom.map += ".....0...";
            break;
        
        case 14:
            newAtom.map += "...000...";
            newAtom.map += ".i00F00..";
            newAtom.map += "..f...f.0";
            newAtom.map += ".......u0";
            newAtom.map += "..r000000";
            newAtom.map += ".....rr..";
            break;
        
        case 15:
            newAtom.map += "..r......";
            newAtom.map += ".XXXXXXXu";
            newAtom.map += ".X.fXrFXX";
            newAtom.map += ".X.....iX";
            newAtom.map += ".X.XXXXXX";
            newAtom.map += ".....r...";
            break;
        
        case 16:
            newAtom.map += ".........";
            newAtom.map += ".0..0000r";
            newAtom.map += ".F..0rf00";
            newAtom.map += "..i.f..00";
            newAtom.map += ".r0....u.";
            newAtom.map += ".......0.";
            break;
        
        case 17:
            newAtom.map += "......000";
            newAtom.map += "...ui.000";
            newAtom.map += ".0.rr..F.";
            newAtom.map += ".f...0...";
            newAtom.map += ".....f...";
            newAtom.map += ".........";
            break;
        
        case 18:
            newAtom.map += ".........";
            newAtom.map += ".HHHHHHi.";
            newAtom.map += "rHrF.HHH.";
            newAtom.map += ".f....f..";
            newAtom.map += "....r....";
            newAtom.map += "....0u...";
            break;
        
        case 19:
            newAtom.map += "......CC.";
            newAtom.map += ".C..i.fC.";
            newAtom.map += ".f..C....";
            newAtom.map += "....F.CCC";
            newAtom.map += ".rr...CuC";
            newAtom.map += "......CCC";
            break;
        
        case 20:
            newAtom.map += ".........";
            newAtom.map += ".000.i00.";
            newAtom.map += ".f0F..0f.";
            newAtom.map += "......0..";
            newAtom.map += ".u0r0r..0";
            newAtom.map += ".00.0....";
            break;
        
        case 21:
            newAtom.map += ".......00";
            newAtom.map += ".00iu..f0";
            newAtom.map += ".F.......";
            newAtom.map += "....0hh..";
            newAtom.map += ".rr.fhh..";
            newAtom.map += ".........";
            break;
        
        case 22:
            newAtom.map += "..00000...";
            newAtom.map += "..000fu..";
            newAtom.map += "..rF0....";
            newAtom.map += "....00000";
            newAtom.map += ".ri...f..";
            newAtom.map += ".........";
            break;
        
        case 23:
            newAtom.map += "..000....";
            newAtom.map += ".00F000..";
            newAtom.map += ".0i...00.";
            newAtom.map += ".0000.0f.";
            newAtom.map += ".fRur.0..";
            newAtom.map += ".........";
            break;
        
        case 24:
            newAtom.map += ".........";
            newAtom.map += "..0iu00..";
            newAtom.map += "..f..0Fr.";
            newAtom.map += ".0.....r0";
            newAtom.map += ".f..0....";
            newAtom.map += ".........";
            break;
        
        case 25:
            newAtom.map += ".........";
            newAtom.map += "..iu.000.";
            newAtom.map += ".000.00f.";
            newAtom.map += ".0rF.....";
            newAtom.map += ".f...r0.0";
            newAtom.map += ".....00..";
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
