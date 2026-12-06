function scr41_InAtom(arg0, arg1)
{
    if (!verify(o41_Game))
        return false;
    
    if (o41_Game.atomX == arg0 && o41_Game.atomY == arg1)
        return true;
    else
        return false;
}
