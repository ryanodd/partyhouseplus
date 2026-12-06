event_inherited();
var _exit = false;

with (o45__pTop)
{
    if (gui_intro < 100)
        _exit = true;
}

if (instance_exists(oTextBox))
    _exit = true;

if (_exit)
{
    speed = 0;
    mode = 1;
    exit;
}

if (sleepCount > 0)
{
    sleepCount -= 1;
    
    if (sleepCount == 0)
    {
        mode = 1;
        state = 0;
        moveCount = 120;
        alarm[1] = spotTime;
    }
}

if (mode != 2 || sleepCount > 0)
    sprite_index = s45_guin_AsimovTop;

if (hp < 1 || sleepCount > 0)
{
    if (speed > 0)
        speed -= 0.2;
    
    if (hp < 1)
    {
        with (o45_entityRespawn)
        {
            if (spawnFrom == other.id)
                spawnFully = false;
        }
    }
}
else if (invincibility > 0)
{
    if (speed > 0)
        speed -= 0.2;
    
    state = 0;
    moveCount = 20;
}
else if (mode == 1)
{
    var _t = o45_eHawk;
    
    if (instance_exists(_t))
    {
        var _d1 = point_distance(x, y, _t.x + lengthdir_x(48, circling_at), _t.y + lengthdir_y(48, circling_at));
        circling_at += circling_dir;
        move_towards_point(_t.x + lengthdir_x(48, circling_at), _t.y + lengthdir_y(48, circling_at), min(_d1, 1));
        dir = clamp((point_direction(x, y, _t.x, _t.y) + 45) div 90, 0, 3);
        
        if (_t.sleepCount > 0)
            moveCount = 0;
        
        if (_t.mode == 3 && moveCount < 120)
            moveCount = 0;
    }
    
    if (moveCount-- <= 0)
    {
        speed = 0;
        mode = 2;
        moveCount = 60;
    }
}
else if (mode == 2)
{
    var _t = o45_eHawk;
    
    if (instance_exists(_t))
    {
        if (moveCount < 30 && moveCount > 10)
        {
            sprite_index = s45_guin_AsimovTopPunch;
            x = lerp(_t.x, xFrom, (moveCount - 10) / 20);
            y = lerp(_t.y, yFrom, (moveCount - 10) / 20);
        }
        else if (moveCount == 10 && _t.z == 0)
        {
            if (_t.sleepCount > 0 || _t.mode == 3)
            {
                with (o45__Game)
                    scrSfx(soundPlayerDamage, 50);
                
                _t.sleepCount = 0;
                _t.hp -= 3;
                _t.invincibility = 10;
                _t.blink = 10;
                _t.alarm[11] = 1;
            }
            else if (_t.mode == 4 && _t.moveCount < 30 && _t.moveCount > 10)
            {
                with (o45__Game)
                    scrSfx(soundPlayerDamage, 50);
                
                sleepCount = 360;
                _t.moveCount = 10;
                direction = point_direction(x, y, xFrom, yFrom);
                speed = 3;
            }
            else
            {
                _t.mode = 3;
                _t.moveCount = 60;
                _t.direction = point_direction(xFrom, yFrom, other.x, other.y);
                _t.speed = 3;
            }
        }
        else
        {
            xFrom = x;
            yFrom = y;
        }
    }
    
    if (moveCount-- <= 0)
    {
        mode = 1;
        moveCount = 180 + (60 * scrChoose(0, 1, 2, 3));
    }
}
else if (mode == 3)
{
    speed = max(speed - 0.1, 0);
    
    if (speed == 0)
        mode = 1;
}
else
{
    mode = 1;
}

if (instance_place(x + hspeed, y, obj_floor) || instance_place(x, y + vspeed, obj_floor))
{
    circling_dir *= -1;
    speed = 0;
}
