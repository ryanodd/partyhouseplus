if (sprite_index == spriteIntro && state == UnknownEnum.Value_m1)
{
    sprite_index = spriteIdle;
    image_speed = 0.2;
    state = UnknownEnum.Value_0;
    attackCount = 60;
}

enum UnknownEnum
{
    Value_m1 = -1,
    Value_0
}
