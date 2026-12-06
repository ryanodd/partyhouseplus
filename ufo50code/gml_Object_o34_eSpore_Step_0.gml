if (speed > 0.2)
{
    speed *= 0.95;
}
else
{
    speed = 0;
    ySpeed *= 1.03;
    y += ySpeed;
}

if (t++ == 120)
    instance_destroy();
