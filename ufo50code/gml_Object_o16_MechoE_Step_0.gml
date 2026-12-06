if (!init)
{
    init = true;
    
    if (trig == -1)
        exit;
    
    if (global.g16_lvClear[trig] == UnknownEnum.Value_0)
        exit;
    
    instance_destroy();
}

enum UnknownEnum
{
    Value_0
}
