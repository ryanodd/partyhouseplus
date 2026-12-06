if (instance_exists(o37_eFishAppear) || instance_exists(o37_eFish) || instance_exists(o37_eFishDisappear))
    exit;

if (genCount > 0)
{
    genCount -= 1;
}
else if (scrDistanceToObject(oPlayer) < 256)
{
    instance_create(x, y, o37_eFishAppear);
    genCount = genCountMax;
}
