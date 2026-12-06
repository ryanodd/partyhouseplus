function scr12_TeethGet(arg0, arg1)
{
    with (o12__Game)
    {
        if (arg1)
        {
            with (o12__Game)
                scrSfx(soundTeethTransaction, 60);
        }
        
        teeth += arg0;
        teeth = min(teeth, 999999);
    }
}
