x += xVel;
y += yVel;

if (hp < 1)
{
    instance_destroy();
    exit;
}

if (y > 248)
{
    nullDeath = true;
    instance_destroy();
    exit;
}
