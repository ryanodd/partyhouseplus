var enemy = instance_place(x, y, o44__Enemy);

if (verify(enemy))
{
    var dam = damage - (damage * enemy.armor);
    
    if (piercing)
    {
        if (enemy.flying)
            dam = damage - (damage * (enemy.armor / 2));
        else
            dam = damage;
    }
    
    if (antiAir && enemy.flying)
        dam = damage;
    
    if (penetrate && enemy.flying)
        dam = 0;
    
    if (flammable > 0)
        enemy.flammable = flammable;
    
    if (fireAttack && enemy.flammable > 0)
        dam *= 1.2;
    
    if (dam != 0)
    {
        enemy.hp -= dam;
        enemy.slowCount += slow;
        enemy.flicker = 2;
    }
    
    if (!penetrate)
    {
        instance_destroy();
        exit;
    }
}

var wall = instance_place(x, y, obj_floor);

if (verify(wall) && !antiAir)
{
    if (wall.object_index != o44_SoftWall)
    {
        instance_destroy();
        exit;
    }
}

if (t-- <= 0)
{
    instance_create(x, y, oFX_WhiteBall);
    instance_destroy();
    exit;
}
