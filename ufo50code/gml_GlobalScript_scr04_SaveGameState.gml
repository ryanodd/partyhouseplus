function scr04_SaveGameState()
{
    var _struct = {};
    
    with (o04_Liz)
    {
        _struct.playerX = qX;
        _struct.playerY = qY;
        _struct.playerDir = image_angle;
        _struct.playerColor = camo;
        _struct.playerLand = land;
        _struct.playerSafe = safe;
        _struct.playerDeltaX = deltaX;
        _struct.playerDeltaY = deltaY;
    }
    
    with (o04_Baby)
    {
        _struct.babyX = qX;
        _struct.babyY = qY;
        _struct.babyDir = image_angle;
        _struct.babyColor = camo;
        _struct.babyRescued = rescued;
        _struct.babyLand = land;
        _struct.babySafe = safe;
    }
    
    with (o04_Game)
    {
        _struct.fruits = fruits;
        _struct.rescuedBaby = rescuedBaby;
    }
    
    var n = 0;
    _struct.fruitX = array_create(0);
    _struct.fruitY = array_create(0);
    
    with (o04_Fruit)
    {
        _struct.fruitX[n] = x;
        _struct.fruitY[n] = y;
        n++;
    }
    
    n = 0;
    _struct.gatorX = array_create(0);
    _struct.gatorY = array_create(0);
    _struct.gatorDir = array_create(0);
    _struct.gatorMoveTimer = array_create(0);
    _struct.gatorState = array_create(0);
    _struct.gatorPatrolTimer = array_create(0);
    _struct.turnAmount = array_create(0);
    
    with (o04_EnemyCroc)
    {
        _struct.gatorX[n] = x;
        _struct.gatorY[n] = y;
        _struct.gatorDir[n] = moveDirection;
        _struct.gatorMoveTimer[n] = moveTimer;
        _struct.gatorState[n] = state;
        _struct.gatorPatrolTimer[n] = patrolTimer;
        _struct.turnAmount[n] = turnAmount;
        n++;
    }
    
    n = 0;
    _struct.swampX = array_create(0);
    _struct.swampY = array_create(0);
    
    with (o04_LandSwamp)
    {
        _struct.swampX[n] = x;
        _struct.swampY[n] = y;
        n++;
    }
    
    n = 0;
    _struct.swampDriedX = array_create(0);
    _struct.swampDriedY = array_create(0);
    
    with (o04_LandSwampDried)
    {
        _struct.swampDriedX[n] = x;
        _struct.swampDriedY[n] = y;
        n++;
    }
    
    return _struct;
}
