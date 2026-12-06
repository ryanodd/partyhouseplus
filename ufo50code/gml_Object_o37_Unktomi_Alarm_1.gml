if (verify(o37_Game))
{
    ob = instance_create(x + 8, y - 16, o37_ItemCollect);
    ob.depth = depth - 1;
    ob.sprite_index = s37_Silk;
    ob.alarm[0] = 32;
    o37_Game.silk = min(o37_Game.silkMax, o37_Game.silk + 1);
    
    if (o37_Game.friends < 0)
        o37_Game.friends = 0;
    
    createTime = ceil(7200 / (o37_Game.friends + 1));
    createTime -= (o37_Game.prest1 * 120);
    alarm[1] = createTime;
}
else
{
    alarm[1] = 7200;
}
