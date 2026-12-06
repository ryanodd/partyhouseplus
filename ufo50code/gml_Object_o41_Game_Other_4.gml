tBgmStart = tBgmStartDefault;

if (openTheDoor)
    tBgmStart = -1;

timeInRoom = 0;
state = STATE_PLAY;
futureState = state;
prevState = state;
stateTimer = 0;
subState = 0;

if (!verify(o41_Mini))
    instance_create(-32, -32, o41_Mini);

if (!verify(o41_Mini))
    exit;

with (o41_Mini)
    faceDirection = global.mmFaceDirection;

if (justStarted)
{
    if (!eventTracker[EVENT_INTRO])
    {
        tBgmStart = -1;
        instance_create(176, 144, o41_Mirror);
        instance_create(240, 140, o41_Babysitter);
        
        with (o41_Door)
            image_index = 1;
        
        scr41_LoadCutScene(CUT_INTRO);
        eventTracker[EVENT_INTRO] = true;
        scrResetSpeedRun();
    }
    
    scr41_ReconcileEvents();
}

if (timeReversed && room == rm41_Regular)
{
    tBgmStart = -1;
    instance_create(176, 144, o41_Mirror);
    var amy = instance_create(240, 140, o41_Babysitter);
    
    with (amy)
        talking = true;
    
    instance_create(0, 0, o41_FinalDialogue);
    
    with (o41_Door)
    {
        image_index = 1;
        depth = 10;
        var wall = collision_point(x + 24, y + 32, oJPlat___Wall, 0, 0);
        
        with (wall)
            instance_destroy();
        
        var plat = collision_point(252, 140, oJPlat____Floor, 0, 0);
        
        with (plat)
            instance_destroy();
    }
    
    exit;
}

if (justDied)
{
    scr41_AdvanceClock(60);
    scrSaveGame(0);
    maxRoom = maxHomeRoom;
    maxDir = maxHomeDir;
    maxX = maxHomeX;
    maxY = maxHomeY;
    global.mmHPgain = global.mmHPmax - global.mmHP;
    global.mmHPtimer = 32;
    microInterior = false;
    microDoorX = 0;
    microDoorY = 0;
    
    if (global.mmPrevLevel == LEVEL_SMALL)
    {
        o41_Mini.aX = (atomX * ATOM_DIM) + CHAMBER_LEFT + (ATOM_DIM / 2);
        o41_Mini.aY = (atomY * ATOM_DIM) + CHAMBER_TOP + (ATOM_DIM / 2) + 4;
        o41_Mini.x = o41_Mini.aX;
        o41_Mini.y = o41_Mini.aY;
        interior = false;
    }
    else if (global.mmPrevLevel == LEVEL_MICRO)
    {
        o41_Mini.aX = smallX;
        o41_Mini.aY = smallY;
        
        if (!interior)
        {
            atomX = floor((o41_Mini.aX - CHAMBER_LEFT_SM) / ATOM_DIM_SM);
            atomY = floor((o41_Mini.aY - CHAMBER_TOP_SM) / ATOM_DIM_SM);
        }
        else
        {
            atomX = intAtomX;
            atomY = intAtomY;
        }
        
        o41_Mini.aX = (atomX * ATOM_DIM) + CHAMBER_LEFT + (ATOM_DIM / 2);
        o41_Mini.aY = (atomY * ATOM_DIM) + CHAMBER_TOP + (ATOM_DIM / 2) + 4;
        o41_Mini.x = o41_Mini.aX;
        o41_Mini.y = o41_Mini.aY;
        interior = false;
    }
    
    scr41_ReconcileEvents();
}

showInventory = false;

if (room == rm41_Regular)
{
    for (var i = 0; i < UP_NUM_VISIBLE_UPGRADES; i++)
    {
        if (global.mmUpgrades[i])
            showInventory = true;
    }
}

scr41_GetLevel();

