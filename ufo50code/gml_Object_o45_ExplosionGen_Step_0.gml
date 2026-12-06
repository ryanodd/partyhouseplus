deathCount -= 1;

if (deathCount <= 0)
    instance_destroy();

if (instance_exists(owner))
{
    x = owner.x;
    y = owner.y;
}
