function scr19_EnemyMapSpawn(arg0, arg1)
{
    var spawnType, spawnSet;
    
    if (room == rm19_divers01)
    {
        spawnType = o19_enemyMap01;
        spawnSet = scrChoose(10, 10, 10, 11, 11, 13);
    }
    else if (room == rm19_divers02)
    {
        spawnType = o19_enemyMap01;
        spawnSet = scrChoose(20, 21, 22);
    }
    else if (room == rm19_divers03)
    {
        spawnType = o19_enemyMap08;
        spawnSet = scrChoose(30, 31);
    }
    else if (room == rm19_divers04)
    {
        spawnType = o19_enemyMap04;
        spawnSet = scrChoose(43, 43, 44);
    }
    else if (room == rm19_divers05)
    {
    }
    else if (room == rm19_divers06)
    {
        spawnType = o19_enemyMap06;
        spawnSet = scrChoose(60, 60, 61);
    }
    else if (room == rm19_divers07)
    {
        spawnType = o19_enemyMap04;
        spawnSet = scrChoose(70, 71);
    }
    
    var mapEnemy = instance_create(arg0, arg1, spawnType);
    mapEnemy.spawnSet = spawnSet;
}
