scrRandomize(0);
STATE_MATCH_PREP = -1;
STATE_CHAR_SELECT = 0;
STATE_PLAY_BALL = 1;
STATE_MATCH_INTRO = 50;
STATE_GAME_OVER = 100;
STATE_VICTORY = 1000;
STATE_OPTIONS = 3000;
STATE_MATCH_OVER = 4000;
scr22_DefineConstants();
INACTION_TIME = round(100 * global.g22_speedR);
GARDEN_GOAL = 3;
state = 0;
substate = 0;
miscCount = 0;
sel = 0;
matchTime = -1;
matchCount = 1;
winner = -1;
numPlayers = global.numPlayers;

for (var i = LT; i <= RT; i++)
{
    points[i] = 0;
    penalties[i] = 0;
    lastHitter[i] = -1;
    wins[i] = 0;
}

p1_sel = -1;
p2_sel = -1;
c1_sel = -1;
c2_sel = -1;
penaltyTimer = -1;
penaltySide = NONE;
stallTime = 0;
continued = false;
lastHitterOverall = -1;
lastSide = NONE;
lastScored = NONE;
onServe = true;
rallyHits = 0;
courtside = 0;
sideChanges = 0;
wallTimer = 0;
currArena = 0;
arena = ds_list_create();

for (var i = 0; i < 6; i++)
    ds_list_add(arena, i);

scrShuffle(arena);

for (var i = 0; i < 6; i++)
    charsDefeated[i] = false;

continuesUsed = 0;
pointsLost = 0;
endingMatch = false;
mashTimer = 0;
depth = -1;

if (numPlayers == 0)
    state = STATE_OPTIONS;
else
    state = STATE_CHAR_SELECT;

scrResetSpeedRun();

if (global.attractMode)
{
    with (o22_HandLeft)
        instance_destroy();
    
    p1_sel = rand(0, 5);
    
    do
        p2_sel = rand(0, 5);
    until (p1_sel != p2_sel);
    
    state = STATE_MATCH_PREP;
}

scrLoadGame();
scrInputClear();
winStinger[0] = bgm22_stingWin1;
winStinger[1] = bgm22_stingWin2;
winStinger[2] = bgm22_stingWin3;
winStinger[3] = bgm22_stingWin4;
winStinger[4] = bgm22_stingWin5;
winStinger[5] = bgm22_stingWin6;
