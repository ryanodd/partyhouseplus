if (type == 1 && !o25__Game.versus)
{
    if (food >= 2)
        makeSoldiers = true;
    else
        makeSoldiers = false;
}

if (makeSoldiers && food >= 2)
{
    food -= 2;
    
    if (type == 0)
        obj = instance_create(x, y + 16, o25_AntBlack);
    else
        obj = instance_create(x, y + 16, o25_AntRed);
    
    obj.class = 1;
    alarm[0] = birthTime;
}
else if (!makeSoldiers && food >= 1)
{
    food -= 1;
    
    if (type == 0)
        obj = instance_create(x, y + 16, o25_AntBlack);
    else
        obj = instance_create(x, y + 16, o25_AntRed);
    
    alarm[0] = birthTime;
}
else
{
    alarm[0] = 1;
}
