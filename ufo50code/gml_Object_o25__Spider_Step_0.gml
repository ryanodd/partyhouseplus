if (stunCount > 0)
{
    stunCount -= 1;
    exit;
}

if (shakeCount > 0)
    shakeCount -= 1;

enemy = instance_nearest(x, y, o25_Ant);

if (verify(enemy))
    distEnemy = distance_to_point(enemy.x, enemy.y);
else
    distEnemy = 9999;

queenEnemy = instance_nearest(x, y, o25__AntQueen);

if (hp < 1)
{
    if (top < sprite_height)
    {
        top += 1;
    }
    else
    {
        with (o25_AntChewed)
            instance_destroy();
        
        instance_create(x - 8, y - 8, o25__Food);
        instance_create(x, y - 8, o25__Food);
        instance_create(x + 8, y - 8, o25__Food);
        instance_create(x - 8, y, o25__Food);
        instance_create(x, y, o25__Food);
        instance_create(x + 8, y, o25__Food);
        instance_create(x - 8, y + 8, o25__Food);
        instance_create(x, y + 8, o25__Food);
        instance_create(x + 8, y + 8, o25__Food);
        instance_destroy();
    }
}

var ax = o25__Game.areaX;
var ay = o25__Game.areaY;
var aw = o25__Game.areaWidth;
var ah = o25__Game.areaHeight;

if (state == -2)
{
    if (substate == 0)
    {
        speed = 0;
        r = 5;
        
        if (moveCount > 0)
        {
            moveCount -= 1;
        }
        else
        {
            moveCount = 60;
            substate = 1;
            
            if (distEnemy < 64)
            {
                if (collision_line(x, y, enemy.x, enemy.y, obj_floor, false, true))
                {
                    r = 3;
                }
                else
                {
                    state = 0;
                    substate = 0;
                    ai = AI_ATTACK;
                    origX = -1;
                    origY = -1;
                    exit;
                }
            }
            
            if (distance_to_point(origX, origY) > 64)
            {
                moveCount = 120;
                move_towards_point(origX, origY, walkSpeed);
                direction += randSpace(10);
            }
            else if (rand(1, r) == 1)
            {
                if ((x - ax) < 48 && (y - ay) < 48)
                    direction = rand(280, 350);
                else if ((x - ax) < 48 && ((ay + ah) - y) < 48)
                    direction = rand(10, 80);
                else if (((ax + aw) - x) < 48 && (y - ay) < 48)
                    direction = rand(190, 260);
                else if (((ax + aw) - x) < 48 && ((ay + ah) - y) < 48)
                    direction = rand(100, 170);
                else if ((x - ax) < 48)
                    direction = rand(20, 160) - 90;
                else if (((ay + ah) - y) < 48)
                    direction = rand(20, 160);
                else if (((ax + aw) - x) < 48)
                    direction = rand(110, 250);
                else if ((y - ay) < 48)
                    direction = rand(200, 340);
                else
                    direction = rand(1, 360);
                
                speed = walkSpeed;
            }
            else
            {
                moveCount = 120;
                move_towards_point(origX, origY, walkSpeed);
                direction += randSpace(10);
            }
        }
    }
    else if (substate == 1)
    {
        if (moveCount > 0)
        {
            moveCount -= 1;
        }
        else
        {
            moveCount = spiderPause;
            substate = 0;
        }
        
        if ((x + hspeed) < (ax + 32) || (x + hspeed) > ((ax + aw) - 32))
            hspeed = -hspeed;
        
        if ((y + vspeed) < (ay + 48) || (y + vspeed) > ((ay + ah) - 8))
            vspeed = -vspeed;
    }
}
else if (state == -1)
{
    speed = 0;
    sprite_index = s25_SpiderEat;
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        with (o25_AntChewed)
            instance_destroy();
        
        moveCount = spiderPause;
        state = 0;
    }
}
else if (state == 0)
{
    speed = 0;
    r = 5;
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        moveCount = 120;
        state = 1;
        speed = walkSpeed;
        ai = AI_NO_GOAL;
        
        if (distEnemy < 80)
        {
            if (collision_line(x, y, enemy.x, enemy.y, obj_floor, false, true))
                r = 3;
            else
                ai = AI_ATTACK;
        }
        
        if (ai == AI_NO_GOAL)
        {
            ai = AI_EXPLORE;
            
            if (rand(1, r) == 1)
            {
                direction = rand(1, 360);
                speed = walkSpeed;
            }
            else if (instance_exists(queenEnemy))
            {
                move_towards_point(queenEnemy.x, queenEnemy.y, walkSpeed);
                direction += randSpace(45);
            }
            else
            {
                direction = rand(1, 360);
                speed = walkSpeed;
            }
            
            if ((x + hspeed) < ax || (x + hspeed) > (ax + aw))
                hspeed = -hspeed;
            
            if ((y + vspeed) < ay || (y + vspeed) > (ay + ah))
                vspeed = -vspeed;
        }
    }
}
else if (ai == AI_EXPLORE)
{
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        moveCount = spiderPause;
        state = 0;
    }
}
else if (ai == AI_ATTACK)
{
    if (!verify(enemy))
    {
        moveCount = spiderPause;
        state = 0;
    }
    else
    {
        move_towards_point(enemy.x, enemy.y, walkSpeed);
    }
    
    if (distEnemy < 8)
    {
        if (scrOnScreenEx(0))
            scrSfx(sfx_munch01, 81);
        
        state = -1;
        moveCount = spiderPause;
        speed = 0;
        instance_create(x, y + 16, o25_AntChewed);
        
        with (enemy)
        {
            nullDeath = true;
            
            if (!isCPU)
            {
                if (type == 0)
                {
                    with (o25_AntBlackQueen)
                    {
                        if (o25__Game.respawnCount[0] == 0)
                        {
                            alarm[1] = birthTimePlayer;
                            o25__Game.respawnCount[0] = birthTimePlayer;
                        }
                    }
                }
                else if (type == 1)
                {
                    with (o25_AntRedQueen)
                    {
                        if (o25__Game.respawnCount[1] == 0)
                        {
                            alarm[1] = birthTimePlayer;
                            o25__Game.respawnCount[1] = birthTimePlayer;
                        }
                    }
                }
            }
            
            instance_destroy();
        }
    }
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        moveCount = spiderPause;
        state = 0;
    }
}
else if (ai == AI_ATTACK_QUEEN)
{
    if (!verify(queenEnemy))
    {
        state = 0;
        moveCount = 20;
    }
    else if (!place_meeting(x, y, queenEnemy))
    {
        state = 0;
        moveCount = 20;
    }
}

if (state != -1)
{
    if (speed > 0)
        sprite_index = s25_SpiderWalk;
    else
        sprite_index = s25_Spider;
}

if ((x + hspeed) > ((ax + aw) - 24) || (x - hspeed) < (ax + 24))
    hspeed = 0;

if ((y + vspeed) > ((ay + ah) - 24) || (y - vspeed) < (ay + 24))
    vspeed = 0;

if (hspeed < 0)
    faceLeft = true;
else if (hspeed > 0)
    faceLeft = false;