if (!justStarted && !justDied)
{
    if (suppressBgmChange)
        tBgmStart = -1;
    
    if (global.mmPrevLevel == LEVEL_REGULAR && global.mmLevel == LEVEL_SMALL)
    {
        scrTransition(TRANS_SHRINK_OUT_TYPE, TRANS_SHRINK_OUT_LENGTH, 0, -50, true);
        var leftX = (atomX * ATOM_DIM_SM) + CHAMBER_LEFT_SM;
        var rightX = (atomX * ATOM_DIM_SM) + CHAMBER_LEFT_SM + ATOM_DIM_SM;
        var topY = (atomY * ATOM_DIM_SM) + CHAMBER_TOP_SM;
        var bottomY = (atomY * ATOM_DIM_SM) + CHAMBER_TOP_SM + ATOM_DIM_SM;
        var miniStart = collision_rectangle(leftX, topY, rightX, bottomY, o41_MiniStart, false, true);
        var startX, startY;
        
        if (diedAtomX == atomX && diedAtomY == atomY)
        {
            startX = diedSmallX;
            startY = diedSmallY;
        }
        else if (verify(miniStart))
        {
            startX = miniStart.x;
            startY = miniStart.y;
        }
        else
        {
            startX = round((leftX + rightX) / 2);
            startY = round((topY + bottomY) / 2);
        }
        
        with (o41_Mini)
        {
            aX = startX;
            aY = startY;
            x = aX;
            y = aY;
            var creature = instance_place(x, y, o41__PickupCreature);
            
            if (verify(creature))
            {
                creature.hp = 0;
                creature.willExplode = true;
            }
            
            repeat (3)
            {
                var pickup = instance_place(x, y, o41__Pickup);
                
                with (pickup)
                    instance_destroy();
            }
            
            repeat (3)
            {
                var block = instance_place(x, y, o41__WallBreakable);
                
                with (block)
                    instance_destroy();
            }
        }
        
        if (global.mmObjUnder.on)
        {
            var newObj = instance_create(o41_Mini.x + global.mmObjUnder.xPos, o41_Mini.y + global.mmObjUnder.yPos, global.mmObjUnder.type);
            scr41_ObjectCopy(global.mmObjUnder, newObj);
            newObj.faceDirection = global.mmObjUnder.faceDirection;
            scrJPlat_ObjectExitWall(newObj, 1);
            scr41_ObjectClear(global.mmObjUnder);
        }
        
        diedAtomX = -1;
        diedAtomY = -1;
        diedSmallX = -1;
        diedSmallY = -1;
        scr41_ObjectReconcile();
        scr41_ReconcileEvents();
    }
    
    if (global.mmLevel == LEVEL_SMALL && global.mmPrevLevel == LEVEL_MICRO && microAdvanceDirection == 0)
    {
        scrTransition(TRANS_GROW_OUT_TYPE, TRANS_GROW_OUT_LENGTH, 0, -50, true);
        
        if (microInterior)
        {
            smallX = microDoorSmallX;
            smallY = microDoorSmallY;
        }
        
        microInterior = false;
        microDoorX = 0;
        microDoorY = 0;
        
        with (o41_Mini)
        {
            aX = other.smallX;
            aY = other.smallY;
            x = aX;
            y = aY;
            var creature = instance_place(x, y, o41__PickupCreature);
            
            if (verify(creature))
            {
                if (!creature.isBoss)
                {
                    creature.hp = 0;
                    creature.willExplode = true;
                    
                    with (o41_Mini)
                        hurtTimer = 64;
                }
            }
            
            repeat (3)
            {
                block = collision_rectangle(x - 7, bbox_top, x + 7, bbox_bottom, o41__Pickup, 0, 1);
                
                with (block)
                    instance_destroy();
            }
            
            var block = instance_place(x, y, o41__WallBreakable);
            
            with (block)
                instance_destroy();
            
            block = instance_place(x, y - 32, o41__WallBreakable);
            
            with (block)
                instance_destroy();
        }
        
        if (global.mmObjUnder.on && global.mmObjUnder.type != o41_GearFaceBoss)
        {
            if (global.mmObjUnder.category != CAT_NPC)
            {
                with (global.mmObjUnder.type)
                {
                    if (seed == global.mmObjUnder.seed)
                        instance_destroy();
                }
                
                if (global.mmObjUnder.type != o41_Max)
                {
                    var newObj = instance_create(o41_Mini.x + global.mmObjUnder.xPos, o41_Mini.y + global.mmObjUnder.yPos, global.mmObjUnder.type);
                    scr41_ObjectCopy(global.mmObjUnder, newObj);
                    newObj.faceDirection = global.mmObjUnder.faceDirection;
                    scrJPlat_ObjectExitWall(newObj, 1);
                }
            }
            
            scr41_ObjectClear(global.mmObjUnder);
        }
        
        scr41_ObjectReconcile();
        scr41_ReconcileEvents();
        
        with (o41_Mini)
        {
            var wallInWay;
            
            if (global.mmObj.on)
                wallInWay = collision_rectangle(bbox_left, bbox_top - global.mmObj.carryHeight, bbox_right, bbox_bottom, oJPlat___Wall, 0, 1);
            else
                wallInWay = collision_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, oJPlat___Wall, 0, 1);
            
            if (verify(wallInWay))
            {
                with (o41_Game)
                    tBgmStart = -1;
                
                inCrouch = true;
                scr41_Freeze();
                disableMovement = true;
                ignoreWalls = true;
                gravityOn = false;
            }
        }
        
        scrSaveGame(0);
    }
    
    if (global.mmLevel == LEVEL_SMALL && global.mmPrevLevel == LEVEL_MICRO && microAdvanceDirection != 0)
    {
        with (o41_Mini)
        {
            aX = other.smallX;
            aY = other.smallY;
            x = aX;
            y = aY;
            disableMovement = true;
            var creature = instance_place(x, y, o41__PickupCreature);
            
            with (creature)
                instance_destroy();
            
            repeat (3)
            {
                block = collision_rectangle(x - 7, bbox_top, x + 7, bbox_bottom, o41__Pickup, 0, 1);
                
                with (block)
                    instance_destroy();
            }
            
            var block = instance_place(x, y, o41__WallBreakable);
            
            with (block)
                instance_destroy();
        }
        
        if (global.mmObjUnder.on)
        {
            if (global.mmObjUnder.category != CAT_NPC)
            {
                with (global.mmObjUnder.type)
                {
                    if (seed == global.mmObjUnder.seed)
                        instance_destroy();
                }
                
                if (global.mmObjUnder.type != o41_Max)
                {
                    var newObj = instance_create(o41_Mini.x + global.mmObjUnder.xPos, o41_Mini.y + global.mmObjUnder.yPos, global.mmObjUnder.type);
                    scr41_ObjectCopy(global.mmObjUnder, newObj);
                    newObj.faceDirection = global.mmObjUnder.faceDirection;
                    scrJPlat_ObjectExitWall(newObj, 1);
                }
            }
            
            scr41_ObjectClear(global.mmObjUnder);
        }
        
        scr41_ObjectReconcile();
        scr41_ReconcileEvents();
        
        with (o41_Mini)
        {
            aX += (16 * other.microAdvanceDirection);
            x = aX;
            ignoreWalls = true;
            gravityOn = false;
            
            if (collision_point(x - 2, bboxBottom() + 1, oJPlat____Floor, 0, 1) && collision_point(x + 2, bboxBottom() + 1, oJPlat____Floor, 0, 1) && !collision_rectangle(x - 8, y - 3, x + 7, y + 12, oJPlat___Wall, false, 0))
            {
                instance_deactivate_object(o41__PickupCreature);
                instance_deactivate_object(o41__Item);
                other.futureState = other.STATE_SHRINK;
            }
            else if (collision_rectangle(x - 8, y - 3, x + 7, y + 12, oJPlat___Wall, false, 0))
            {
                muteBGM();
                other.tBgmStart = other.tBgmStartDefault;
                aX -= (16 * other.microAdvanceDirection);
                x = aX;
                other.microAdvanceDirection = 0;
                other.futureState = other.STATE_PLAY;
                other.microInterior = false;
                
                with (o41_Mini)
                {
                    disableMovement = false;
                    ignoreWalls = false;
                    gravityOn = true;
                }
            }
            else
            {
                muteBGM();
                other.tBgmStart = other.tBgmStartDefault;
                other.microAdvanceDirection = 0;
                other.futureState = other.STATE_PLAY;
                other.microInterior = false;
                
                with (o41_Mini)
                {
                    disableMovement = false;
                    ignoreWalls = false;
                    gravityOn = true;
                }
            }
        }
    }
    
    if (global.mmPrevLevel == LEVEL_SMALL && global.mmLevel == LEVEL_REGULAR)
    {
        scrTransition(TRANS_GROW_OUT_TYPE, TRANS_GROW_OUT_LENGTH, 0, -50, true);
        
        if (!COMPLEX_TIME)
            scr41_AdvanceClock(60);
        
        scrSaveGame(0);
        global.mmHPgain = global.mmHPmax - global.mmHP;
        global.mmHPtimer = 32;
        
        if (!other.interior)
        {
            o41_Mini.aX = (atomX * ATOM_DIM) + CHAMBER_LEFT + (ATOM_DIM / 2);
            o41_Mini.aY = (atomY * ATOM_DIM) + CHAMBER_TOP + (ATOM_DIM / 2) + 4;
            o41_Mini.x = o41_Mini.aX;
            o41_Mini.y = o41_Mini.aY;
        }
        else
        {
            o41_Mini.aX = (intAtomX * ATOM_DIM) + CHAMBER_LEFT + (ATOM_DIM / 2);
            o41_Mini.aY = (intAtomY * ATOM_DIM) + CHAMBER_TOP + (ATOM_DIM / 2) + 4;
            o41_Mini.x = o41_Mini.aX;
            o41_Mini.y = o41_Mini.aY;
        }
        
        scr41_ObjectReconcile();
        scr41_ReconcileEvents();
    }
    
    if (global.mmPrevLevel == LEVEL_REGULAR && global.mmLevel == LEVEL_REGULAR)
    {
        scrTransition(TRANS_DOOR_OUT_TYPE, TRANS_DOOR_OUT_LENGTH, 0, -50, true);
        scr41_ObjectReconcile();
        scr41_ReconcileEvents();
    }
    
    if (global.mmLevel == LEVEL_SMALL && !interior && prevInterior)
    {
        scrTransition(TRANS_DOOR_OUT_TYPE, TRANS_DOOR_OUT_LENGTH, 0, -50, true);
        scr41_IntExitPosition(prevInterior);
        prevInterior = false;
        scr41_ObjectReconcile();
        scr41_ReconcileEvents();
    }
    
    if (global.mmLevel == LEVEL_SMALL && interior && prevRoom == rm41_Small)
    {
        scrTransition(TRANS_DOOR_OUT_TYPE, TRANS_DOOR_OUT_LENGTH, 0, -50, true);
        scr41_IntStartPosition(interior);
        scr41_ObjectReconcile();
        scr41_ReconcileEvents();
    }
    
    if (global.mmLevel == LEVEL_MICRO)
    {
        if (microAdvanceDirection == 0 && global.mmPrevLevel != LEVEL_MICRO)
            scrTransition(TRANS_SHRINK_OUT_TYPE, TRANS_SHRINK_OUT_LENGTH, 0, -50, true);
        else if (global.mmPrevLevel != LEVEL_MICRO)
            scrTransition(TRANS_TRAVERSE_OUT_TYPE, TRANS_TRAVERSE_OUT_LENGTH, 0, -50, true);
        else
            scrTransition(TRANS_DOOR_OUT_TYPE, TRANS_DOOR_OUT_LENGTH, 0, -50, true);
        
        with (microLevel)
            instance_destroy();
        
        microLevel = instance_create(x, y, o41_StructLevel);
        microAdvanceDirection = 0;
        scr41_ObjectReconcile();
        scr41_ReconcileEvents();
    }
}

if (room == maxRoom && global.mmObj.type != o41_Max && global.mmStoreObj[0].type != o41_Max && global.mmStoreObj[1].type != o41_Max && !instance_exists(o41_Max) && (!eventTracker[EVENT_FIGHT_GEARFACE] || eventTracker[EVENT_DOOR_OPENED]))
{
    var maxObj = instance_create(maxX, maxY, o41_Max);
    maxObj.faceDirection = maxDir;
}

if (justStarted)
    justStarted = false;

if (justDied)
    justDied = false;

maxChatActive = true;
kingChatActive = true;
instance_create(o41_Mini.x, o41_Mini.y, o41_Camera);
set_view(o41_Camera.x - 192, o41_Camera.y - 108);
__view_set(e__VW.HBorder, 0, 180);
__view_set(e__VW.VBorder, 0, 96);
__view_set(e__VW.Object, 0, o41_Camera);

enum e__VW
{
    XView,
    YView,
    WView,
    HView,
    Angle,
    HBorder,
    VBorder,
    HSpeed,
    VSpeed,
    Object,
    Visible,
    XPort,
    YPort,
    WPort,
    HPort,
    Camera,
    SurfaceID
}
