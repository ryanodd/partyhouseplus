function scr41_GetRewardRoll(arg0, arg1)
{
    var majorIndex;
    
    if (global.mmObjUnder.on)
    {
        majorIndex = global.mmObjUnder.seed;
    }
    else
    {
        var i = (arg0 - 8) / 16;
        var j = (arg1 - 3) / 16;
        majorIndex = (j * NUM_SMALL_COLS) + i;
    }
    
    if ((majorIndex % MJR_DENOM) == 0)
        return scrIRandomRange(1, RWD_ODDS_TOTAL);
    else
        return scrIRandomRange(MJR_RWD_ODDS_TOTAL + 1, RWD_ODDS_TOTAL);
}
