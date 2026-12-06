if (!verify(owner))
    exit;

if (!verify(o22_Game))
    exit;

var _ball = other.id;

if (_ball.z > 16)
{
    retracting = true;
    exit;
}

if (!retracting)
{
    if (_ball.stopped == 0)
    {
        if (global.g22_enforceRules && o22_Game.onServe && other.hitDir == faceDir)
            scr22_Penalty(owner.team, scrString("serve_interference"), -1);
        
        o22_Game.onServe = false;
        _ball.direction = point_direction(x, y, owner.x, owner.y);
        _ball.stopped = 10;
        _ball.speed = 6;
        _ball.spin = 0;
        _ball.zVel = 0;
        _ball.z = 0;
        _ball.hitDir = !owner.faceDir;
        speed = 0;
        direction = point_direction(x, y, owner.x, owner.y);
        alarm[0] = 10;
        fulldist = point_distance(x, y, owner.x, owner.y);
        retracting = true;
        hasBall = true;
        
        with (owner)
            scr22_SwitchState(STATE_AUTO_SLASH);
    }
}
