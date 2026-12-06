if (disableMovement)
    exit;

event_inherited();

if (timer < WALK_TIME)
    image_index = floor(timer / 8) % 4;

if (timer >= WALK_TIME && timer < (WALK_TIME + STOP_TIME))
{
    image_index = 4;
    image_speed = 0;
}

if (timer >= (WALK_TIME + STOP_TIME) && timer < (WALK_TIME + STOP_TIME + SHOOT_TIME))
{
    image_index = 5;
    image_speed = 0;
}
