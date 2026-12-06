if (scrOnScreenEx(0))
{
    with (o38_Mas)
        scrSfx(soundMineExplode, 50);
    
    for (var i = 0; i < 4; i++)
    {
        var b = instance_create(x, y, o38_Bullet11);
        b.direction = 102.5 + ((i - 2) * 25);
        b.speed = 2;
    }
}
