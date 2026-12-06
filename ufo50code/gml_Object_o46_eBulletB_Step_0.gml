event_inherited();

if (t < 60)
{
    t++;
    exit;
}

if (tt++ == 16)
    spd = 2;

x += lengthdir_x(spd, direction);
y += lengthdir_y(spd, direction);
var corner = instance_place(x, y, o46_Railroad);

if (verify(corner))
{
    if (corner.ang > 0 && x == (corner.x + 8) && y == (corner.y + 8))
    {
        if (corner.ang == 1)
        {
            if (direction == 90)
                direction = 0;
            else
                direction = 270;
        }
        else if (corner.ang == 2)
        {
            if (direction == 0)
                direction = 270;
            else
                direction = 180;
        }
        else if (corner.ang == 3)
        {
            if (direction == 0)
                direction = 90;
            else
                direction = 180;
        }
        else if (direction == 270)
        {
            direction = 0;
        }
        else
        {
            direction = 90;
        }
    }
}

var cart = instance_place(x, y, o46_eCart);

if (verify(cart))
{
    with (cart)
    {
        worth = 0;
        soft = true;
        scr46_eDamage(99, 0);
    }
}
