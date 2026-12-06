if (abs(z - other.z) > 16)
    exit;

if (active)
{
    if (faceDir == LEFT && other.direction != 180)
    {
        if (other.direction < 90 || other.direction > 270)
            instance_create(other.x, other.y, oFX_Pow);
        
        other.direction = 180;
        
        if (other.z < 16 && other.zVel <= 0)
        {
            other.zVel = min(other.zVel + 2, 4);
            other.stopped = 2;
            instance_create(other.x, other.y, oFX_Pow);
            other.speed += (1 * global.g22_speed);
        }
        
        o22_Game.lastSide = RT;
    }
    else if (faceDir == RIGHT && other.direction != 0)
    {
        if (other.direction > 90 && other.direction < 270)
            instance_create(other.x, other.y, oFX_Pow);
        
        other.direction = 0;
        
        if (other.z < 16 && other.zVel <= 0)
        {
            other.zVel = min(other.zVel + 2, 4);
            other.stopped = 2;
            instance_create(other.x, other.y, oFX_Pow);
            other.speed += (1 * global.g22_speed);
        }
        
        o22_Game.lastSide = LT;
    }
    
    if (other.speed >= (6 * global.g22_speed))
    {
        other.speed = 10 * global.g22_speed;
        other.flameCount = 30;
        other.force = 3;
    }
    
    active = false;
    
    if (global.g22_enforceRules)
    {
        if (o22_Game.onServe && other.hitDir == faceDir)
            scr22_Penalty(o22_Game.lastSide, scrString("serve_interference"), -1);
    }
    
    other.hitDir = faceDir;
    o22_Game.onServe = false;
    scr22_AIReact();
}
