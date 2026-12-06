if (life < 1 && scrOnScreenEx(0) && !photoed)
{
    var sdir = scrIRandomRange(0, 35) * 10;
    
    for (var i = 0; i < 4; i++)
    {
        var dir = sdir + (90 * i) + (scrIRandomRange(-3, 2) * 10);
        var shard = instance_create(x + lengthdir_x(6, dir), y + lengthdir_y(6, dir), o46_eDinoeggShard);
        shard.direction = dir;
        shard.speed = scrChoose(0.6, 0.8, 1, 1.2);
    }
}
