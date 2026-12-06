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
    
    var _d = 64;
    var _dir = point_direction(xstart, ystart, x, y);
    
    if (point_distance(x, y, xstart, ystart) >= _d)
    {
        x = xstart + lengthdir_x(_d, _dir);
        y = ystart + lengthdir_y(_d, _dir);
    }
    
    exit;
}

if (state == 0)
{
    speed = 0;
    drawMe = false;
    
    if (instance_exists(o10_Player) && !global.g10_playerIsDead)
    {
        if (point_distance(x, y, o10_Player.x, o10_Player.y) < 80 || moveCount < moveCountMax)
        {
            if (moveCount == moveCountMax)
                scrSfx(sfx_crack01a, 10);
            
            if ((moveCount % 4) == 0)
            {
                with (instance_create(xstart, ystart, oFX_CloudPuff))
                {
                    direction = scrRandom(360);
                    speed = 1;
                    image_speed = 0.4;
                }
            }
            
            var _dir = point_direction(x, y, o10_Player.x, o10_Player.y);
            image_angle = round(_dir / 90) * 90;
            moveCount--;
            
            if (moveCount <= 0)
            {
                scrSfx(sfx_slash09, 40);
                drawMe = true;
                hspeed = lengthdir_x(5, _dir);
                vspeed = lengthdir_y(5, _dir);
                state = 1;
                moveCount = moveCountMax * 2;
            }
        }
    }
}

if (state == 1)
{
    var _d = 64;
    var _dir = point_direction(xstart, ystart, x, y);
    
    if (point_distance(x, y, xstart, ystart) >= _d)
    {
        x = xstart + lengthdir_x(_d, _dir);
        y = ystart + lengthdir_y(_d, _dir);
        hspeed = 0;
        vspeed = 0;
    }
    
    moveCount--;
    
    if (moveCount <= 0)
    {
        moveCount = moveCountMax;
        state = 2;
    }
}

if (state == 2)
{
    hspeed = 0;
    vspeed = 0;
    image_index = 1;
    x = approach(x, xstart, 0.5);
    y = approach(y, ystart, 0.5);
    
    if (x == xstart && y == ystart)
    {
        moveCount = moveCountMax;
        state = 0;
    }
}
