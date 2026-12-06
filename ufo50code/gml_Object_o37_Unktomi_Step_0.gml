if (instance_exists(oTextBox) || !instance_exists(oPlayer))
{
    speed = 0;
    exit;
}

if (activate)
{
    if (verify(o37_HelperFriend))
        scrDrawTextBoxSplit(scrString("unktomi_hears_music"));
    else
        scrDrawTextBoxSplit(scrString("unktomi_likes_music"));
    
    with (oTextBox)
    {
        if (verify(o37_Game))
            soundText = o37_Game.soundTextDefault;
        
        height = 48;
    }
    
    activate = false;
    state = 0;
    exit;
}

if (state == 0)
{
    if (speed > 0)
        speed -= 0.2;
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        if (rand(1, 4) != 4 || !instance_exists(o37_Player))
        {
            direction = rand(1, 360);
        }
        else
        {
            direction = point_direction(x, y, o37_Player.x, o37_Player.y);
            direction += randSpace(20);
        }
        
        state = 1;
        z = 0.1;
        n = rand(2, 6);
        zVel = n;
        speed = n;
        moveCount = 60;
    }
}
else if (state == 1)
{
    if (speed > 0)
    {
        speed -= 0.1;
    }
    else if (z == 0)
    {
        speed = 0;
        state = 0;
        moveCount = rand(40, 80);
    }
}

z += zVel;

if (z <= 0)
    z = 0;

if (z > 0 && zVel > -4)
    zVel -= 0.25;

if (instance_place(x + hspeed, y, obj_floor))
    speed = 0;

if (instance_place(x, y + vspeed, obj_floor))
    speed = 0;

if ((x + hspeed) < (o37_Game.areaX + (sprite_width / 2)) || (x + hspeed) > ((o37_Game.areaX + o37_Game.areaWidth) - (sprite_width / 2)) || (y + vspeed) < (o37_Game.areaY + (sprite_height / 2)) || (y + vspeed) > ((o37_Game.areaY + o37_Game.areaHeight) - (sprite_height / 2)))
{
    speed = 0;
    state = 0;
    moveCount = 20;
}
