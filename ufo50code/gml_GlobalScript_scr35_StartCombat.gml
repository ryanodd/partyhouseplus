function scr35_StartCombat(arg0, arg1)
{
    with (o35_Game)
        scrSfx(soundEncounter, 80);
    
    o35_Game.fightCount += 1;
    o35_Game.gameState = UnknownEnum.Value_1;
    o35_Game.essenceGained = arg1;
    o35_Game.combatStartHp = o35_Game.hp;
    o35_Game.waitCount = 0;
    o35_Game.inputDelay = 0;
    o35_Game.spellTime = 0;
    
    if (o35_Game.isShielded > 0)
        o35_Game.isShielded = max(o35_Game.isShielded, 20);
    
    if (o35_Game.isHasted > 0)
        o35_Game.isHasted = max(o35_Game.isHasted, 15);
    
    if (o35_Game.isPowerful > 0)
        o35_Game.isPowerful = max(o35_Game.isPowerful, 20);
    
    if (o35_Game.isBurning > 0)
        o35_Game.isBurning = max(o35_Game.isBurning, 5);
    
    if (o35_Game.isSlimed > 0)
        o35_Game.isSlimed = max(o35_Game.isSlimed, 20);
    
    instance_create(192, camera_get_view_y(view_get_camera(0)) + 216 + 48, o35_Player);
    var FGNum = arg0[0][0];
    var FGOff = scrIRandomRange(48, 112);
    var BGNum = arg0[1][0];
    var BGOff = scrIRandomRange(48, 112);
    
    for (var _i = 0; _i < FGNum; _i++)
    {
        var _enemyObj = instance_create(camera_get_view_x(view_get_camera(0)) + 112 + FGOff, (camera_get_view_y(view_get_camera(0)) + 216) - 64, arg0[0][_i + 1]);
        _enemyObj.state = UnknownEnum.Value_m1;
        _enemyObj.inForeground = true;
        _enemyObj.depth = 10 - (mask_index == s35_eBoxSmall);
        
        if (object_index == o35__EnemyMap)
        {
            _enemyObj.hp -= floor(damageTaken / (FGNum + BGNum));
            _enemyObj.isShielded = isShielded;
            _enemyObj.isHasted = isHasted;
            _enemyObj.isPoisoned = isPoisoned;
            _enemyObj.isBurning = isBurning;
            _enemyObj.isStone = isStone;
            _enemyObj.isFrozen = isFrozen;
        }
        
        FGOff = (FGOff + 64) % 160;
    }
    
    for (var _i = 0; _i < BGNum; _i++)
    {
        var _enemyObj = instance_create(camera_get_view_x(view_get_camera(0)) + 112 + BGOff, (camera_get_view_y(view_get_camera(0)) + 216) - 80, arg0[1][_i + 1]);
        _enemyObj.state = UnknownEnum.Value_m1;
        _enemyObj.inForeground = false;
        _enemyObj.depth = 20 + (mask_index == s35_eBoxSmall);
        
        if (object_index == o35__EnemyMap)
        {
            _enemyObj.hp -= floor(damageTaken / (FGNum + BGNum));
            _enemyObj.isShielded = isShielded;
            _enemyObj.isHasted = isHasted;
            _enemyObj.isPoisoned = isPoisoned;
            _enemyObj.isBurning = isBurning;
            _enemyObj.isStone = isStone;
            _enemyObj.isFrozen = isFrozen;
        }
        
        BGOff = (BGOff + 64) % 160;
    }
}

enum UnknownEnum
{
    Value_m1 = -1,
    Value_1 = 1
}
