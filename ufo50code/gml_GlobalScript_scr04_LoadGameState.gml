function scr04_LoadGameState(arg0)
{
    with (o04_Game)
    {
        scr04_ClearLevel();
        scr04_CreateLevel();
        
        with (o04_Liz)
        {
            x = arg0.playerX;
            y = arg0.playerY;
            image_angle = arg0.playerDir;
            camo = arg0.playerColor;
            land = arg0.playerLand;
            safe = arg0.playerSafe;
            deltaX = arg0.playerDeltaX;
            deltaY = arg0.playerDeltaY;
        }
        
        with (o04_Baby)
        {
            x = arg0.babyX;
            y = arg0.babyY;
            image_angle = arg0.babyDir;
            camo = arg0.babyColor;
            rescued = arg0.babyRescued;
            land = arg0.babyLand;
            safe = arg0.babySafe;
            
            if (rescued)
            {
                with (o04_Liz)
                    baby = other.id;
            }
        }
        
        with (o04_Game)
        {
            fruits = arg0.fruits;
            rescuedBaby = arg0.rescuedBaby;
        }
        
        with (o04_Fruit)
            instance_destroy();
        
        for (var i = 0; i < array_length(arg0.fruitX); i++)
            instance_create(arg0.fruitX[i], arg0.fruitY[i], o04_Fruit);
        
        with (o04_EnemyCroc)
            instance_destroy();
        
        for (var i = 0; i < array_length(arg0.gatorX); i++)
        {
            var _gator = instance_create(arg0.gatorX[i], arg0.gatorY[i], o04_EnemyCroc);
            
            with (_gator)
            {
                x = arg0.gatorX[i];
                y = arg0.gatorY[i];
                moveDirection = arg0.gatorDir[i];
                moveTimer = arg0.gatorMoveTimer[i];
                state = arg0.gatorState[i];
                patrolTimer = arg0.gatorPatrolTimer[i];
                turnAmount = arg0.turnAmount[i];
            }
        }
        
        with (o04_LandSwamp)
            instance_destroy();
        
        for (var i = 0; i < array_length(arg0.swampX); i++)
            instance_create(arg0.swampX[i], arg0.swampY[i], o04_LandSwamp);
        
        with (o04_LandSwampDried)
            instance_destroy();
        
        for (var i = 0; i < array_length(arg0.swampDriedX); i++)
            instance_create(arg0.swampDriedX[i], arg0.swampDriedY[i], o04_LandSwampDried);
        
        with (o04_Home)
            timer = 0;
    }
}
