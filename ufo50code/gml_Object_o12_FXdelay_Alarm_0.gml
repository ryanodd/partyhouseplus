if (type == 0)
{
    obj = instance_create(x, y, o12_battleDamage);
    obj.val = val;
}
else
{
    instance_create(x, y, o12_BattleFXPow);
}

instance_destroy();
