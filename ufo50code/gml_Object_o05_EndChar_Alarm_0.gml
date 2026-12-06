if (name == "BOMB")
{
    sprite_index = s05_CannonD;
    name = "CANNON";
    instance_create(x, y, o05_EndExplosion);
    alarm[0] = alarmTime;
}
else if (name == "CANNON")
{
    sprite_index = s05_Rocket;
    name = "ROCKET";
    instance_create(x, y, o05_EndExplosion);
    alarm[0] = alarmTime;
}
else if (name == "ROCKET")
{
    sprite_index = s05_RocketPad;
    name = "TARGET";
    instance_create(x, y, o05_EndExplosion);
    alarm[0] = alarmTime;
}
else if (name == "TARGET")
{
    sprite_index = s05_Plus;
    name = "PLUS IMP";
    instance_create(x, y, o05_EndExplosion);
    alarm[0] = alarmTime;
}
else if (name == "PLUS IMP")
{
    sprite_index = s05_Cross;
    name = "CROSS IMP";
    instance_create(x, y, o05_EndExplosion);
    alarm[0] = alarmTime;
}
else if (name == "CROSS IMP")
{
    sprite_index = s05_SnakeHorz;
    name = "SNAKE";
    instance_create(x, y, o05_EndExplosion);
    alarm[0] = alarmTime;
}
else if (name == "SNAKE")
{
    sprite_index = s05_StrawManD;
    name = "STRAWMAN";
    instance_create(x, y, o05_EndExplosion);
    alarm[0] = alarmTime;
}
else if (name == "STRAWMAN")
{
    sprite_index = s05_Toad;
    name = "TOAD";
    instance_create(x, y, o05_EndExplosion);
    alarm[0] = alarmTime;
}
else if (name == "TOAD")
{
    sprite_index = s05_DemonMinor;
    name = "MINOR DEMON";
    instance_create(x, y, o05_EndExplosion);
    alarm[0] = alarmTime;
}
else if (name == "MINOR DEMON")
{
    sprite_index = s05_DemonMajor;
    name = "MAJOR DEMON";
    instance_create(x, y, o05_EndExplosion);
    alarm[0] = alarmTime;
}
else if (name == "MAJOR DEMON")
{
    sprite_index = s05_DemonElder;
    name = "ELDER DEMON";
    instance_create(x, y, o05_EndExplosion);
    alarm[0] = alarmTime;
}
else if (name == "ELDER DEMON")
{
    sprite_index = s05_EndingBoss;
    name = "DEMON LORD";
    instance_create(x, y, o05_EndExplosion);
    alarm[0] = alarmTime;
}
else if (name == "DEMON LORD")
{
    sprite_index = s05_EndingWomen;
    name = "VILLAGE WOMEN";
    instance_create(x, y, o05_EndExplosion);
    alarm[0] = alarmTime;
}
else if (name == "VILLAGE WOMEN")
{
    sprite_index = s05_EndingMen;
    name = "VILLAGE MEN";
    instance_create(x, y, o05_EndExplosion);
    alarm[0] = alarmTime;
}
else if (name == "VILLAGE MEN")
{
    sprite_index = s05_EndingKids;
    name = "VILLAGE KIDS";
    instance_create(x, y, o05_EndExplosion);
    alarm[0] = alarmTime;
}
else
{
    instance_create(x, y, o05_EndExplosion);
    visible = false;
    alarm[1] = 80;
}
