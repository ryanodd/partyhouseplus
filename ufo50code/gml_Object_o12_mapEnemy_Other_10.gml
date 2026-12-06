player = o12__Game.party[0];
target = instance_nearest(x, y, o12_Player);

if (instance_position(x, y, player))
    exit;
else if (player.dir == 0 && instance_position(x, y + 16, player))
    exit;
else if (player.dir == 1 && instance_position(x, y - 16, player))
    exit;
else if (player.dir == 2 && instance_position(x + 16, y, player))
    exit;
else if (player.dir == 3 && instance_position(x - 16, y, player))
    exit;

moved = false;
moveTime = 16;
moveAmount = 1;

if (o12__Game.rideHorse == 2)
{
    moveTime = 8;
    moveAmount = 2;
}

if (height == 0)
{
    if (abs(x - target.x) >= abs(y - target.y))
    {
        if (target.x < x && !instance_position(x - 16, y, obj_floor) && !instance_position(x - 16, y, o12_mapEnemy) && !instance_position(x - 16, y, o12_mapHigh))
        {
            moveTimer = moveTime;
            deltaX = -moveAmount;
            deltaY = 0;
            moved = true;
        }
        else if (target.x > x && !instance_position(x + 16, y, obj_floor) && !instance_position(x + 16, y, o12_mapEnemy) && !instance_position(x + 16, y, o12_mapHigh))
        {
            moveTimer = moveTime;
            deltaX = moveAmount;
            deltaY = 0;
            moved = true;
        }
    }
    
    if (!moved)
    {
        if (target.y < y && !instance_position(x, y - 16, obj_floor) && !instance_position(x, y - 16, o12_mapEnemy) && !instance_position(x, y - 16, o12_mapHigh))
        {
            moveTimer = moveTime;
            deltaX = 0;
            deltaY = -moveAmount;
        }
        else if (target.y > y && !instance_position(x, y + 16, obj_floor) && !instance_position(x, y + 16, o12_mapEnemy) && !instance_position(x, y + 16, o12_mapHigh))
        {
            moveTimer = moveTime;
            deltaX = 0;
            deltaY = moveAmount;
        }
        else if (target.x < x && !instance_position(x - 16, y, obj_floor) && !instance_position(x - 16, y, o12_mapEnemy) && !instance_position(x - 16, y, o12_mapHigh))
        {
            moveTimer = moveTime;
            deltaX = -moveAmount;
            deltaY = 0;
            moved = true;
        }
        else if (!instance_position(x + 16, y, obj_floor) && !instance_position(x + 16, y, o12_mapEnemy) && !instance_position(x + 16, y, o12_mapHigh))
        {
            moveTimer = moveTime;
            deltaX = moveAmount;
            deltaY = 0;
            moved = true;
        }
    }
}
else if (height == 1)
{
    if (abs(x - target.x) >= abs(y - target.y))
    {
        if (target.x < x && !instance_position(x - 16, y, obj_floor) && !instance_position(x - 16, y, o12_mapEnemy) && !instance_position(x - 16, y, o12_mapLow))
        {
            moveTimer = moveTime;
            deltaX = -moveAmount;
            deltaY = 0;
            moved = true;
        }
        else if (target.x > x && !instance_position(x + 16, y, obj_floor) && !instance_position(x + 16, y, o12_mapEnemy) && !instance_position(x + 16, y, o12_mapLow))
        {
            moveTimer = moveTime;
            deltaX = moveAmount;
            deltaY = 0;
            moved = true;
        }
    }
    
    if (!moved)
    {
        if (target.y < y && !instance_position(x, y - 16, obj_floor) && !instance_position(x, y - 16, o12_mapEnemy) && !instance_position(x, y - 16, o12_mapLow))
        {
            moveTimer = moveTime;
            deltaX = 0;
            deltaY = -moveAmount;
        }
        else if (target.y > y && !instance_position(x, y + 16, obj_floor) && !instance_position(x, y + 16, o12_mapEnemy) && !instance_position(x, y + 16, o12_mapLow))
        {
            moveTimer = moveTime;
            deltaX = 0;
            deltaY = moveAmount;
        }
        else if (target.x < x && !instance_position(x - 16, y, obj_floor) && !instance_position(x - 16, y, o12_mapEnemy) && !instance_position(x - 16, y, o12_mapLow))
        {
            moveTimer = moveTime;
            deltaX = -moveAmount;
            deltaY = 0;
            moved = true;
        }
        else if (!instance_position(x + 16, y, obj_floor) && !instance_position(x + 16, y, o12_mapEnemy) && !instance_position(x + 16, y, o12_mapLow))
        {
            moveTimer = moveTime;
            deltaX = moveAmount;
            deltaY = 0;
            moved = true;
        }
    }
}
else
{
    if (abs(x - target.x) >= abs(y - target.y))
    {
        if (target.x < x && !instance_position(x - 16, y, obj_floor) && !instance_position(x - 16, y, o12_mapEnemy))
        {
            moveTimer = moveTime;
            deltaX = -moveAmount;
            deltaY = 0;
            moved = true;
        }
        else if (target.x > x && !instance_position(x + 16, y, obj_floor) && !instance_position(x + 16, y, o12_mapEnemy))
        {
            moveTimer = moveTime;
            deltaX = moveAmount;
            deltaY = 0;
            moved = true;
        }
    }
    
    if (!moved)
    {
        if (target.y < y && !instance_position(x, y - 16, obj_floor) && !instance_position(x, y - 16, o12_mapEnemy))
        {
            moveTimer = moveTime;
            deltaX = 0;
            deltaY = -moveAmount;
        }
        else if (target.y > y && !instance_position(x, y + 16, obj_floor) && !instance_position(x, y + 16, o12_mapEnemy))
        {
            moveTimer = moveTime;
            deltaX = 0;
            deltaY = moveAmount;
        }
        else if (target.x < x && !instance_position(x - 16, y, obj_floor) && !instance_position(x - 16, y, o12_mapEnemy))
        {
            moveTimer = moveTime;
            deltaX = -moveAmount;
            deltaY = 0;
            moved = true;
        }
        else if (!instance_position(x + 16, y, obj_floor) && !instance_position(x + 16, y, o12_mapEnemy))
        {
            moveTimer = moveTime;
            deltaX = moveAmount;
            deltaY = 0;
            moved = true;
        }
    }
}
