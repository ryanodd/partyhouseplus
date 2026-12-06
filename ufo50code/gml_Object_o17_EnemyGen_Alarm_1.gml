if (numEnemies > 0)
{
    if (enemyType == 0)
        instance_create(x, y, o17_Squito);
    
    numEnemies -= 1;
    alarm[1] = genTimerMax;
}
