isFlying = false;
image_speed = 0.01;
z = 0;
val = 10;

for (var i = 0; i < 15; i += 1)
{
    if (o06__Game.eagle[i] == (x + (y * 10000000)))
    {
        instance_destroy();
        break;
    }
}
