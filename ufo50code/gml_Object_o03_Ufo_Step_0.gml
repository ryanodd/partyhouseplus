if (!verify(o03_Mas))
    exit;

event_inherited();

if (room == rm03_UFO_w6)
    sprite_index = s03_UfoProto;

if (bubbled)
    exit;

if (fire1pressed)
{
    if (!verify(slash))
    {
        if (room == rm03_UFO_w6)
        {
            with (o03_Mas)
                scrSfx(soundSlash, 40);
            
            slash = instance_create(x + (10 * tdir), y, oUFOSlash);
            slash.sprite_index = s03_UfoProtoShot;
            slash.face = tdir;
            slash.dad = id;
            slash.type = gameNum;
            
            if (ySpeed > 0.4)
                ySpeed -= 0.3;
            
            with (slash)
                event_user(0);
        }
        else
        {
            with (o03_Mas)
                scrSfx(soundSlash, 40);
            
            slash = instance_create(x + (10 * tdir), y, oUFOSlash);
            slash.face = tdir;
            slash.dad = id;
            slash.type = gameNum;
            
            if (ySpeed > 0.4)
                ySpeed -= 0.3;
            
            with (slash)
                event_user(0);
        }
    }
}

var _enemyHit = false;
var enemyCol = instance_place(x, y, oEnemy);

if (verify(enemyCol))
{
    if (enemyCol.dangerous)
        _enemyHit = true;
}

if (_enemyHit || instance_place(x, y, oBlockPar) || instance_place(x, y, oHarm))
{
    with (o03_Mas)
    {
        if (stateBgm == 2)
        {
            muteBGM();
            stateBgm = 0;
        }
        
        scrSfx(soundUfoDie, 70);
    }
    
    scrFX(sUFOExplode, 1, x, y);
    var bubbleCol = instance_place(x, y, oUFOCrumble);
    var sandCol = instance_place(x, y, oUFOPillar);
    var bballcol = instance_place(x, y, oUFOBall);
    
    with (bubbleCol)
        scrUFOCrashDamage();
    
    with (sandCol)
        scrUFOCrashDamage();
    
    with (enemyCol)
        scrUFOCrashDamage();
    
    with (bballcol)
        scrUFOCrashDamage();
    
    scrFFrame(10);
    global.g03_lives--;
    global.g03_totalCrashes++;
    
    if (global.g03_lives < 0)
        muteBGM();
    
    if (global.numPlayers == 2)
    {
        if (num == 0)
            o03_Mas.spawnTimeP1 = 90;
        else
            o03_Mas.spawnTimeP2 = 90;
    }
    else
    {
        o03_Mas.spawnTime = 20;
    }
    
    with (slash)
        instance_destroy();
    
    instance_destroy();
    exit;
}

var teleport = instance_place(x, y, o03_TeleA);

if (verify(teleport))
{
    if (teleport.active)
    {
        with (o03_Mas)
            scrSfx(soundTeleport, 50);
        
        scrFFrame(10);
        tTeleport = 90;
        var oTel = teleport.oTel;
        x = oTel.x + 8;
        xx = x;
        y = oTel.y + 8;
        yy = y;
        teleport.active = false;
        oTel.active = false;
        var teleFX;
        teleFX[0] = instance_create(teleport.x + 8, teleport.y + 8, o03_Fx2);
        teleFX[1] = instance_create(oTel.x + 8, oTel.y + 8, o03_Fx2);
        
        for (var i = 0; i < 2; i++)
        {
            teleFX[i].sprite_index = sWCircle;
            teleFX[i].image_index = 1;
            teleFX[i].depth = -10;
        }
    }
}

var goal = instance_place(x, y, o03_Goal);

if (verify(goal))
{
    with (o03_Mas)
    {
        if (global.cheatID == 0)
        {
            var _isWarp = false;
            var _muteBgm = false;
            
            if (stateBgm == 2)
                _muteBgm = true;
            
            if ((currStage % 10) == 3 && !goal.isWarp)
                _muteBgm = true;
            
            if ((currStage % 10) == 4)
                _muteBgm = true;
            
            if ((currStage % 10) == 8)
                _muteBgm = true;
            
            if (currStage == 47)
                _muteBgm = true;
            
            if (_muteBgm)
            {
                muteBGM();
                stateBgm = 0;
            }
            
            scrSfx(soundWarp, 70);
            progressCount = goal.progressCount;
            transUfoX = other.x;
            transUfoY = other.y;
            currRoom += progressCount;
            currStage += progressCount;
            transSpeed = progressCount * 4;
            nview = currRoom * 384;
            rtrans = 1;
        }
        else if (global.cheatID == 1)
        {
            var _warpSound = true;
            global.g03_score = o03_Mas.points;
            
            if (room == rm03_UFO_w1)
            {
                room_goto(rm03_UFO_w2);
            }
            else if (room == rm03_UFO_w2)
            {
                room_goto(rm03_UFO_w3);
            }
            else if (room == rm03_UFO_w3)
            {
                room_goto(rm03_UFO_w4);
            }
            else if (room == rm03_UFO_w4)
            {
                room_goto(rm03_UFO_w5);
            }
            else
            {
                _warpSound = false;
                instance_create(x, y, o03_LevelEnd);
            }
            
            if (_warpSound)
                scrSfx(soundWarp, 70);
        }
        else if (global.cheatID == 2)
        {
            global.crashToTerminal = 2;
            scrClearCheats();
            scrExitToLibrary();
        }
    }
    
    instance_destroy();
}
