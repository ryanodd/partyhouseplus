if (place_meeting(x, y, oBlockPar))
{
    instance_destroy();
    exit;
}

var enemy = instance_place(x, y, oEnemy);

if (verify(enemy))
{
    with (enemy)
        scr46_eDamage(3, other.num);
}

instance_destroy();
