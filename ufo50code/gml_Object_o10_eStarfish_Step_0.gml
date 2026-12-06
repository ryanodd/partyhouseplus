event_inherited();

if (hp <= 0)
    exit;

if (bump > 0 || stun > 0)
{
    bump = max(bump - 1, 0);
    stun = max(stun - 1, 0);
    speed *= 0.9;
    moveCount = moveCountMax;
    image_angle += 90;
    
    if (instance_place(x + hspeed, y, obj_floor))
    {
        hspeed = 0;
        bump = 0;
        stun = 0;
    }
    
    if (instance_place(x, y + vspeed, obj_floor))
    {
        vspeed = 0;
        bump = 0;
        stun = 0;
    }
    
    exit;
}

if (state == 0)
{
    speed = 0;
    image_angle = 0;
    image_index = 0;
    image_speed = 0;
    
    if (instance_exists(o10_Player) && !global.g10_playerIsDead)
    {
        if (point_distance(x, y, o10_Player.x, o10_Player.y) < 60 || moveCount < moveCountMax)
        {
            var _dir = point_direction(x, y, o10_Player.x, o10_Player.y);
            _dir = round(_dir / 20) * 20;
            image_index = 2 + ((_dir + 45) / 90);
            moveCount--;
            
            if (moveCount <= 0)
            {
                scrSfx(sfx_elec02, 40);
                hspeed = lengthdir_x(3, _dir);
                vspeed = lengthdir_y(3, _dir);
                state = 1;
                moveCount = moveCountMax;
            }
        }
    }
}

if (state == 1)
{
    image_index = 1;
    
    if ((moveCount % 4) == 0)
        image_angle += 90;
    
    moveCount--;
    
    if (moveCount <= 0 && position_meeting(x, y, obj_floor))
    {
        x = ((x div 16) * 16) + 8;
        y = ((y div 16) * 16) + 8;
        moveCount = moveCountMax;
        state = 0;
    }
    else if (moveCount <= 0)
    {
        state = 2;
    }
}

if (state == 2)
{
    image_index = 1;
    hspeed *= 0.8;
    vspeed = approach(vspeed, 1, 0.5);
    
    if (position_meeting(x, y, obj_floor))
    {
        x = ((x div 16) * 16) + 8;
        y = ((y div 16) * 16) + 8;
        moveCount = moveCountMax * 4;
        state = 0;
    }
}
