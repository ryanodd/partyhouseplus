damage = rand(damage, ceil(damage * 1.5));
damage -= other.def;

if (damage < 1)
    damage = 1;

instance_create(other.x + rand(0, 32), other.y + rand(0, 64), o12_BattleFXPow);
obj = instance_create(other.x + rand(0, 32), other.y + rand(0, 64), o12_battleDamage);
obj.val = damage;
obj.small = true;
other.shakeCount = 20;
o12__Game.damageTotal += damage;
other.hp = scrSafeSub(other.hp, damage);

if (other.hp <= 0)
{
    o12__Game.enemies[other.battleID] = -4;
    other.kill = true;
}

instance_destroy();
