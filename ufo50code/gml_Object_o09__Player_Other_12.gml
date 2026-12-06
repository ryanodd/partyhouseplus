zeroSpeed();
z = 0;
zVel = 0;
grabCount = 0;
pileCharge = -1;
scr09_SetAnim(UnknownEnum.Value_21, 46, 49, 2);
spinCount = spinCountMax;
obj = instance_create(x - 16, y, o09_PlayerHitLong);
obj.faceLeft = faceLeft;
obj.xoff = -16;
obj.ownerID = id;
obj = instance_create(x - 16, y - 16, o09_PlayerHitLong);
obj.faceLeft = faceLeft;
obj.xoff = -16;
obj.ownerID = id;
obj = instance_create(x + 16, y, o09_PlayerHitLong);
obj.faceLeft = faceLeft;
obj.xoff = 16;
obj.ownerID = id;
obj = instance_create(x + 16, y - 16, o09_PlayerHitLong);
obj.faceLeft = faceLeft;
obj.xoff = 16;
obj.ownerID = id;
stunCount = 0;

with (o09__eGrunt)
{
    if (state == 1)
        state = 4;
}

enum UnknownEnum
{
    Value_21 = 21
}
