if (subwayShake == 0)
{
    subwayShake = 1;
    alarm[0] = 4;
}
else if (subwayShake == 1)
{
    subwayShake = 0;
    
    if (sector == 9 && killCount >= 8)
        alarm[0] = 4;
    else if (sector < 10)
        alarm[0] = 60;
}
