event_inherited();

if (state == PATROL || state == STOPPED)
{
    image_speed = 0.1;
    sprite_index = s04_PredatorCroc;
}
else if (state == ALERT)
{
    sprite_index = s04_PredatorCroc;
    image_speed = 0.2;
}
else if (state == EATING)
{
    sprite_index = s04_PredatorCrocEating;
    image_speed = 0.1;
}

if (position_meeting(x, y, o04_Water) && sprite_index == s04_PredatorCroc)
    sprite_index = s04_PredatorCrocWater;

if (moveDirection == UP || moveDirection == DOWN)
    sprite_collision_mask(mask, 0, 2, 16, 4, 31, 43, 1, 0);
else
    sprite_collision_mask(mask, 0, 2, 4, 16, 43, 31, 1, 0);
