event_inherited();

if ((team == 1 && x <= 192 && deltaX < 0) || (team == 2 && x >= 192 && deltaX > 0))
{
    deltaX *= 0.92;
    deltaY *= 0.92;
    KNOCKDOWN_OBJECT = false;
}

if ((timer % 6) == 0)
{
    var smoke = instance_create(x, y, oEffect);
    
    if (verify(smoke))
    {
        smoke.sprite_index = s43_Smoke;
        smoke.image_speed = 0.3;
    }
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
