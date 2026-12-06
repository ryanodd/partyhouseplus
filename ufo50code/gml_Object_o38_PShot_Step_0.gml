var enemy = instance_place(x, y, oEnemy);
var crumble = instance_place(x, y, oUFOCrumble);

if (enemy)
{
    with (enemy)
        scrUFOeDamageB(1, 0);
    
    instance_destroy();
}
else if (crumble)
{
    with (crumble)
        scrUFOeDamageB(1, 0);
    
    instance_destroy();
}
else if (t++ == 12)
{
    instance_destroy();
}
