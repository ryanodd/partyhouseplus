function scr06_GainStrokes(arg0, arg1 = true)
{
    if (global.g06_game_state == UnknownEnum.Value_m99)
        return -4;
    
    if (!instance_exists(o06__Game))
        return -4;
    
    o06__Game.golfStrokes = min(o06__Game.golfStrokes + arg0, o06__Game.golfStrokesMax);
    
    if (arg1)
        return scrTextPopup(x, y, scrStringFormat("+{}", arg0), -1);
    
    return -4;
}

enum UnknownEnum
{
    Value_m99 = -99
}
