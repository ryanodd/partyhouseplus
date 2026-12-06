if (type == ENEMY_COOL && hp < ceil(hpStart / 2))
    scr09_SetAnim(UnknownEnum.Value_0, 29, 29, -1);
else if (type == ENEMY_OGRE && hp < ceil(hpStart / 2))
    scr09_SetAnim(UnknownEnum.Value_0, 31, 31, -1);
else if (type == ENEMY_ALIEN && hp < ceil(hpStart / 2))
    scr09_SetAnim(UnknownEnum.Value_0, 39, 39, -1);
else if (type == ENEMY_SMECK && hp < ceil(hpStart / 2))
    scr09_SetAnim(UnknownEnum.Value_0, 31, 31, -1);
else if (type == ENEMY_MEGA && hp < ceil(hpStart / 2))
    scr09_SetAnim(UnknownEnum.Value_0, 31, 31, -1);
else
    scr09_SetAnim(UnknownEnum.Value_0, 0, 0, -1);

enum UnknownEnum
{
    Value_0
}
