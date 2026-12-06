if (!other.triggered)
{
    other.triggered = true;
    o45__Game.spotted = max(o45__Game.spotted, 1);
    
    with (o45__EnemyTop)
    {
        if (scrOnScreenEx(72) && sleepCount == 0 && state != 10)
        {
            path_end();
            pursuePointX = other.x;
            pursuePointY = other.y;
            mode = 9;
            moveCount = 60;
            speed = 0;
            state = 0;
            image_speed = 0.2;
            alarm[1] = -1;
        }
    }
}
