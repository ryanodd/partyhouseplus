if (instance_exists(oTextBox) || (verify(o07__Game) && o07__Game.state != 0) || (verify(o07_Player) && o07_Player.sprite_index == s07_pRespawn))
{
    x -= hspeed;
    y -= vspeed;
    image_index -= image_speed;
    exit;
}

event_inherited();
var dist = point_distance(o07_Player.x, o07_Player.y, x, y);

if (state == 0)
{
    speed *= 0.8;
    
    if (dist < 128 || hp < maxHP)
    {
        state = 1;
        moveCount = 70;
    }
}
else if (state == 1)
{
    vspeed = 0.5;
    
    if (instance_exists(o07_eDropper) && instance_nearest(x, y, o07_eDropper).image_yscale == -1)
        vspeed = -0.5;
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        if (o07_Player.x < x)
            hspeed = -3;
        else
            hspeed = 3;
        
        if (o07_Player.y < y)
            vspeed = -2;
        else
            vspeed = -0.2;
        
        state = 2;
        moveCount = moveCountMax;
    }
}
else if (state == 2)
{
    if (o07_Player.x < x)
    {
        if (hspeed < 0.5)
            hspeed += 0.05;
        else
            hspeed = 0.5;
    }
    else if (hspeed > -0.5)
    {
        hspeed -= 0.05;
    }
    else
    {
        hspeed = -0.5;
    }
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        state = 1;
        moveCount = moveCountMax;
    }
}

if (instance_place(x + hspeed, y, obj_floor) || instance_place(x + hspeed, y, o07_zDoor))
    hspeed = 0;

if (instance_place(x, y + vspeed, obj_floor))
    vspeed = 0;
