vspeed += 0.6;

if (!trig && y > (room_height * 0.5))
{
    with (o35_Game)
    {
        scrSfx(soundPoison, 50);
        isSlimed = 20;
        isPoisoned = 20;
    }
    
    trig = true;
}
else if (y > (room_height * 2))
{
    instance_destroy();
}
