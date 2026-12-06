event_inherited();

if (state == PATROL || state == STOPPED)
{
    image_speed = 0.1;
    sprite_index = s04_PredatorFrog;
}
else if (state == ALERT)
{
    if (alertTimer >= 16)
    {
        sprite_index = s04_PredatorFrogJumping;
        image_speed = 0.3;
    }
    else
    {
        sprite_index = s04_PredatorFrog;
        image_speed = 0.1;
    }
}
else if (state == EATING)
{
    sprite_index = s04_PredatorFrogEating;
    image_speed = 0.1;
}

if (position_meeting(x, y, o04_Water) && sprite_index == s04_PredatorFrog)
    sprite_index = s04_PredatorFrogWater;
