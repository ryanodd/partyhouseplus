with (o09__Game)
    scrSfx(soundDogFree, 60);

if (ownerID.sprite_index == s09_pCat && (ownerID.animState == UnknownEnum.Value_8 || ownerID.animState == UnknownEnum.Value_20))
{
    with (ownerID)
        jumpAgainCount = jumpAgainCountMax;
}

with (other)
    event_user(0);

instance_destroy();

enum UnknownEnum
{
    Value_8 = 8,
    Value_20 = 20
}
