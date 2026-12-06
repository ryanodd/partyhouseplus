if (slashing && (abs(xVel) > 0 || abs(yVel) > 0) && scrIRandomRange(0, 1) == 0)
{
    with (instance_create(x + scrIRandomRange(-4, 4), y + 8 + scrIRandom(8), oFX_CloudPuff))
        depth = other.depth + 1;
}

if (chargeCount >= chargeCountMax)
{
    if (blinkToggleCount < 5)
    {
        if (tBlink++ >= 3)
        {
            tBlink = 0;
            blinkToggleCount++;
            blinkToggle = !blinkToggle;
        }
    }
}
else
{
    blinkToggle = false;
}

depth = (camera_get_view_y(view_get_camera(0)) + 216) - y;
image_speed = 0.2 * global.g22_speed;

if (state == STATE_INACTIVE)
{
    sprite_index = sprStand;
}
else if (state == STATE_ACTIVE)
{
    if (slashing)
    {
        sprite_index = sprSlash;
    }
    else if (rollTimer > 0)
    {
        sprite_index = sprRoll;
    }
    else if (xVel != 0 || yVel != 0)
    {
        sprite_index = sprWalk;
        image_speed = 0.2 * global.g22_speed;
    }
    else
    {
        sprite_index = sprStand;
    }
}
else if (state == STATE_AUTO_SLASH)
{
    sprite_index = sprSlash;
}
else if (state == STATE_BALL_DEADLOCK)
{
    sprite_index = sprBlock;
}
else if (state == STATE_STUNNED)
{
    if (stunSprite)
    {
        if (z > 0)
            sprite_index = sprHurt;
        else
            sprite_index = sprLose;
    }
}
else if (state == STATE_RESET)
{
    if (speed != 0)
        sprite_index = sprWalk;
    else
        sprite_index = sprStand;
}
else if (state == STATE_POSE)
{
}
