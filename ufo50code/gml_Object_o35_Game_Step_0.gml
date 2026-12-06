if (instance_exists(oCutsceneControl))
    exit;

if (flashCount > 0)
{
    flashCount--;
    exit;
}

if (stageCount > 0)
{
    stageCount--;
    var _biome = currentEnviron;
    
    if (stageCount == 0)
        scrBGM(stageBGM[_biome]);
    
    exit;
}

if (moved && waitCount == 0 && (turnTickCount <= 0 || (turnTickCount % 10) == 0))
    turnTickCount = 11;

if (instance_exists(o35_iBoulderFall) || instance_exists(o35_iSlimeFall) || instance_exists(oTextBox))
{
    skipFrame = 2;
    exit;
}

if (gameState != UnknownEnum.Value_0 && moved)
{
    scr35_TurnTick();
    moved = false;
}

skipFrame = max(skipFrame - 1, 0);

if (skipFrame > 0)
    exit;

var _essenceShowChange = floor((essence - essenceShow) * 0.05);
_essenceShowChange = clamp(_essenceShowChange, 1, 10);
essenceShow = approach(essenceShow, essence, _essenceShowChange);

if (essenceShow < essence)
{
    if (!essenceSoundTrig)
    {
        scrSfx(soundEssenceFillLoop, 15, true);
        essenceSoundTrig = true;
    }
}
else if (essenceSoundTrig)
{
    mute(soundEssenceFillLoop);
    essenceSoundTrig = false;
}

if (descending > 0 && gameState != UnknownEnum.Value_m99)
{
    descending--;
    
    with (o35_Background)
        y -= (30 - (other.descending * 0.5));
    
    if (descending == 0)
    {
        if (hp > 0)
        {
            descending = -1;
            currentFloor++;
            global.deepestFloor = max(global.deepestFloor, currentFloor);
            event_user(10);
            scrSaveGame(0);
            
            with (o35_Background)
                y = room_height + 32;
            
            stageCount = stageCountMax;
        }
        else
        {
            descending = 0;
            scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "death_pitfall");
            gameState = UnknownEnum.Value_m99;
        }
    }
    
    exit;
}

if (isFlying > 0 && gameState != UnknownEnum.Value_1 && gameState != UnknownEnum.Value_6 && !instance_exists(o35__Enemy) && descending == 0)
{
    o35_Background.y = lerp(o35_Background.y, 4 + min(isFlying, 4) + lengthdir_x(2, current_time / 10), 0.1);
}
else if (gameState != UnknownEnum.Value_m99)
{
    o35_Background.y = approach(o35_Background.y, 0, 1);
    
    if (o35_Background.y != 0)
        exit;
}

o35_Background.x = approach(o35_Background.x, o35_Background.xstart, 3);

with (o35_WallL)
    x = round(o35_Background.x / 8) * 8;

with (o35_WallR)
    x = (room_width - 128) + (round(o35_Background.x / 8) * 8);

with (o35_WallFront)
    x = 64 + (round(o35_Background.x / 8) * 8);

with (o35_WallBack)
    x = 96 + (round(o35_Background.x / 8) * 8);

with (o35_Floor)
    x = round(o35_Background.x / 8) * 8;

if (descending == -1)
{
    if (o35_Background.y == 0)
    {
        descending = 0;
        var xx = pX - 1;
        
        while (xx <= (pX + 1))
        {
            var yy = pY - 1;
            
            while (yy <= (pY + 1))
            {
                memory[xx][yy] = 0;
                yy++;
            }
            
            xx++;
        }
    }
    else
    {
        exit;
    }
}

if (instance_exists(o35_Player) && gameState != UnknownEnum.Value_2 && gameState != UnknownEnum.Value_m1)
    exit;

switch (gameState)
{
    case UnknownEnum.Value_m99:
        if (instance_exists(o35_Player) || instance_exists(oTextBox))
            break;
        
        if (stateBGM < 9)
        {
            deathCount++;
            miscCount = 0;
            scrSaveGame(0);
            scrBGM(bgm35_stingLose, false);
            stateBGM = 9;
        }
        
        if (miscCount < 390)
            miscCount++;
        else
            scrExitToTitleScreen();
        
        break;
    
    case UnknownEnum.Value_m1:
        var _cont = true;
        pauseCount--;
        
        with (o35_eAbyssLord)
        {
            if (state > 0)
                scr35_RetIdle();
            
            x = lerp(xstart, 192, clamp(1 - (o35_Game.pauseCount / 60), 0, 1));
            y = lerp(ystart, 108, clamp(1 - (o35_Game.pauseCount / 60), 0, 1));
            
            if (x != 192 || y != 108)
                _cont = false;
        }
        
        if (_cont)
            gameState = UnknownEnum.Value_1;
        
        break;
    
    case UnknownEnum.Value_0:
        scr35_ModeExplore();
        break;
    
    case UnknownEnum.Value_1:
        break;
    
    case UnknownEnum.Value_10:
        scr35_ModeGemPuzzle();
        break;
    
    case UnknownEnum.Value_2:
        scrGetInput(0);
        scr35_ModeSpell();
        break;
    
    case UnknownEnum.Value_3:
        scr35_ModeInteract();
        break;
    
    case UnknownEnum.Value_4:
        scr35_ModeInventoryNav();
        break;
    
    case UnknownEnum.Value_5:
        scr35_ModeShopNav();
        break;
    
    case UnknownEnum.Value_6:
        scr35_ModeThroneSit();
        break;
    
    case UnknownEnum.Value_11:
        scr35_ModeWishNav();
        break;
    
    case UnknownEnum.Value_7:
        scr35_ModeInventoryConfirm();
        break;
    
    case UnknownEnum.Value_9:
        scr35_ModeMapView();
        break;
    
    case UnknownEnum.Value_8:
        if (!instance_exists(oTextBox))
        {
            gameState = UnknownEnum.Value_9;
            warptoX = pX;
            warptoY = pY;
        }
        
        break;
}

turnTickCount = max(turnTickCount - 1, -20);

if (scr35_GetWaitInput())
    exit;

pXprev = pX;
pYprev = pY;

enum UnknownEnum
{
    Value_m99 = -99,
    Value_m1 = -1,
    Value_0,
    Value_1,
    Value_2,
    Value_3,
    Value_4,
    Value_5,
    Value_6,
    Value_7,
    Value_8,
    Value_9,
    Value_10,
    Value_11
}
