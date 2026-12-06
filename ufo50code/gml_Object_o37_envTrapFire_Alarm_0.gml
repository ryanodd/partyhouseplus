if (x < o37_Game.areaX || y < o37_Game.areaY || x > (o37_Game.areaX + o37_Game.areaWidth) || y > (o37_Game.areaY + o37_Game.areaHeight))
{
}
else
{
    instance_create(x + 16, y + 32, o37_eShotFire);
}

if (state == 1)
    alarm[0] = 10;
