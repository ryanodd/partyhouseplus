if (invincibility > 0)
    invincibility -= 1;

if (blink > 0)
    blink -= 1;

if (state == 0)
{
    speed = 0;
    
    if (moveCount > 0)
        moveCount -= 1;
    else
        state = 1;
}
else if (state == 1)
{
    scrSfx(sfx_shot00, 45);
    var bdir = point_direction(x, y, o15_Player.x, o15_Player.y);
    bdir = (bdir / 15) * 15;
    var obj = instance_create(x + 8, y + 8, o15_FireballBig);
    obj.direction = bdir;
    obj.speed = 1;
    invincibility = 10;
    blink = 10;
    alarm[11] = 1;
    moveCount = 120;
    state = 0;
}

if (o15_Player.x > (x - 32) && o15_Player.x < (x + 32))
    dir = 0;
else if (o15_Player.x < x)
    dir = 1;
else
    dir = 2;
