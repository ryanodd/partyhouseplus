function scrString(arg0)
{
    if (global.paused)
        return scrStringManual(arg0, 0);
    else
        return scrStringManual(arg0, global.currGameID);
}
