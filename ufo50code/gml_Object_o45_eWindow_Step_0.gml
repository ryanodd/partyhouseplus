event_inherited();

if (sprite_index == s45_eWindowAppear || sprite_index == s45_eWindowLeave || sprite_index == s45_eWindowDie)
    exit;

if (state == 0)
{
    speed = 0;
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else if (shotsFired > 2)
    {
        sprite_index = s45_eWindowLeave;
        exit;
    }
    else
    {
        state = 1;
    }
}
else if (state == 1)
{
    if (scrOnScreenEx(0))
    {
        with (o45__Game)
            scrSfx(soundEnemyShotNormal, 80, false, false);
        
        instance_create(x + 12, y + 24, o45_eShotFront);
    }
    
    state = 0;
    moveCount = 120;
    speed = 0;
    shotsFired += 1;
}
