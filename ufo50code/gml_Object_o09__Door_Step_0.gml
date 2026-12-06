if (open == 1)
    openDraw = 1;

if (open == 0)
{
    if (openDraw == 1)
    {
        with (o09__Game)
            scrSfx(soundDoorClose, 50);
        
        openDraw = 0;
    }
}
