speed = clamp(speed, -maxspeed, maxspeed);

if (y > 168)
{
    var _fx = scrFX(s47_BulletHitRoad, 0.5, x, y);
    _fx.hspeed = -5;
    _fx.depth = -100;
    instance_destroy();
}

if (x <= camera_get_view_x(view_get_camera(0)) || x >= (camera_get_view_x(view_get_camera(0)) + 384))
    instance_destroy();
