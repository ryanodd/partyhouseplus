if (detonate == false)
{
    if (abs(o45__pAsimov.x - (x + 8)) <= 28)
    {
        with (o45__Game)
            scrSfx(soundSpiderAlerted, 40, false, false);
        
        detonate = true;
        vspd = -4;
        alarm[0] = 30;
    }
}
else
{
    image_index = 1 + ((alarm[0] div 4) % 2);
    y += vspd;
    y += hspd;
    vspd += 0.2;
}
