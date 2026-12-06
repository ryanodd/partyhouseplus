if (instance_exists(oTextBox) || (verify(o07__Game) && o07__Game.state != 0) || (verify(o07_Player) && o07_Player.sprite_index == s07_pRespawn))
{
    x -= hspeed;
    y -= vspeed;
    image_index -= image_speed;
    exit;
}

event_inherited();

if (state == 0)
{
    if (speed > 0)
        speed -= 0.1;
    else
        state = 1;
}
else if (state == 1)
{
    if (instance_exists(o07_Player))
    {
        target = o07_Player;
        var targetX = target.x;
        var targetY = target.y;
        var pdir = point_direction(x, y, target.x, target.y);
        var dir = direction;
        
        while (pdir > 360)
            pdir -= 360;
        
        while (dir > 360)
            dir -= 360;
        
        if (turnClockwise)
            direction -= 6;
        else
            direction += 6;
        
        speed = 2;
        
        if (abs(direction - pdir) < 12)
        {
            miscCount = 60;
            state = 2;
        }
    }
}
else if (state == 2)
{
    if (instance_exists(target))
    {
        move_towards_point(target.x, target.y, speed);
        
        if (miscCount > 0)
            miscCount -= 1;
        else
            state = 3;
    }
    else
    {
        state = 3;
    }
}
