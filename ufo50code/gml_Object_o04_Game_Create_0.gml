scrRandomize(3939);
scrSetFont(global.fontDefault);
STATE_MAP_SCREEN = 1;
STATE_LEVEL_GEN = 2;
STATE_PLAY = 3;
STATE_MATCH_OVER = 4;
STATE_INTRO = 5;
STATE_ENDING = 6;
STATE_CREDITS = 7;
DIED = 1;
HOME = 2;
TYPE = 1;
LOOK_DIRECTION = 2;
UNDER_TILE = 3;
TURN_AMOUNT = 4;
UP = 0;
DOWN = 180;
LEFT = 90;
RIGHT = 270;
BIRD_ARRIVE_TIME = 180;
FRUIT_PERCENT = 20;
BABY_PERCENT = 30;
ESCAPE_PERCENT = 30;
NUM_LEVELS = 15;
GARDEN_GOAL = 30;
state = STATE_INTRO;
prevState = state;
futureState = state;
stateTimer = 0;
substate = 0;
tBlackScreen = 0;
unlockSound = false;
points = 0;
mapX = 36;
mapY = 148;
mapDirection = 0;
timer = 0;
cursorX = 0;
metaTrigger = false;
undoList = ds_stack_create();
var nodeID = 0;

for (var i = 0; i < 384; i += 8)
{
    for (var j = 216; j > 0; j -= 8)
    {
        var nodeHere = collision_rectangle(i, j, i + 7, j + 7, o04_Node, 0, 1);
        
        if (verify(nodeHere))
        {
            nodeHere.nodeID = nodeID;
            nodeID++;
        }
    }
}

nodeLevel[0] = 1;
nodeLevel[1] = 2;
nodeLevel[2] = 3;
nodeLevel[3] = 5;
nodeLevel[4] = 4;
nodeLevel[5] = 6;
nodeLevel[6] = 7;
nodeLevel[7] = 10;
nodeLevel[8] = 9;
nodeLevel[9] = 8;
nodeLevel[10] = 12;
nodeLevel[11] = 11;
nodeLevel[12] = 15;
nodeLevel[13] = 14;
nodeLevel[14] = 13;

for (var i = 1; i <= 15; i++)
    levelName[i] = scrStringExt("level_" + string(i), 0, 16, 3);

scrLoadGame();

if (saveStatus)
{
    state = STATE_MAP_SCREEN;
    prevState = state;
    futureState = state;
}

if (global.cheatID == 1)
{
    state = STATE_MAP_SCREEN;
    prevState = state;
    futureState = state;
    
    for (var i = 1; i <= NUM_LEVELS; i++)
        levelPercent[i] = ESCAPE_PERCENT;
}

for (var i = 0; i < instance_number(o04_Node); i++)
{
    var getNode = instance_find(o04_Node, i);
    
    if (verify(getNode))
    {
        if (levelPercent[nodeLevel[getNode.nodeID]] > 0)
            scr04_UnlockNode(getNode, false);
        
        if (nodeLevel[getNode.nodeID] == 15)
            getNode.sprite_index = s04_FinalNode;
    }
}

scr04_AttractMode();
soundCutsText = sfx_text01;
soundCutsTransform = sfx_polyTransform;
soundNavi = sfx_navi01;
soundSelect = sfx_select01;
soundMapMove = sfx_walk00;
soundMapEnter = sfx_select02;
soundMapUnlock = sfx_unlock00;
soundSense = sfx_special00;
soundColorChange = sfx_transform00;
soundFruitCollect = sfx_score01;
soundRescueBaby = sfx_collect01;
soundMadeItHome = sfx_dig00;
soundSpotted = sfx_polyAlert00;
soundFrogA = sfx_frog00a;
soundFrogB = sfx_frog00b;
soundCroc = sfx_step00;
soundBirdArrive = sfx_polyBird00;
soundEaten = sfx_munch00;
soundSun = sfx_sun00;
soundRain = sfx_rain00;
soundTriggerDud = sfx_penalty00;
soundLandChange = sfx_transform01;
soundEnding = sfx_polySelect00;
soundRainbowA = sfx_evolve_loop;
soundRainbowB = sfx_transform02;
tStinger = 0;
scrInputClear();
