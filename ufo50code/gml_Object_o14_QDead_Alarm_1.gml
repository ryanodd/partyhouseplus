if (!angelOn)
{
    scrSfx(sfx_die07, 70);
    angelOn = true;
    alarm[1] = 100;
    alarm[0] = 10;
}
else
{
    alarm[1] = 100;
    alarm[2] = -1;
    bodyOn = false;
}
