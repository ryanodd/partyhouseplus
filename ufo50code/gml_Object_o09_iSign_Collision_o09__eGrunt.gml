if (other.animState == UnknownEnum.Value_15 && other.z > 0 && other.hspeed != 0)
{
    scr09_CreatePow(other.x, other.y - 16);
    instance_create(x, y - 16, o09_iWoodPiece);
    instance_create(x - 16, y + 16, o09_iWoodPiece);
    instance_create(x + 16, y + 16, o09_iWoodPiece);
    instance_destroy();
}

enum UnknownEnum
{
    Value_15 = 15
}
