instance_create(x, y, oFX_WhiteBall);

if (!create_flames)
    exit;

if (direction == 180)
{
    obj = instance_create(x + 16, y, o45_eFire);
    obj.direction = 45;
}
else if (direction == 0)
{
    obj = instance_create(x - 16, y, o45_eFire);
    obj.direction = 135;
}
else if (direction < 180)
{
    obj = instance_create(x - 8, y + 8, o45_eFire);
    obj.direction = 225;
    obj = instance_create(x + 8, y + 8, o45_eFire);
    obj.direction = 315;
}
else
{
    obj = instance_create(x - 8, y - 16, o45_eFire);
    obj.direction = 135;
    obj = instance_create(x + 8, y - 16, o45_eFire);
    obj.direction = 45;
}
