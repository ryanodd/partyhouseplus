depth = -99;
EVENT_DEBUG = 0;
GOLF_ROOM_UNDERGROUND = 0;
GOLF_ROOM_SURFACE = 1;
GOLF_ROOM_FINAL = 3;
tGameOver = 0;
startGame = true;
safeZone = true;
safeZoneCount = 0;
safeZoneCountMax = 20;
global.g06_game_state = UnknownEnum.Value_0;
area = UnknownEnum.Value_0;
currentZone = undefined;
zoneCount = 0;
zoneCountMax = 180;
golfX = 24;
golfY = 24;
golfZ = 0;
flagX = -1;
flagY = -1;
golfStrokesMax = 20;
golfStrokes = golfStrokesMax;
golfSandRoll = false;
golfWaterRoll = false;
golfBuster = false;
golfBrake = false;
tee1 = false;
tee2 = false;
tee3 = false;
tee4 = false;

for (var i = 0; i < 4; i++)
    teesFound[i] = 1;

totalStrokesUsed = 0;
clubStrokeValue = 3;
portraitFrame = -1;
clubs = array_create(20);
eagle = array_create(20);
birdie = array_create(20);
parbot = array_create(20);
npcRescue = array_create(20);
var _textboxWidth = (global.g06_tw / 8) - 4;

for (var i = 0; i < 20; i++)
{
    npcRescue[i] = "";
    
    switch (i)
    {
        case 0:
            var _str = scrStringSplit("parbot_log_1", _textboxWidth, 3);
            parBotData[i][0] = _str[0];
            parBotData[i][1] = _str[1];
            parBotData[i][2] = _str[2];
            break;
        
        case 1:
            var _str = scrStringSplit("parbot_log_2", _textboxWidth, 3);
            parBotData[i][0] = _str[0];
            parBotData[i][1] = _str[1];
            parBotData[i][2] = _str[2];
            break;
        
        case 2:
            var _str = scrStringSplit("parbot_log_3", _textboxWidth, 3);
            parBotData[i][0] = _str[0];
            parBotData[i][1] = _str[1];
            parBotData[i][2] = _str[2];
            break;
        
        case 3:
            var _str = scrStringSplit("parbot_log_4", _textboxWidth, 3);
            parBotData[i][0] = _str[0];
            parBotData[i][1] = _str[1];
            parBotData[i][2] = _str[2];
            break;
        
        case 4:
            var _str = scrStringSplit("parbot_log_5", _textboxWidth, 3);
            parBotData[i][0] = _str[0];
            parBotData[i][1] = _str[1];
            parBotData[i][2] = _str[2];
            break;
        
        case 5:
            var _str = scrStringSplit("parbot_log_6", _textboxWidth, 3);
            parBotData[i][0] = _str[0];
            parBotData[i][1] = _str[1];
            parBotData[i][2] = _str[2];
            break;
        
        case 6:
            var _str = scrStringSplit("parbot_log_7", _textboxWidth, 3);
            parBotData[i][0] = _str[0];
            parBotData[i][1] = _str[1];
            parBotData[i][2] = _str[2];
            break;
        
        case 7:
            var _str = scrStringSplit("parbot_log_8", _textboxWidth, 3);
            parBotData[i][0] = _str[0];
            parBotData[i][1] = _str[1];
            parBotData[i][2] = _str[2];
            break;
        
        case 8:
            var _str = scrStringSplit("parbot_log_9", _textboxWidth, 3);
            parBotData[i][0] = _str[0];
            parBotData[i][1] = _str[1];
            parBotData[i][2] = _str[2];
            break;
        
        case 9:
            var _str = scrStringSplit("parbot_log_10", _textboxWidth, 3);
            parBotData[i][0] = _str[0];
            parBotData[i][1] = _str[1];
            parBotData[i][2] = _str[2];
            break;
        
        default:
            var _str = scrString("parbot_log_all");
            parBotData[i][0] = "";
            parBotData[i][1] = _str;
            parBotData[i][2] = "";
            break;
    }
}

t_instance_control = 0;
str_ui_look = scrString("ui_look");
str_ui_safe = scrString("ui_safe");
str_ui_launch = scrString("ui_launch");
str_game_over = scrString("game_over");
str_current_zone = "";
doIntroCutscene = false;
startedNewGame = false;
saveFlag = -4;

if (!inRecordOrPlayback())
    scrLoadGame();

if (startedNewGame)
{
    scrResetSpeedRun();
    startedNewGame = false;
    doIntroCutscene = true;
}

savePosition = false;
scr06_AttractMode();
soundSpecialBuster[0] = sfx_grind01;
soundSpecialBuster[1] = sfx_grind02;
soundSpecialBuster[2] = sfx_grind03;
soundSpecialBuster[3] = sfx_grind04;
soundBonkWallHard[0] = sfx_bonk07a;
soundBonkWallHard[1] = sfx_bonk07b;
soundBonkWallHard[2] = sfx_bonk07c;
soundBreakGround[0] = sfx_step01a;
soundBreakGround[1] = sfx_step01b;
soundBreakGround[2] = sfx_step01c;
soundBreakGround[3] = sfx_step01d;
soundBounceSand[0] = sfx_bonk09a;
soundBounceSand[1] = sfx_bonk09b;
soundBounceSand[2] = sfx_bonk09c;

enum UnknownEnum
{
    Value_0
}
