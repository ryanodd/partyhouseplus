if (ySpeed < 4)
{
    ySpeed += 0.25;
    ySpeed = min(ySpeed, 4);
}

y += ySpeed;
var enemy = instance_place(x, y, o38__enemyA);

if (verify(enemy))
{
    with (enemy)
        scrUFOeDamageB(1, 0);
    
    instance_destroy();
}

var ground = instance_place(x, y, oBlockPar);

if (verify(ground))
{
    if (scrOnScreenEx(16))
    {
        with (o38_Mas)
            scrSfx(soundBlockLooseLand, 50);
        
        y = floor(y / 16) * 16;
        x += 8;
        y += 8;
        scr38_deathAnim(19, false);
    }
    
    instance_destroy();
}
