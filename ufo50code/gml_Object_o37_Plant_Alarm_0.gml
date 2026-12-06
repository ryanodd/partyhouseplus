if (verify(o37_Game))
{
    ob = instance_create(x + 8, y - 16, o37_ItemCollect);
    ob.depth = depth - 1;
    o37_Game.drops += 1;
    
    if (o37_Game.shopBought[1] == 1)
        createTime = 90;
    else
        createTime = 120;
    
    createTime -= (o37_Game.prest1 * 12);
    alarm[0] = createTime;
}
else
{
    alarm[0] = 120;
}
