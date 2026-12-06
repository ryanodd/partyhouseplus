event_inherited();

if (global.textboxExists || invincibility < 0)
{
    speed = 0;
    exit;
}

if (global.g10_playerIsDead || !instance_exists(o10_Player))
{
    speed = approach(speed, 0, 0.05);
    exit;
}

if (oPlayer.x < x)
    faceLeft = true;
else
    faceLeft = false;

if (state == -1)
{
    speed = 0;
    
    if (scrDistToPlayer() < 96 || hp < hpMax)
        state = 0;
}
else if (state == 0)
{
    direction = scrIRandomRange(1, 360);
    speed = 2;
    state = 1;
}
else if (state == 1)
{
    if (speed > 0)
    {
        speed -= 0.02;
    }
    else
    {
        miscCount = 10;
        state = 2;
    }
}
else if (state == 2)
{
    if (miscCount > 0)
    {
        miscCount -= 1;
    }
    else
    {
        direction = scrIRandomRange(1, 360);
        speed = 2;
        state = 1;
    }
}

if (shotCount > 0 && ((instance_number(o10__EnemyShot) < 4 && scrDistToPlayer() < 128) || shotCount <= 20))
{
    shotCount -= 1;
}
else if (shotCount <= 0)
{
    scrSfx(sfx_shot11, 30, false, false);
    var obj = instance_create(x + lerp(8, -8, faceLeft), y + 4, o10__EnemyShot);
    obj.direction = point_direction(obj.x, obj.y, oPlayer.x, oPlayer.y);
    obj.speed = 1;
    currFrame = 4;
    hspeed += lerp(-1, 1, faceLeft);
    shotCount = shotCountMax;
}
else
{
    shotCount = max(shotCount - 1, shotCountMax - 26);
    
    if (shotCount == (shotCountMax - 26))
        shotCount = shotCountMax - 10;
}

if (shotCount <= 20)
    currFrame = 2 + ((shotCount div 8) % 2);
else if (shotCount <= (shotCountMax - 10))
    currFrame = (shotCount div 8) % 2;
else
    speed *= 0.9;

if (instance_place(x + hspeed, y, obj_floor))
    hspeed = 0;

if (instance_place(x, y + vspeed, obj_floor))
    vspeed = 0;

image_index = currFrame;
