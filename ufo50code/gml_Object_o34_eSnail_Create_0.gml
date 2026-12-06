event_inherited();
x += 8;
y += 8;
image_speed = 0;
mSpeed = 8;

if (instance_position(x, y + 8, oCliff))
    yFace = 1;
else
    yFace = -1;

if (global.g34_loop == 1)
{
    life = 2;
    worth = 100;
    mSpeed = 24;
    sprite_index = s34_eSnailB;
}
