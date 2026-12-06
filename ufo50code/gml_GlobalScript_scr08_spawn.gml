function scr08_spawn(arg0, arg1, arg2)
{
    var _xGrid = arg0;
    var _yGrid = arg1;
    var _enemyNum = arg2;
    var _x = (_xGrid * 32) + 16;
    var _y = (_yGrid * 32) + 16;
    var _enemySpawned = instance_create(_x, _y, enemyType[_enemyNum]);
    
    if (!_enemySpawned.invincible)
        spawnCount++;
    
    return _enemySpawned;
}
