function scr35_RetIdle()
{
    state = UnknownEnum.Value_0;
    animState = 0;
    animCount = 0;
    img = 0;
    
    if (idleTime != -1)
        moveCount = idleTime;
    
    sprite_index = spriteIdle;
}

enum UnknownEnum
{
    Value_0
}
