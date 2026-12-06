scrSfx(sfx_explosion02, 65);

with (o22__Player)
{
    if (o22_Game.state == o22_Game.STATE_VICTORY || o22_Game.state == o22_Game.STATE_MATCH_OVER)
        break;
    
    if (point_distance(x, y, other.x, other.y) <= 34)
    {
        scr22_SwitchState(STATE_STUNNED);
        stunCount = 120;
        z = 1;
        zVel = 5;
        chargeCount = 0;
        scr22_AmmoChange(-1);
        xVel = 3 * sign(x - other.x);
    }
}

if (distance_to_point(o22_Ball.x, o22_Ball.y) < 24)
{
    o22_Ball.direction = 0;
    
    if (o22_Ball.speed < 7)
        o22_Ball.speed = 7;
    
    o22_Ball.speed *= global.g22_speed;
    o22_Ball.spinActive = true;
    o22_Ball.zVel = 5 * global.g22_speed;
    o22_Ball.spin = 5 * sign(o22_Ball.y - (camera_get_view_y(view_get_camera(0)) + HALF_COURT_Y));
    o22_Ball.stopped = 20;
    o22_Ball.hitDir = other.faceDir;
    scr22_AIReact();
}

instance_create(x - 16, y - 16, oFX_CloudPuff);
instance_create(x + 16, y - 16, oFX_CloudPuff);
instance_create(x - 16, y + 16, oFX_CloudPuff);
instance_create(x + 16, y + 16, oFX_CloudPuff);
instance_create(x, y, oFX_ExplosionBig);
instance_destroy();
