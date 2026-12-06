event_inherited();

if (!hurt)
{
    if (hp <= (hpdefault / 3))
    {
        with (o47_Control)
            scrSfx(soundEnemyBreak, 50);
        
        image_index = 1;
        hurt = true;
    }
}
