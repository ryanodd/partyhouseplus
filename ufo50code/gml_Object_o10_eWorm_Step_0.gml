var _spawnbody = true;
instance_activate_object(tail);

with (o10_eWormBody)
{
    if (target == other.id)
        _spawnbody = false;
}

if (invincibility < 0 || !_spawnbody)
    alarm[1] = 3;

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
    
    if (instance_place(x + hspeed, y, obj_floor))
        hspeed = 0;
    
    if (instance_place(x, y + vspeed, obj_floor))
        vspeed = 0;
    
    exit;
}

if (state == 0)
{
    speed = 0.5;
    
    if (turnClockwise)
        direction--;
    else
        direction++;
    
    direction %= 360;
    
    if (instance_exists(o10_Player))
    {
        if (point_distance(x, y, o10_Player.x, o10_Player.y) < 96)
            state = 1;
    }
}
else if (state == 1)
{
    if (instance_exists(o10_Player))
    {
        var pdir = point_direction(x, y, o10_Player.x, o10_Player.y);
        var dir = direction;
        
        if (turnClockwise)
            direction -= 6;
        else
            direction += 6;
        
        speed = approach(speed, 0.5, 0.02);
        
        if (abs(angle_difference(direction, pdir)) < 12 && !global.g10_playerIsDead)
        {
            moveCount = moveCountMax;
            state = 2;
        }
    }
}
else if (state == 2)
{
    speed = approach(speed, 1, 0.01);
    
    if (moveCount > 0)
    {
        moveCount--;
    }
    else
    {
        moveCount = moveCountMax;
        turnClockwise = !turnClockwise;
        state = 1;
    }
}

if (instance_place(x + hspeed, y, obj_floor))
    hspeed = 0;

if (instance_place(x, y + vspeed, obj_floor))
    vspeed = 0;
