level += 1;

if (level > 3)
{
    instance_create(x, y, o27__Enemy);
    instance_destroy();
}
else
{
    alarm[1] = animTimer;
}
