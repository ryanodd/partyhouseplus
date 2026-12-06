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
    offY += 1;
    
    if (offY >= 16)
        state = 2;
}
else if (state == 2)
{
    scrSfx(sfx_toss00, 60);
    state = 3;
    instance_create(x, y, o15_Lightning);
    invincibility = 10;
    blink = 10;
    alarm[11] = 1;
}
else if (state == 3)
{
    offY -= 1;
    
    if (offY <= 0)
    {
        state = 0;
        moveCount = moveCountMax;
    }
}
