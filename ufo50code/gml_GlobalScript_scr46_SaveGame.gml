function scr46_SaveGame(arg0)
{
    if (arg0 == 0 || arg0 == 99)
    {
        with (o46_Mas)
        {
            if (inRecordOrPlayback())
                return false;
            
            var normalizedLevel = 1;
            
            if (level == 0)
                normalizedLevel = 1;
            
            if (level == 1)
                normalizedLevel = 2;
            
            if (level == 2)
                normalizedLevel = 3;
            
            if (level == 3)
                normalizedLevel = 4;
            
            if (level == 4)
                normalizedLevel = 5;
            
            if (level == 5)
                normalizedLevel = 1;
            
            if (level == 6)
                normalizedLevel = 6;
            
            if (normalizedLevel > highestLevel)
                highestLevel = normalizedLevel;
            
            scrWriteReal("highestLevel", highestLevel);
            
            if (global.g46_scoretop[0] > highestScore)
                highestScore = global.g46_scoretop[0];
            
            if (global.g46_scoretop[1] > highestScore)
                highestScore = global.g46_scoretop[1];
            
            scrWriteReal("highestScore", highestScore);
            var numLetters = 0;
            
            for (var i = 0; i < array_length(global.g46_letters); i++)
                numLetters += global.g46_letters[i];
            
            if (numLetters > mostLetters)
                mostLetters = numLetters;
            
            scrWriteReal("mostLetters", mostLetters);
            
            if (global.g46_secretPhotos > mostSecretPhotos)
                mostSecretPhotos = global.g46_secretPhotos;
            
            scrWriteReal("mostSecretPhotos", mostSecretPhotos);
            var enemiesPhotoed = 0;
            
            for (var i = 1; i < array_length(global.g46_photoSprite); i++)
            {
                if (global.g46_photoSprite[i] != -1)
                    enemiesPhotoed++;
            }
            
            if (enemiesPhotoed > mostEnemiesPhotoed)
                mostEnemiesPhotoed = enemiesPhotoed;
            
            scrWriteReal("mostEnemiesPhotoed", mostEnemiesPhotoed);
            var displayScore = string_format(highestScore, 6, 0);
            displayScore = string_replace_all(displayScore, " ", "0");
            scrSetRecord(false, highestLevel);
            scrSetRecord(true, displayScore);
            scrSetDetail(1, mostEnemiesPhotoed);
            scrSetDetail(2, mostSecretPhotos);
            scrSetGoal(global.GOLD_WIN, -1);
            scrSetGoal(global.CHERRY_WIN, -1);
            scrSetGoal(global.GARDEN_WIN, -1);
        }
        
        return false;
    }
    else if (arg0 == 1)
    {
        with (o46_Mas)
        {
            highestLevel = scrReadReal("highestLevel", 1);
            highestScore = scrReadReal("highestScore", 0);
            mostLetters = scrReadReal("mostLetters", 0);
            mostSecretPhotos = scrReadReal("mostSecretPhotos", 0);
            mostEnemiesPhotoed = scrReadReal("mostEnemiesPhotoed", 0);
        }
    }
    
    return false;
}
