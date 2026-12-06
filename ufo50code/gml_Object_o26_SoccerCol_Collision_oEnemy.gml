if (!verify(o26_SoccerBall))
    exit;

if (o26_SoccerBall.player == -4 && o26_SoccerBall.speed > 1.5)
{
    with (o26__Game)
        scrSfx(soundHitCombo[o26_SoccerBall.combo], 65);
    
    with (o26_SoccerBall)
    {
        if (!charged)
        {
            move_contact_all(direction, 8);
            move_bounce_all(false);
            speed *= 0.5;
        }
        
        charged = false;
        sprite_index = s26_SoccerBall;
        alarm[0] = -1;
    }
    
    obj = instance_create(other.x, other.y, o26_EnemyDead);
    obj.val = o26_SoccerBall.combo;
    obj.type = other.type;
    
    with (other)
    {
        if (o26_SoccerBall.combo == 0)
        {
            obj = instance_create(x, y, o26_StarRotate);
            obj.speed = 4;
            obj.direction = rand(1, 360);
        }
        else if (o26_SoccerBall.combo == 1)
        {
            n = rand(1, 360);
            obj = instance_create(x, y, o26_StarRotate);
            obj.speed = 4;
            obj.direction = n;
            n += 180;
            obj = instance_create(x, y, o26_StarRotate);
            obj.speed = 4;
            obj.direction = n;
        }
        else if (o26_SoccerBall.combo == 2)
        {
            n = rand(1, 360);
            obj = instance_create(x, y, o26_StarRotate);
            obj.speed = 4;
            obj.direction = n;
            n += 120;
            obj = instance_create(x, y, o26_StarRotate);
            obj.speed = 4;
            obj.direction = n;
            n += 120;
            obj = instance_create(x, y, o26_StarRotate);
            obj.speed = 4;
            obj.direction = n;
        }
        else if (o26_SoccerBall.combo == 3)
        {
            n = rand(1, 360);
            obj = instance_create(x, y, o26_StarRotate);
            obj.speed = 4;
            obj.direction = n;
            n += 90;
            obj = instance_create(x, y, o26_StarRotate);
            obj.speed = 4;
            obj.direction = n;
            n += 90;
            obj = instance_create(x, y, o26_StarRotate);
            obj.speed = 4;
            obj.direction = n;
            n += 90;
            obj = instance_create(x, y, o26_StarRotate);
            obj.speed = 4;
            obj.direction = n;
        }
        
        instance_destroy();
    }
    
    if (o26_SoccerBall.combo < 3)
        o26_SoccerBall.combo += 1;
}
