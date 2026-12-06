event_inherited();

if (global.textboxExists || invincibility < 0)
{
    x = xprevious;
    y = yprevious;
    exit;
}

if (bump > 0)
{
    bump--;
    speed *= 0.9;
    moveCount = moveCountMax;
    
    if (instance_place(x + hspeed, y, obj_floor))
        hspeed = 0;
    
    if (instance_place(x, y + vspeed, obj_floor))
        vspeed = 0;
    
    exit;
}

if (stun > 0)
{
    stun--;
    speed *= 0.9;
    image_angle = floor(stun * 0.5) * 90;
    moveCount = moveCountMax;
    
    if (instance_place(x + hspeed, y, obj_floor))
        hspeed = 0;
    
    if (instance_place(x, y + vspeed, obj_floor))
        vspeed = 0;
    
    if (stun == 0)
        image_angle = 0;
    
    exit;
}

if (state == 0)
{
    ysin -= 4;
    
    if (ysin < 0)
        ysin += 360;
    
    ys += (dsin(ysin) * 0.15);
    y = yy + floor(ys);
    
    if (moveCount > 20)
        vspeed = 0.5;
    else
        vspeed = -1;
    
    if (moveCount > 0)
        moveCount--;
    else
        moveCount = 80;
    
    speed = 0;
    
    if (instance_exists(o10_Player))
    {
        var _dist = point_distance(o10_Player.x, o10_Player.y, x, y);
        
        if ((_dist < 96 || hp < hpMax) && !global.g10_playerIsDead)
        {
            moveCount = 0;
            state = 1;
        }
    }
}
else if (state == 1)
{
    vspeed = 0.5;
    
    if (moveCount > 0)
    {
        moveCount--;
    }
    else
    {
        if (instance_exists(o10_Player) && !global.g10_playerIsDead)
        {
            if (o10_Player.x < x)
                hspeed = -2;
            else
                hspeed = 2;
            
            if (o10_Player.y < y)
                vspeed = -2;
            else
                vspeed = -0.5;
        }
        else
        {
            vspeed = -1;
        }
        
        sprite_index = s10_SquiddyBoost;
        image_index = 0;
        moveCount = 40;
        state = 2;
    }
}
else if (state == 2)
{
    hspeed = approach(hspeed, 0, 0.1);
    
    if (moveCount > 0)
    {
        moveCount--;
    }
    else if (global.g10_playerIsDead)
    {
        speed = 0;
        state = 0;
    }
    else
    {
        vspeed = 0.5;
        moveCount = 70;
        state = 1;
    }
}

if (speed != 0)
{
    if (instance_place(x + hspeed, y, obj_floor))
        hspeed = 0;
    
    if (instance_place(x, y + vspeed, obj_floor))
        vspeed = 0;
}
