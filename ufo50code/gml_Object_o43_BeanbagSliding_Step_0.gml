event_inherited();

if (deltaX == 0 && deltaY != 0)
    KNOCKDOWN_OBJECT = true;
else if (mag >= 5.5)
    KNOCKDOWN_OBJECT = true;
else
    KNOCKDOWN_OBJECT = false;

var bbSpeed = point_distance(0, 0, deltaX, deltaY);

if (!KNOCKDOWN_OBJECT && !SCORE_OBJECT)
{
    sprite_index = s43_Beanbag;
    image_speed = 0;
    image_index = 0;
}
else if (bbSpeed <= MINIMUM_HIT_SPEED)
{
    sprite_index = s43_Beanbag;
    image_speed = 0;
    image_index = 0;
}
else
{
    sprite_index = s43_BeanbagSliding;
    image_speed = 0;
}

if (deltaX == 0 && deltaY == 0)
{
    instance_create(x, y, o43_Beanbag);
    instance_destroy();
}

if (mag <= 1 || justBounced || justCollided)
    wavy = false;

if (wavy)
    visible = false;
else
    visible = true;
