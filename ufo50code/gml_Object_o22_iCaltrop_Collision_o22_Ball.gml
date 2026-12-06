if (abs(z - other.z) > 16)
    exit;

scrSfx(sfx_boost00c, 60);

if (faceDir == LEFT)
{
    if (other.direction < 90 || other.direction > 270)
        instance_create(other.x, other.y, oFX_Pow);
    
    if (y > other.y)
        other.direction = 150;
    else
        other.direction = 210;
    
    o22_Game.lastSide = NONE;
}
else
{
    if (other.direction > 90 && other.direction < 270)
        instance_create(other.x, other.y, oFX_Pow);
    
    if (y > other.y)
        other.direction = 30;
    else
        other.direction = 330;
    
    o22_Game.lastSide = NONE;
}

o22_Game.onServe = false;
other.speed = 6 * global.g22_speed;
scr22_AIReact();
instance_destroy();
