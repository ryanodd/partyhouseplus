if (other.z > 16)
    exit;

scrSfx(sfx_damage01, 60);

if (faceDir == LEFT)
{
    if (other.direction < 90 || other.direction > 270)
        instance_create(other.x, other.y, oFX_Pow);
    
    if (y > other.y)
        other.direction = 150;
    else
        other.direction = 210;
    
    o22_Game.lastSide = RT;
}
else
{
    if (other.direction > 90 && other.direction < 270)
        instance_create(other.x, other.y, oFX_Pow);
    
    if (y > other.y)
        other.direction = 30;
    else
        other.direction = 330;
    
    o22_Game.lastSide = LT;
}

other.speed = 6 * global.g22_speed;
scr22_AIReact();

if (global.g22_enforceRules)
{
    if (o22_Game.onServe && other.hitDir == faceDir)
        scr22_Penalty(o22_Game.lastSide, scrString("serve_interference"), -1);
}

other.hitDir = faceDir;
o22_Game.onServe = false;
instance_destroy();
