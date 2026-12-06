if (state == 0)
{
    if (global.g16_bossClear == UnknownEnum.Value_1 && camera_get_view_x(view_get_camera(0)) == 768 && camera_get_view_y(view_get_camera(0)) == 1120 && instance_exists(oPlayer))
    {
        if (oPlayer.active == true)
            state = 10;
    }
}

if (state == 10)
{
    if (t++ >= 20)
    {
        t = 0;
        state++;
    }
}
else if (state == 11)
{
    if (t++ >= 15)
    {
        with (o16_Mas)
            scrSfx(soundChainBlock, 50);
        
        t = 0;
        scrFX(s16_FxExplosion, 1/3, (x + 48) - (16 * step), y);
        
        if (step > 0)
            scrFX(s16_FxExplosion, 1/3, (x + 64) - (16 * step), y + 16);
        
        if (step++ == 4)
        {
            global.g16_bossClear = UnknownEnum.Value_2;
            scrSaveGame(0);
            instance_destroy();
        }
    }
}

enum UnknownEnum
{
    Value_1 = 1,
    Value_2
}
