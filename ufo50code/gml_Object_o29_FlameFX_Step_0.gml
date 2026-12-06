if (instance_exists(owner))
{
    x = owner.x + xOffset;
    y = owner.y + yOffset;
}
else
{
    instance_destroy();
}

if (scrAnimationOver())
    instance_destroy();

while (instance_number(o29_FlameFX) > 32)
{
    var obj = instance_find(o29_FlameFX, 0);
    
    with (obj)
        instance_destroy();
}
