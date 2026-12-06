if (numEnemies > 0)
{
    if (enemyType == 0)
        instance_create(x, y, o17_FlyDive);
    
    numEnemies -= 1;
    alarm[0] = genTimerMax;
}
