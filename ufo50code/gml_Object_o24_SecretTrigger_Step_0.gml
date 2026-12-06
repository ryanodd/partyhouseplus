if (state == 1)
{
    iOrb += (1/3);
    
    if (iOrb >= 4)
        iOrb -= 4;
    
    for (var i = 0; i < 4; i++)
    {
        xOrb[i] += lengthdir_x(spd, 45 + (90 * i));
        yOrb[i] += lengthdir_y(spd, 45 + (90 * i));
    }
    
    spd *= 0.92;
    
    if (spd < 3)
    {
        spd2 += 0.5;
        
        for (var i = 0; i < 4; i++)
        {
            var pdir = point_direction(xOrb[i], yOrb[i], xs[0] + 8, ys[0] + 8);
            var spd3 = min(spd2, point_distance(xOrb[i], yOrb[i], xs[0] + 8, ys[0] + 8));
            xOrb[i] += lengthdir_x(spd3, pdir);
            yOrb[i] += lengthdir_y(spd3, pdir);
            
            if (point_distance(xOrb[i], yOrb[i], xs[0] + 8, ys[0] + 8) < 1)
                trigOrb[i] = true;
        }
        
        if (trigOrb[0] && trigOrb[1] && trigOrb[2] && trigOrb[3])
            state = 10;
    }
}

if (state == 10)
{
    if (step > 7)
    {
        instance_destroy();
        exit;
    }
    else if (type[step] == -1)
    {
        instance_destroy();
        exit;
    }
    
    with (o24_Mas)
        scrSfx(soundSecretSpawn, 70);
    
    var xss = xs[step];
    var yss = ys[step];
    
    repeat (3)
        scrFX(s24_FxSparkle, 0.25, xss + 8 + scrIRandomRange(-16, 16), yss + 8 + scrIRandomRange(-16, 16));
    
    var spawnItem;
    
    if (type[step] != 40)
        spawnItem = instance_create(xss + 8, yss + 8, o24_Item);
    
    if (type[step] < 10)
    {
        spawnItem.type = "SCORE";
        spawnItem.num = type[step];
    }
    else if (type[step] == 10)
    {
        spawnItem.type = "TIME";
    }
    else if (type[step] == 20)
    {
        spawnItem.type = "BELL";
    }
    else if (type[step] == 30)
    {
        spawnItem.type = "EGG";
    }
    else if (type[step] == 40)
    {
        instance_create(xss + 8, yss + 8, o24_ItemWeaponHub);
    }
    
    step++;
    state++;
}
else if (state == 11)
{
    if (t++ >= 3)
    {
        t = 0;
        state = 10;
    }
}
