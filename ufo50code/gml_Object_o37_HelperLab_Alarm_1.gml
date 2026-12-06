if (verify(o37_Game))
{
    ob = instance_create(x, y - 16, o37_ItemCollect);
    ob.depth = depth - 1;
    ob.sprite_index = s37_Science;
    o37_Game.science = min(o37_Game.scienceMax, o37_Game.science + 1);
    createTime = 3600;
    createTime -= (o37_Game.prest1 * 360);
    alarm[1] = createTime;
}
else
{
    alarm[1] = 3600;
}
