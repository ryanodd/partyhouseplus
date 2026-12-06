event_inherited();

if (global.textboxExists || invincibility < 0)
{
    x = xprevious;
    y = yprevious;
    exit;
}

if (hp <= 0)
{
    shotCount = shotCountMax;
    exit;
}

if (bump > 0 || stun > 0)
{
    bump = max(bump - 1, 0);
    stun = max(stun - 1, 0);
    speed *= 0.9;
    shotCount = 0;
    
    if (instance_place(x + hspeed, y, obj_floor))
        hspeed = 0;
    
    if (instance_place(x, y + vspeed, obj_floor))
        vspeed = 0;
    
    exit;
}

if (sprite_index == s10_Puffer)
{
    y = round(y);
    vspeed = -sign(y - ystart);
    
    if (y != ystart)
        shotCount = shotCountMax;
    
    if (faceLeft)
        hspeed = -0.5;
    else
        hspeed = 0.5;
}

if ((!global.g10_playerIsDead && (scrDistToPlayer() < 96 || hp < hpMax)) || abs(y - ystart) > 64)
{
    if ((shotCount % 90) == 0 && sprite_index == s10_PufferBig)
    {
        if (scrOnScreenEx(0))
        {
            scrSfx(sfx_shot11, 30, false, false);
            scrCreateBulletRing(o10__EnemyShot, x, y, 90 + shotCount, 6, 1);
            
            with (o10__EnemyShot)
            {
                if (x == other.x && y == other.y)
                    alarm[0] = 90;
            }
        }
    }
    
    if (shotCount < 60)
        speed = max(speed - 0.1, 0.1);
    
    if (shotCount < 20 && sprite_index == s10_Puffer)
        speed = 0;
    
    if (shotCount-- <= 0)
    {
        if (sprite_index == s10_Puffer)
        {
            if (scrOnScreenEx(0))
            {
                scrSfx(sfx_stab01, 40);
                
                for (var i = 0; i < 16; i += 1)
                {
                    var _offset = scrIRandomRange(-20, 20);
                    
                    with (instance_create(x + lengthdir_x(32, (i * 45) + _offset), y + lengthdir_y(32, (i * 45) + _offset), oFX_CloudPuff))
                    {
                        direction = i * 45;
                        speed = scrRandomRange(1, 2);
                    }
                }
                
                scrCreateBulletRing(o10__EnemyShot, x, y, 90, 6, 2);
                sprite_index = s10_PufferBig;
                speed = 0.5;
                vspeed = scrChoose(-0.5, 0.5);
                
                with (o10_Player)
                {
                    if (point_distance(x, y, other.x, other.y) < 64)
                    {
                        blink = 30;
                        dashing = false;
                        dashTime = 0;
                        var _dir = point_direction(other.x, other.y, x, y);
                        xVel = lengthdir_x(4, _dir);
                        yVel = lengthdir_y(4, _dir);
                        
                        if (array_length(o10_Game.carry) > 0)
                        {
                            toDrop = 0;
                            event_user(2);
                        }
                    }
                }
            }
        }
        else if (sprite_index == s10_PufferBig)
        {
            sprite_index = s10_PufferShrink;
        }
        
        shotCount = shotCountMax;
    }
}
else
{
    shotCount = min(shotCount + 1, shotCountMax);
}

if (instance_place(x + hspeed, y, obj_floor) || instance_place(x + hspeed, ystart, obj_floor))
    hspeed *= -1;

if (instance_place(x, y + vspeed, obj_floor))
    vspeed *= -1;

if (place_meeting(x, y, obj_floor))
{
    x = xprevious;
    y = yprevious;
}

if (hspeed != 0)
    faceLeft = hspeed < 0;
