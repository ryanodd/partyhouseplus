rotTimer++;

if (rotTimer >= 10)
    image_angle += 90;

height += vZ;
vZ -= GRAVITY;

if (vZ <= -abs(TERMINAL_VELOCITY))
    vZ = -abs(TERMINAL_VELOCITY);

if (height < 0)
{
    height = 0;
    instance_destroy();
}

x += vX;
y += vY;
