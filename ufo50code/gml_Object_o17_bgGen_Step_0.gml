if (genTimer-- <= 0)
{
    genTimer = genTimerMax;
    var xs;
    
    if (spawnType < 2)
        xs = scrIRandomRange(4, 44) * 8;
    else
        xs = scrIRandomRange(2, 46) * 8;
    
    var ys = round(y / 8) * 8;
    
    if (spawnType == 0)
        instance_create(xs, ys, o17_AsteroidBig);
    else if (spawnType == 1)
        instance_create(xs, ys, o17_Asteroid);
    else if (spawnType == 2)
        instance_create(xs, ys, o17_Star);
}
