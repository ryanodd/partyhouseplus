with (instance_create(x, y, obj_floor))
{
    visible = true;
    sprite_index = other.sprite_index;
    image_speed = 0;
    image_index = 1;
    depth = 1000;
}

var i = 0;

while (i < 360)
{
    with (instance_create(x + 8 + lengthdir_x(8, i), y + 8 + lengthdir_y(8, i), o10_fxBubbleSmall))
    {
        speed = 1 + scrIRandom(2);
        friction = 0.1;
        life = 10 + scrIRandom(4);
        collide = false;
    }
    
    i += (20 + scrIRandom(20));
}

with (o10_ChainBlock)
{
    if ((abs(x - other.x) <= 16 && y == other.y) || (abs(y - other.y) <= 16 && x == other.x))
    {
        fuseTime = other.fuseTime;
        alarm[0] = other.fuseTime;
    }
}

with (o10_ChainBlockMake)
{
    if ((abs(x - other.x) <= 16 && y == other.y) || (abs(y - other.y) <= 16 && x == other.x))
        alarm[0] = other.fuseTime;
}

with (o10_BombBlock)
{
    if ((abs(x - other.x) <= 16 && y == other.y) || (abs(y - other.y) <= 16 && x == other.x))
    {
        fuseTime = other.fuseTime;
        alarm[0] = other.fuseTime;
    }
}

instance_destroy();
