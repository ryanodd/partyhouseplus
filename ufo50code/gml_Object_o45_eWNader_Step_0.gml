event_inherited();

if (sprite_index == s45_eWNadeAppear || sprite_index == s45_eWNadeLeave || sprite_index == s45_eWNadeThrow || sprite_index == s45_eWNadeDie)
    exit;

if (state == 0)
{
    speed = 0;
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else if (shotsFired > 0)
    {
        sprite_index = s45_eWNadeLeave;
        exit;
    }
    else
    {
        state = 1;
    }
}
else if (state == 1)
{
    sprite_index = s45_eWNadeThrow;
    instance_create(x + 12, y + 24, o45_eWNade);
    state = 0;
    moveCount = 120;
    speed = 0;
    shotsFired += 1;
}
