suppressBgmChange = false;

if (tBgmStart != -1)
{
    if (tBgmStart-- <= 0)
    {
        tBgmStart = -1;
        scr41_PlayBGM();
    }
}

if (room == rm41_SmallMeta)
    global.solutionState = true;
else
    global.solutionState = false;

timeInRoom++;

if (COMPLEX_TIME && !timeReversed && room != rm41_RegularEnding)
{
    if (global.mmLevel == LEVEL_REGULAR)
        clockFrames++;
    else if (global.mmLevel == LEVEL_SMALL)
        clockFrames += 0.0167;
    
    if (clockFrames >= 60)
    {
        clockFrames = 0;
        scr41_AdvanceClock(1);
    }
}

if (global.mmStars > 9999)
    global.mmStars = 9999;

if (global.mmStarsToGain)
{
    if (global.mmStarsTimer)
    {
        global.mmStarsTimer--;
        
        if (global.mmStarsTimer == 0)
        {
            global.mmStarsToGain--;
            global.mmStarsTimer = 6;
            
            if (global.mmStars < 9999)
            {
                scrSfx(soundStarGain, 70);
                global.mmStars++;
                
                if (global.mmStars >= GARDEN_GOAL)
                    scrWin(global.GARDEN_WIN);
            }
            
            if (global.mmStarsToGain == 0)
                scrSaveGame(0);
        }
    }
}
else
{
    global.mmStarsTimer = 0;
}

if (global.mmHPgain > 0)
{
    if (global.mmHPtimer)
    {
        global.mmHPtimer--;
        
        if (global.mmHPtimer == 0)
        {
            scrSfx(soundHeartGain, 69);
            global.mmHPgain--;
            global.mmHPtimer = 6;
            global.mmHP++;
            
            if (global.mmHP > global.mmHPmax)
                global.mmHP = global.mmHPmax;
        }
    }
}
else
{
    global.mmHPtimer = 0;
    global.mmHPgain = 0;
}

if (room == rm41_Small && timeInRoom == 1)
    fullStarCount = instance_number(o41_StarSmall);

if (room == rm41_Small && timeInRoom >= 2)
{
    instance_deactivate_object(o41_Moth);
    instance_deactivate_object(o41_MothPupa);
    instance_deactivate_object(o41_Bug);
    instance_deactivate_object(o41_CarpetBeetle);
    instance_deactivate_object(o41_Cricket);
    instance_deactivate_object(o41_Invincibeetle);
    instance_deactivate_object(o41_WallClimber);
    instance_deactivate_object(o41_ArmyAnt);
    instance_deactivate_object(o41_DeadFly);
    instance_deactivate_object(o41_PlasmageEnemy);
    instance_deactivate_object(o41_ArmyAnt);
    instance_deactivate_object(o41_PlasmoidFighter);
    instance_deactivate_object(o41_Max);
    instance_deactivate_object(o41__MovingPlatform);
    instance_deactivate_object(o41__Platform);
    instance_deactivate_object(o41__Wall);
    instance_deactivate_object(o41__WallBreakable);
    instance_deactivate_object(o41__Spring);
    instance_deactivate_object(o41__NPC);
    instance_deactivate_object(o41__Pickup);
    instance_deactivate_object(o41__Item);
    instance_deactivate_object(o41__Thrown);
    var leftBound = ((floor((camera_get_view_x(view_get_camera(0)) - CHAMBER_TOP_SM) / ATOM_DIM_SM) * ATOM_DIM_SM) + CHAMBER_LEFT_SM) - 2;
    var rightBound = leftBound + (2 * ATOM_DIM_SM) + 2;
    var topBound = (floor((camera_get_view_y(view_get_camera(0)) - CHAMBER_TOP_SM) / ATOM_DIM_SM) * ATOM_DIM_SM) + CHAMBER_TOP_SM;
    var bottomBound = topBound + (2 * ATOM_DIM_SM) + 2;
    scrActivateRegion(leftBound, topBound, rightBound - leftBound, bottomBound - topBound, true);
}

if (verify(oTransition) && room != rm41_Small)
{
    scr41_Freeze();
    
    if (scrTransitionDone())
        scr41_Unfreeze();
}
else if (timeStop)
{
    scr41_Freeze();
    timeStop--;
    
    if (timeStop == 0)
    {
        muteBGM();
        tBgmStart = tBgmStartDefault;
        scr41_Unfreeze();
    }
}

if (global.mmUpgrades[UP_BUGSAFE])
    scr41_MakeBugsHarmless();

if (global.mmUpgrades[UP_IMMUNE])
{
    with (o41_Enemy7)
        harmful = false;
    
    with (o41_Enemy7Cave)
        harmful = false;
}

if (room == rm41_Small && atomX == 2)
{
    if (atomY < 2)
    {
        waterDropTimer++;
        
        if (waterDropTimer >= 350)
        {
            waterDropTimer = 0;
            scr41_FireProjectile(o41_WaterDrop, 2336, 112, 0, 0);
        }
    }
}

