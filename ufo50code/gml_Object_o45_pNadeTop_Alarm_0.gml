var obj = instance_create(x, y, o45_ExplosionGen);

if (stun)
    obj.smoke = true;

obj = instance_create(x, y, o45_pBombRadius);
obj.stun = stun;

if (!stun)
{
    with (o45__EnemyTop)
    {
        if (mode == 0 || mode == 11 || mode == 9)
        {
            path_end();
            pursuePointX = other.x;
            pursuePointY = other.y;
            
            repeat (10)
            {
                if (place_free(pursuePointX, pursuePointY))
                    break;
                
                pursuePointX = scrIRandomRange(other.x - 32, other.x + 32);
                pursuePointY = scrIRandomRange(other.y - 32, other.y + 32);
            }
            
            mode = 8;
            moveCount = 60;
            speed = 0;
            state = 0;
            image_speed = 0.2;
            alarm[1] = spotTime;
        }
    }
}

instance_destroy();
