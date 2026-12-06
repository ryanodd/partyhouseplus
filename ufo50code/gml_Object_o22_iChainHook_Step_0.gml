if (!verify(owner))
    exit;

if (retracting)
{
    var _offset = 16 * owner.faceDir;
    var _ball = instance_nearest(x, y, o22_Ball);
    
    if (hasBall && point_distance(x, y, owner.x + _offset, owner.y) > (fulldist - 32) && point_distance(x, y, _ball.x, _ball.y) <= 8)
    {
        with (_ball)
        {
            direction = point_direction(x, y, other.owner.x + _offset, other.owner.y);
            z = 0;
            zVel = 0;
            spin = 0;
        }
    }
    
    direction = point_direction(x, y, owner.x + _offset, owner.y);
    
    if (alarm[0] == -1)
        speed = RETRACT_SPEED;
    
    if (point_distance(x, y, owner.x + _offset, owner.y) < 8)
        instance_destroy();
}
else
{
    var _ball = instance_nearest(owner.x, owner.y, o22_Ball);
    direction = point_direction(x, y, _ball.x, _ball.y);
    speed = min(EXTEND_SPEED, point_distance(x, y, _ball.x, _ball.y));
    
    if (image_xscale == -1)
    {
        if (direction < 90 || direction > 270)
            direction = 180;
    }
    else if (direction > 90 && direction < 180)
    {
        direction = 0;
    }
    else if (direction < 270 && direction >= 180)
    {
        direction = 0;
    }
}

if (owner.state == owner.STATE_STUNNED)
    instance_destroy();

if (x < (camera_get_view_x(view_get_camera(0)) - 32))
    instance_destroy();
else if (x > (camera_get_view_x(view_get_camera(0)) + 384 + 32))
    instance_destroy();
