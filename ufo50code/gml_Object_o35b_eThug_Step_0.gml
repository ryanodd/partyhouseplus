if (!verify(o35b__Player))
{
    speed = 0;
    exit;
}

px = o35b__Player.x;
py = o35b__Player.y;
pDist = point_distance(x, y, px, py);

if (state == 0)
{
    if (pDist < 96)
    {
        with (o35b__Player)
            speed = 0;
        
        with (o35b__Game)
            event_perform(ev_other, ev_user1);
    }
}
else if (state == 2)
{
    if (canMove)
    {
        if (pDist < 24 && ap > 0 && o35b__Player.speed == 0)
        {
            with (o35b__Game)
                scrSfx(soundDamage, 40);
            
            with (o35b__Player)
            {
                speed = 3;
                
                if (instance_place(x + hspeed, y + vspeed, obj_floor) || instance_place(x + hspeed, y + vspeed, oEnemy))
                    speed = 0;
                
                with (instance_create(x, y, oFX_Pow))
                    depth = -1000;
            }
            
            o35b__Player.direction = point_direction(x, y, o35b__Player.x, o35b__Player.y);
            o35b__Player.hp -= 5;
            
            if (o35b__Player.hp < 1)
                o35b__Player.hp = 0;
            
            ap = 0;
            speed = 0;
        }
        else
        {
            move_towards_point(px, py, spd);
            steps += spd;
            
            if (steps >= stepsAP)
            {
                steps -= stepsAP;
                ap = 0;
            }
        }
        
        if (ap == 0)
        {
            canMove = false;
            speed = 0;
            moved = true;
            
            with (o35b__Game)
                event_perform(ev_other, ev_user2);
        }
    }
    else
    {
        speed = approach(speed, 0, 0.1);
    }
    
    if (place_meeting(x + hspeed, y + vspeed, o35b__Player) || place_meeting(x + hspeed, y + vspeed, oEnemy) || place_meeting(x + hspeed, y + vspeed, obj_floor))
        speed = 0;
}
