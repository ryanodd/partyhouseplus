STATE_PLAY = 0;
SCREEN_WIDTH = 384;
SCREEN_HEIGHT = 224;
scr51_DefineAreas();
DIR_RIGHT = 0;
DIR_UP = 90;
DIR_LEFT = 180;
DIR_DOWN = 270;
PLAYER_MOVE_SPEED = 1;
SCROLL_X_THRESHOLD = 192;
SCROLL_Y_THRESHOLD = 92;
instance_create(0, 0, o51_Player);

if (global.cheatID == 1)
{
    pX = 944;
    pY = 3504;
    pDir = DIR_DOWN;
}
else if (global.cheatID == 2)
{
    pX = 1728;
    pY = 2816;
    pDir = DIR_DOWN;
}
else if (global.cheatID == 3)
{
    pX = 1712;
    pY = 2160;
    pDir = DIR_DOWN;
}
else if (global.cheatID == 4)
{
    pX = 3440;
    pY = 384;
    pDir = DIR_DOWN;
}
else if (global.cheatID == 5)
{
    pX = 256;
    pY = 3008;
    pDir = DIR_DOWN;
}
else
{
    pX = 944;
    pY = 3504;
    pDir = DIR_DOWN;
}

with (o51_Player)
{
    x = other.pX;
    y = other.pY;
    other.areaID = scr51_GetArea(x, y);
}

with (o51_DoorUnlocked)
{
    var _area = scr51_GetArea(x, y);
    
    if (_area == other.AREA_HALLWAY_1)
        lockID = 0;
    
    if (_area == other.AREA_MAIN_OFFICES)
        lockID = 1;
    
    if (_area == other.AREA_GAMES_ROOM)
        lockID = 2;
    
    if (_area == other.AREA_CLOSET)
        lockID = 3;
}

with (o51_DoorLocked)
{
    var _area = scr51_GetArea(x, y);
    
    if (_area == other.AREA_BASEMENT)
        lockID = 0;
    
    if (_area == other.AREA_VESTIBULE)
        lockID = 1;
    
    if (_area == other.AREA_MAIN_OFFICES)
        lockID = 2;
    
    if (_area == other.AREA_HALLWAY_1)
        lockID = 3;
}

with (o51_DoorLockedRight)
{
    var _area = scr51_GetArea(x, y);
    
    if (_area == other.AREA_BASEMENT)
        lockID = 0;
}

with (o51_ShowerDoorLeft)
{
    var _area = scr51_GetArea(x, y);
    
    if (_area == other.AREA_BATHROOM)
        lockID = 0;
}

with (o51_DoorUnlockedLeft)
{
    var _area = scr51_GetArea(x, y);
    
    if (_area == other.AREA_PARKING_GARAGE)
        lockID = 0;
}

for (var i = 0; i < 3; i++)
    inventoryBlink[i] = 0;

drugged = 0;
hideHUD = false;
depth = -100;
scrInitStateMachine();
scrInputClear();
scrLoadGame();
scr51_ReconcileThings();
scrRandomize(0);

if (areaID == AREA_BASEMENT)
{
    var _floodHeight = 0;
    
    with (o51_Toilet)
    {
        _floodHeight = min(saveState[0] - 1, 6);
        
        if (_floodHeight < 0)
            _floodHeight = 0;
    }
    
    pY -= (16 * _floodHeight);
    
    with (o51_Player)
        y = other.pY;
}

var _BLANK = -1;
elevatorTrig = false;
soundItemPickup = sfx_powerup05b;
soundOtherPickup = sfx_collect04;
soundPlaceItem = sfx_land02;
soundOpen = sfx_open00;
soundClose = sfx_land01a;
soundLocked = sfx_locked00;
soundUnlock = sfx_unlock04;
soundLXNoJuice = sfx_switch02;
soundLXOn = sfx_computer00;
soundLXPlay = sfx_computer03;
soundShowUp = sfx_special02;
soundDisappear = sfx_shatter00;
soundCatScare = sfx_thunder00b;
soundCatRunaway = sfx_speak00a;
soundBreakerSwitch = sfx_switch05;
soundPhone1 = sfx_speak03a;
soundPhone2 = sfx_speak03b;
soundElevatorCall = sfx_bell00;
soundElevatorOpen = sfx_elec00;
soundElevatorRun = sfx_engine_loop00;
soundTearDownCartoon = sfx_slash03;
soundKnock = sfx_tap00;
soundToiletFlush = sfx_explosion09;
soundHoarseVoice = sfx_die11l;
soundHelicopterFly = sfx_hover_loop00;
