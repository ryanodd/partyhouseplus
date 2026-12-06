if (blink > 0)
{
    blink -= 1;
}
else
{
    blinkToggle = false;
    alarm[11] = -1;
}

if (!isCPU)
    exit;

if (stunCount > 0)
{
    stunCount -= 1;
    exit;
}

scr25_SetAnimationDir();
food = instance_nearest(x, y, o25__Food);

if (verify(food))
    distFood = distance_to_point(food.x, food.y);
else
    distFood = 9999;

if (type == TYPE_BLACK)
    player = instance_nearest(x, y, o25_Player);
else
    player = instance_nearest(x, y, o25_PlayerR);

if (verify(player))
    distPlayer = distance_to_point(player.x, player.y);
else
    distPlayer = 9999;

if (type == TYPE_BLACK)
    enemy = instance_nearest(x, y, o25_AntRed);
else
    enemy = instance_nearest(x, y, o25_AntBlack);

if (verify(enemy))
    distEnemy = distance_to_point(enemy.x, enemy.y);
else
    distEnemy = 9999;

if (type == TYPE_BLACK)
{
    queen = instance_nearest(x, y, o25_AntBlackQueen);
    queenEnemy = instance_nearest(x, y, o25_AntRedQueen);
}
else
{
    queen = instance_nearest(x, y, o25_AntRedQueen);
    queenEnemy = instance_nearest(x, y, o25_AntBlackQueen);
}

if (state == ANTSTATE_IDLE)
{
    speed = 0;
    r = 5;
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        moveCount = 50;
        state = ANTSTATE_ACTIVE;
        speed = walkSpeed;
        ai = AI_NO_GOAL;
        
        if (command > 0)
        {
            if (command == 1)
            {
                ai = -1;
            }
            else if (command == 2)
            {
                aiPrev = ai;
                ai = AI_HOLD;
                speed = 0;
            }
            else if (command == 3)
            {
                if (!instance_exists(player))
                    ai = -1;
                else if (collision_line(x, y, player.x, player.y, obj_floor, false, true))
                    r = 3;
                else
                    ai = AI_FOLLOW_PLAYER;
            }
        }
        else if (type == 0 && class == 0 && carryFood)
        {
            if (!instance_exists(queen))
                ai = -1;
            else if (collision_line(x, y, queen.x, queen.y, obj_floor, false, true))
                r = 3;
            else
                ai = AI_RETURN_FOOD;
        }
        else if (o25__Game.versus && type == 1 && class == 0 && carryFood)
        {
            if (!instance_exists(queen))
                ai = -1;
            else if (collision_line(x, y, queen.x, queen.y, obj_floor, false, true))
                r = 3;
            else
                ai = AI_RETURN_FOOD;
        }
        else if (type == 1 && class == 0 && carryFood && distEnemy < 32)
        {
            if (collision_line(x, y, enemy.x, enemy.y, obj_floor, false, true))
            {
                r = 3;
            }
            else
            {
                ai = AI_ATTACK;
                
                if (instance_exists(enemy))
                    direction = point_direction(x, y, enemy.x, enemy.y);
                
                scr25_SetAnimationDir();
            }
        }
        else if (distEnemy < 64)
        {
            if (collision_line(x, y, enemy.x, enemy.y, obj_floor, false, true))
            {
                r = 3;
            }
            else
            {
                ai = AI_ATTACK;
                
                if (instance_exists(enemy))
                    direction = point_direction(x, y, enemy.x, enemy.y);
                
                scr25_SetAnimationDir();
            }
        }
        else if (carryFood)
        {
            if (!instance_exists(queen))
                ai = -1;
            else if (collision_line(x, y, queen.x, queen.y, obj_floor, false, true))
                r = 3;
            else
                ai = AI_RETURN_FOOD;
        }
        else if (distFood < 64)
        {
            if (!collision_line(x, y, food.x, food.y, obj_floor, false, true))
                ai = AI_FIND_FOOD;
        }
        
        if (ai == AI_NO_GOAL)
        {
            ai = AI_EXPLORE;
            
            if (rand(1, r) == 1)
            {
                direction = rand(1, 360);
                speed = walkSpeed;
            }
            else if (carryFood && command != 1 && verify(queen))
            {
                move_towards_point(queen.x, queen.y, walkSpeed);
                direction += randSpace(45);
            }
            else if (!carryFood && verify(food) && rand(1, 3) < 3)
            {
                ai = AI_FIND_FOOD;
            }
            else if (verify(queenEnemy))
            {
                move_towards_point(queenEnemy.x, queenEnemy.y, walkSpeed);
                direction += randSpace(45);
            }
            else
            {
                direction = rand(1, 360);
                speed = walkSpeed;
            }
            
            if (collision_rectangle((x - 8) + hspeed, y, x + 7 + hspeed, y + 7, obj_floor, 0, 1))
                hspeed *= -1;
            
            if (collision_rectangle(x - 8, y + vspeed, x + 7, y + 7 + vspeed, obj_floor, 0, 1))
                vspeed *= -1;
        }
    }
}
else if (ai == AI_FIND_FOOD)
{
    if (!food)
    {
        moveCount = 0;
        speed = 0;
    }
    else
    {
        move_towards_point(food.x, food.y, walkSpeed);
    }
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        moveCount = 20;
        state = 0;
    }
}
else if (ai == AI_RETURN_FOOD)
{
    if (instance_exists(queen))
        move_towards_point(queen.x, queen.y, walkSpeed);
    else
        moveCount = 0;
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        moveCount = 20;
        state = 0;
    }
}
else if (ai == AI_FOLLOW_PLAYER)
{
    if (!instance_exists(player))
    {
        command = 0;
    }
    else if (distPlayer > 16)
    {
        move_towards_point(player.x, player.y, walkSpeed);
    }
    else
    {
    }
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        moveCount = 20;
        state = 0;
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
        moveCount = 20;
        state = 0;
    }
}
else if (ai == AI_ATTACK)
{
    if (!verify(enemy))
    {
        moveCount = 0;
        speed = 0;
    }
    else if (class == 1 && distEnemy < 48)
    {
        scrSfx(sfx_shot04, 10);
        scr25_AcidShot();
    }
    else
    {
        move_towards_point(enemy.x, enemy.y, walkSpeed);
    }
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        moveCount = 20;
        state = 0;
    }
}
else if (ai == AI_ATTACK_QUEEN)
{
    if (!verify(queenEnemy))
        scr25_SetAntAI(aiPrev, 20);
    else if (!place_meeting(x, y, queenEnemy))
        scr25_SetAntAI(aiPrev, 20);
}
else if (ai == AI_ATTACK_SPIDER)
{
    obj = instance_nearest(x, y, o25__Spider);
    
    if (!verify(obj))
        scr25_SetAntAI(aiPrev, 20);
    else if (!place_meeting(x, y, obj))
        scr25_SetAntAI(aiPrev, 20);
}
else if (ai == AI_HOLD)
{
    moveCount = 0;
    speed = 0;
    
    if (verify(enemy))
        direction = point_direction(x, y, enemy.x, enemy.y);
    
    scr25_SetAnimationDir();
    
    if (class == CLASS_SOLDIER && distEnemy < 48)
        scr25_AcidShot();
}

if (collision_rectangle((x - 8) + hspeed, y, x + 7 + hspeed, y + 7, obj_floor, 0, 1))
    hspeed = 0;

if (collision_rectangle(x - 8, y + vspeed, x + 7, y + 7 + vspeed, obj_floor, 0, 1))
    vspeed = 0;

if (hspeed < 0)
    faceLeft = true;
else if (hspeed > 0)
    faceLeft = false;
