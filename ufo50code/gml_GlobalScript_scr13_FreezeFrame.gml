function scr13_FreezeFrame(arg0, arg1, arg2)
{
    with (o13_Game)
    {
        freezeFrame = arg0;
        dontFreeze = arg1;
        blackScreen = arg2;
        scr13_Freeze();
    }
}
