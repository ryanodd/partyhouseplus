function scr04_CreateLevel()
{
    for (i = 0; i < 288; i++)
    {
        var obj = string_char_at(levelMap, i + 1);
        var xPos = i - (floor(i / 24) * 24);
        var yPos = floor(i / 24);
        
        if (obj == "L")
        {
            instance_create((xPos * 16) + 8, (yPos * 16) + 8, o04_Liz);
            obj = underLiz;
        }
        
        if (obj == "B")
        {
            instance_create((xPos * 16) + 8, (yPos * 16) + 8, o04_Baby);
            obj = underBaby;
        }
        
        if (obj == "H")
        {
            instance_create(xPos * 16, yPos * 16, o04_Home);
            obj = underHome;
        }
        
        if (obj == "G")
            instance_create(xPos * 16, yPos * 16, o04_Log);
        
        if (obj == "V")
            instance_create(xPos * 16, yPos * 16, o04_LogV);
        
        if (obj == "F")
        {
            instance_create(xPos * 16, yPos * 16, o04_Fruit);
            obj = underFruit1;
        }
        
        if (obj == "f")
        {
            instance_create(xPos * 16, yPos * 16, o04_Fruit);
            obj = underFruit2;
        }
        
        if (obj == "1" || obj == "2" || obj == "3" || obj == "4" || obj == "5" || obj == "6" || obj == "7" || obj == "8" || obj == "9")
        {
            var e = real(obj);
            enemy = instance_create((xPos * 16) + 8, (yPos * 16) + 8, enemyList[e][TYPE]);
            enemy.moveDirection = enemyList[e][LOOK_DIRECTION];
            
            if (enemyList[e][TYPE] == o04_EnemyCroc)
                enemy.turnAmount = enemyList[e][TURN_AMOUNT];
            
            obj = enemyList[e][UNDER_TILE];
        }
        
        if (obj == "O")
            instance_create(xPos * 16, yPos * 16, o04_Boulder);
        
        if (obj == "S")
        {
            instance_create(xPos * 16, yPos * 16, o04_BoulderSun);
            
            if (sunU)
            {
                var n = instance_create(xPos * 16, (yPos * 16) - 16, o04_TriggerStone);
                n.type = 1;
            }
            
            if (sunR)
            {
                var n = instance_create((xPos * 16) + 16, yPos * 16, o04_TriggerStone);
                n.type = 1;
            }
            
            if (sunD)
            {
                var n = instance_create(xPos * 16, (yPos * 16) + 16, o04_TriggerStone);
                n.type = 1;
            }
            
            if (sunL)
            {
                var n = instance_create((xPos * 16) - 16, yPos * 16, o04_TriggerStone);
                n.type = 1;
            }
        }
        
        if (obj == "R")
        {
            instance_create(xPos * 16, yPos * 16, o04_BoulderRain);
            
            if (rainU)
            {
                var n = instance_create(xPos * 16, (yPos * 16) - 16, o04_TriggerStone);
                n.type = 2;
            }
            
            if (rainR)
            {
                var n = instance_create((xPos * 16) + 16, yPos * 16, o04_TriggerStone);
                n.type = 2;
            }
            
            if (rainD)
            {
                var n = instance_create(xPos * 16, (yPos * 16) + 16, o04_TriggerStone);
                n.type = 2;
            }
            
            if (rainL)
            {
                var n = instance_create((xPos * 16) - 16, yPos * 16, o04_TriggerStone);
                n.type = 2;
            }
        }
        
        if (obj == "U")
        {
            var n = instance_create(xPos * 16, yPos * 16, o04_TriggerStone);
            n.type = 3;
            obj = "'";
        }
        
        if (obj == ".")
            instance_create(xPos * 16, yPos * 16, o04_LandGrass);
        
        if (obj == ":")
            instance_create(xPos * 16, yPos * 16, o04_LandSand);
        
        if (obj == "~")
            instance_create(xPos * 16, yPos * 16, o04_LandSwamp);
        
        if (obj == ";")
            instance_create(xPos * 16, yPos * 16, o04_LandSwampDried);
        
        if (obj == "'")
            instance_create(xPos * 16, yPos * 16, o04_LandRock);
        
        if (obj == "W")
            instance_create(xPos * 16, yPos * 16, o04_Water);
        
        if (obj == "|")
            instance_create(xPos * 16, yPos * 16, o04_Cliff);
        
        if (obj == "=")
            instance_create(xPos * 16, yPos * 16, o04_Steps);
    }
    
    with (o04_Cliff)
    {
        if (!instance_position(x + 8, y - 8, o04_Cliff))
            sprite_index = s04_CliffTop;
        else if (!instance_position(x + 8, y + 24, o04_Cliff))
            sprite_index = s04_CliffBottom;
        else
            sprite_index = s04_Cliff;
    }
}
