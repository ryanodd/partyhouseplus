if (global.textboxExists)
    exit;

if (false && o10_Game.debugOn)
    exit;

if (state != -99 && blink == 0)
{
    blink = 60;
    hurt = 30;
    wallBlink = 0;
    dashing = false;
    dashTime = 0;
    var _dir = point_direction(other.x, other.y, x, y);
    xVel = lengthdir_x(4, _dir);
    yVel = lengthdir_y(4, _dir);
    alarm[11] = 4;
    
    if (o10_Game.currArmor <= 0)
    {
        scrSfx(sfx_damage03, 55);
        o10_Game.currFuel -= other.damage;
    }
    else
    {
        scrSfx(sfx_glass00, 55);
        o10_Game.currArmor -= 1;
        
        with (instance_create(x, y, o10_ArmorPiece))
        {
            direction = _dir + 180;
            speed = 3;
        }
    }
    
    event_user(1);
}