if (nuclearBlast)
{
    nuclearBlast--;
    screenShake = 8;
    
    if ((nuclearBlast % 10) == 0)
        whiteScreen = !whiteScreen;
    
    if ((nuclearBlast % 8) == 0)
    {
        repeat (8)
        {
            var damageX = scrIRandomRange(0, 24);
            var damageY = scrIRandomRange(0, 13);
            scrFX(s41_Explosion, 0.2, camera_get_view_x(view_get_camera(0)) + (damageX * 16), camera_get_view_y(view_get_camera(0)) + (damageY * 16));
        }
    }
    
    if ((nuclearBlast % 48) == 0)
    {
        with (o41__PickupCreature)
        {
            if (!nuclearImmune && x > 0 && x < room_width && y > 0 && y < room_height)
            {
                hp -= 2;
                hurtTimer = 24;
            }
        }
        
        with (o41__Pickup)
        {
            if (!nuclearImmune && x > 0 && x < room_width && y > 0 && y < room_height)
            {
                hp--;
                hurtTimer = 24;
            }
        }
        
        scr41_DamageMini(0.5);
    }
    
    if (nuclearBlast == 0)
    {
        whiteScreen = false;
        screenShake = false;
        
        with (o41__PickupCreature)
        {
            if (!nuclearImmune && x > 0 && x < room_width && y > 0 && y < room_height)
                hp = 0;
        }
    }
}

if (room == rm41_SmallDoorknob && instance_exists(o41_KingMittens) && !instance_exists(o41_GearFaceBoss))
{
    throneTimer++;
    
    if (throneTimer >= 608)
    {
        if ((throneTimer % 16) == 0)
        {
            var sparkleX = scrIRandomRange(720, 736);
            var sparkleY = scrIRandomRange(144, 160);
            scrFX(sFX_StarRotate, 0.1, sparkleX, sparkleY);
        }
    }
    
    if (throneTimer == 656)
        throneTimer = 0;
}
else
{
    throneTimer = 0;
}

if (verify(o41_Mini))
{
    if (room == rm41_Regular)
    {
        atomX = floor((o41_Mini.x - CHAMBER_LEFT) / ATOM_DIM);
        atomY = floor((o41_Mini.y - CHAMBER_TOP) / ATOM_DIM);
    }
    
    if (room == rm41_Small)
    {
        atomX = floor((o41_Mini.x - CHAMBER_LEFT_SM) / ATOM_DIM_SM);
        atomY = floor((o41_Mini.y - CHAMBER_TOP_SM) / ATOM_DIM_SM);
    }
    
    if (room == rm41_SmallPathToClock)
    {
        if (o41_Mini.y > 320)
            atomY = 1;
        else
            atomY = 0;
        
        if (o41_Mini.x > 2736)
            atomX = 4;
        else if (o41_Mini.x > 1376)
            atomX = 3;
        else
            atomX = 2;
    }
    
    if (room == rm41_SmallWirePath)
    {
        if (o41_Mini.y > 440)
            atomY = 4;
        else
            atomY = 3;
        
        if (o41_Mini.x > 2560)
            atomX = 7;
        else if (o41_Mini.x > 2160)
            atomX = 6;
        else if (o41_Mini.x > 1744)
            atomX = 5;
        else if (o41_Mini.x > 1312)
            atomX = 4;
        else if (o41_Mini.x > 896)
            atomX = 3;
        else if (o41_Mini.x > 480)
            atomX = 2;
        else
            atomX = 1;
    }
    
    if (room == rm41_SmallDrop)
    {
        if (o41_Mini.y < 208)
            atomY = 1;
        else if (o41_Mini.y < 976)
            atomY = 2;
        else
            atomY = 3;
        
        if (o41_Mini.x > 1536)
            atomX = 3;
        else if (o41_Mini.x > 768)
            atomX = 2;
        else
            atomX = 1;
    }
    
    if (o41_Mini.onGround && scr41_GetLevel() == LEVEL_SMALL)
    {
        smallX = (floor(o41_Mini.x / 16) * 16) + 8;
        smallY = o41_Mini.y;
    }
    
    global.mmFaceDirection = o41_Mini.faceDirection;
}

with (o41__PickupCreature)
{
    if (isBoss && verify(global.mmBoss))
    {
        global.mmBoss.type = object_index;
        global.mmBoss.hp = hp;
        global.mmBoss.xPos = x;
        global.mmBoss.yPos = y;
        global.mmBoss.subX = subX;
        global.mmBoss.subY = subY;
        global.mmBoss.deltaX = deltaX;
        global.mmBoss.deltaY = deltaY;
        global.mmBoss.roomID = roomID;
        global.mmBoss.microSeed = microSeed;
        global.mmBoss.subFlag = subFlag;
        global.mmBoss.faceDirection = faceDirection;
        global.mmBoss.timer = timer;
    }
}

if (godMode)
    global.mmHP = global.mmHPmax;

scr41_TriggerEvents();
