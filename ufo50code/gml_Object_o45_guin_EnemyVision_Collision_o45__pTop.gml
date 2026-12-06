with (owner)
{
    if (mode != 9 && mode != 10)
    {
        path_end();
        pursuePointX = other.x;
        pursuePointY = other.y;
        mode = 9;
        moveCount = 60;
        speed = 0;
        path_end();
        state = 0;
        image_speed = 0.2;
        alarm[1] = -1;
    }
}

instance_destroy();
