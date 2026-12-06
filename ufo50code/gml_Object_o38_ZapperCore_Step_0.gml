if (!active)
    exit;

if (state == 0)
{
    if (t++ >= 60)
    {
        t = scrChoose(-60, -30, 0);
        
        if (scrIRandom(6) == 0 && instance_number(o38_ZapperOrb) < 2 && scrOnScreenEx(64))
            state = 1;
    }
}
else if (state == 1)
{
    if (t++ >= 60)
    {
        with (o38_Mas)
            scrSfx(soundZapper, 50, false, false);
        
        t = 0;
        instance_create(x + 8, y + 8, o38_ZapperOrb);
        state = 0;
    }
}
