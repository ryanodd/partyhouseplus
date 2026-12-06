t++;

if ((t % 10) == 0)
    y++;

if ((t % 20) == 0)
{
    var xfx = scrQuantize(x + 8 + scrIRandomRange(-24, 24), 16);
    var yfx = scrQuantize(y + 8 + scrIRandomRange(-24, 24), 16);
    var fx = scrFX(s16_FxExplosion, 1/3, xfx, yfx);
    fx.depth = depth - 1;
}

if (t >= 180)
{
    with (wall1)
        instance_destroy();
    
    with (wall2)
        instance_destroy();
    
    global.g16_bossClear = UnknownEnum.Value_1;
    scrWin(global.GARDEN_WIN);
    scrSaveGame(0);
    instance_destroy();
}

enum UnknownEnum
{
    Value_1 = 1
}
