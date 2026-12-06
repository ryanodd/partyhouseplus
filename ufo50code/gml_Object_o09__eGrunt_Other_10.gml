for (var i = 0; i < 4; i++)
{
    var _fx = instance_create(x, y, o09_Gore);
    _fx.z = rand(16, 32);
    _fx.zVel = rand(2, 4);
    _fx.hspeed = hspeed + ((rand(1, 2) / rand(1, 10)) * randSpace(1));
    _fx.tDelay = gibDelay;
    _fx.myBloodSprite = myBloodSprite;
}
