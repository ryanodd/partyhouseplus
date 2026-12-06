if (instance_exists(oTextBox) || o35_Game.gameState != UnknownEnum.Value_1)
{
    if (alarm[0] > -1)
        alarm[0]++;
    
    alarm[1]++;
    x = xprevious;
    y = yprevious;
    image_index -= image_speed;
}

enum UnknownEnum
{
    Value_1 = 1
}
