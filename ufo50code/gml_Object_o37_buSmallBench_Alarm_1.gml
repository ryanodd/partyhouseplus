if (verify(o37_Game))
{
    var fx = instance_create(x + 8, y - 16, o37_ItemCollect);
    fx.sprite_index = s37_MoonIngot;
    fx.depth = depth - 1;
    o37_Game.ingots += 1;
    
    if (o37_Game.shopBought[3] == 1)
        createTime = 3600;
    else
        createTime = 7200;
    
    createTime -= (o37_Game.prest1 * 360);
    alarm[1] = createTime;
}
else
{
    alarm[1] = 7200;
}
