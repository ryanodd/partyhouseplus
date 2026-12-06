if (life > 0)
    life--;
else
    instance_destroy();

if (owner == -4)
{
    instance_destroy();
}
else
{
    x = owner.x + xoff;
    y = owner.y + yoff;
}
