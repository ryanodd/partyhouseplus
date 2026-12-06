if ((animState == UnknownEnum.Value_19 && speed > 0) || (animState == UnknownEnum.Value_8 && z < 32 && zVel < 0))
{
    with (o09__Game)
        scrSfx(soundDogFree, 60);
    
    with (other)
        event_user(0);
}

enum UnknownEnum
{
    Value_8 = 8,
    Value_19 = 19
}
