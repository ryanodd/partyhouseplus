if (verify(o37_Game))
    scrSfx(o37_Game.soundMoonCrystal[scrChoose(0, 1, 2)], 20);

other.tHit = 3;

if (damage == 1)
{
    with (other)
    {
        if (rand(1, 300) == 1)
        {
            var ob = instance_create(x, y, o37__MoonIngot);
            ob.direction = rand(1, 360);
            ob.speed = rand(5, 10) * 0.1;
        }
        else
        {
            var ob = instance_create(x, y, o37___MoonDrop);
            ob.direction = rand(1, 360);
            ob.speed = rand(5, 10) * 0.1;
        }
    }
}
else if (damage == 2)
{
    with (other)
    {
        if (rand(1, 80) == 1)
        {
            var ob = instance_create(x, y, o37__MoonIngot);
            ob.direction = rand(1, 360);
            ob.speed = rand(5, 10) * 0.1;
        }
        else
        {
            var ob = instance_create(x, y, o37___MoonDrop);
            ob.direction = rand(1, 360);
            ob.speed = rand(5, 10) * 0.1;
            ob = instance_create(x, y, o37___MoonDrop);
            ob.direction = rand(1, 360);
            ob.speed = rand(5, 10) * 0.1;
        }
    }
}
else if (damage == 3)
{
    with (other)
    {
        if (rand(1, 10) == 1)
        {
            var ob = instance_create(x, y, o37__MoonIngot);
            ob.direction = rand(1, 360);
            ob.speed = rand(5, 10) * 0.1;
        }
        else
        {
            var ob = instance_create(x, y, o37___MoonDrop);
            ob.direction = rand(1, 360);
            ob.speed = rand(5, 10) * 0.1;
            ob = instance_create(x, y, o37___MoonDrop);
            ob.direction = rand(1, 360);
            ob.speed = rand(5, 10) * 0.1;
            ob = instance_create(x, y, o37___MoonDrop);
            ob.direction = rand(1, 360);
            ob.speed = rand(5, 10) * 0.1;
        }
    }
}

instance_destroy();
