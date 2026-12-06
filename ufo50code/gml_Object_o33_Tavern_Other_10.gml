if (!instance_exists(o33_Game))
    exit;

if (fixedV1 == -1)
{
    do
        v1 = scrIRandomRange(1, o33_Game.UC_NUM_UNITS);
    until (o33_Game.lvlUnitOn[v1] && v1 != fixedV2 && v1 != fixedV3);
}
else
{
    v1 = fixedV1;
}

if (fixedV2 == -1)
{
    do
        v2 = scrIRandomRange(1, o33_Game.UC_NUM_UNITS);
    until (o33_Game.lvlUnitOn[v2] && v2 != v1 && v2 != fixedV1 && v2 != fixedV3);
}
else
{
    v2 = fixedV2;
}

if (fixedV3 == -1)
{
    do
        v3 = scrIRandomRange(1, o33_Game.UC_NUM_UNITS);
    until (o33_Game.lvlUnitOn[v3] && v3 != v1 && v3 != v2 && v3 != fixedV1 && v3 != fixedV2);
}
else
{
    v3 = fixedV3;
}

v4 = TAVERN_VISITS;
