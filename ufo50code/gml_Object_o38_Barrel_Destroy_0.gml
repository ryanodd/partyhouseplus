if (!scrOnScreenEx(0))
    exit;

with (o38_Mas)
{
    scrSfx(soundBarrelExplode, 80);
    screenshake = 10;
}

if (collision_rectangle(x - 56, y - 56, x + 56, y + 56, o38__enemyB, 0, 0))
{
    var ccount = instance_number(o38__enemyB);
    var ccollision;
    
    for (var i = 0; i < ccount; i++)
        ccollision[i] = instance_find(o38__enemyB, i);
    
    for (var i = 0; i < ccount; i++)
    {
        if (collision_rectangle(x - 56, y - 56, x + 56, y + 56, ccollision[i], 0, 0))
        {
            with (ccollision[i])
            {
                coinValue = max(coinValue, 2);
                scrUFOeDamageB(6, 0);
            }
        }
    }
}

var edir = scrIRandomRange(0, 23) * 15;

for (var i = 0; i < 3; i++)
{
    var fx = scrFX(sFX_ExplosionBig, 1/3, x, y);
    fx.direction = edir + (i * 120) + scrIRandomRange(-15, 15);
    fx.speed = 2;
    fx.depth = -10;
}
