var _offset = scrRandomRange(-8, 8);

repeat (scrChoose(1, 1, 2))
{
    with (instance_create(x + 16 + (_offset * 0.2), y + 10, o10_SteamPuff))
    {
        if (other.alarm[0] > 150)
        {
            friction = 0.1;
            speed = 2;
        }
        else
        {
            friction = 0.02 + (scrRandom(8) * 0.01);
        }
        
        direction = 90 - _offset;
        image_index = 3;
        image_speed = -0.1;
        image_angle = scrChoose(0, 90, 180, 270);
    }
}

if (shooting)
    alarm[1] = 5 + scrIRandom(3);
