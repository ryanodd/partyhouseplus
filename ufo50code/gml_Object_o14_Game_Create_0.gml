scrInputClear();
scrInputClearBoth();
scrRandomize(0);
instance_create(-32, -32, o14_MeteorShadows);

for (var i = 0; i < 3; i++)
{
    pHead[i] = 0;
    pEyes[i] = 0;
    pMouth[i] = 0;
    pNose[i] = 0;
    pHair[i] = 0;
    pBody[i] = 0;
}

NUM_PORTRAIT_FEATURES = 8;
STATE_GAME_SETUP = 1;
STATE_ROUND_SETUP = 2;
STATE_TURN_SETUP = 3;
STATE_TURN_MAIN = 4;
STATE_TURN_LOAN_SHARK = 5;
STATE_TURN_THUG = 6;
STATE_TURN_INFO = 7;
STATE_TURN_SPONSOR = 8;
STATE_TURN_STABLE = 9;
STATE_TURN_AI = 10;
STATE_RACE_LOOK_AT_SCREEN = 11;
STATE_RACE_NEWS = 12;
STATE_RACE = 13;
STATE_RACE_RESULTS = 14;
STATE_GAME_END = 15;
STATE_GAME_RESULTS = 16;
NUM_PORTRAITS = 16;
NUM_FAKE_RACES = 20;
NUM_QUIBBLES = 12;
NUM_FAKE_GAMBLERS = 20;

for (var i = 0; i <= NUM_PORTRAITS; i++)
    ALIEN_NAMES[i] = scrStringExt("name_" + string(i + 1), 0, 5, 0);

MAX_BET = 100;
MAX_BET_INCREASE = 100;
START_CASH = 500;
CHERRY_GOAL = 10000;
NUM_ROUNDS[0] = 6;
NUM_ROUNDS[1] = 7;
NUM_ROUNDS[2] = 8;
NUM_ROUNDS[3] = 9;
NUM_ROUNDS[4] = 10;
NUM_ROUNDS[5] = 1;
NUM_ROUNDS[6] = 2;
NUM_ROUNDS[7] = 3;
NUM_ROUNDS[8] = 4;
NUM_ROUNDS[9] = 5;
DEFAULT_NUM_ROUNDS = 6;
THUG_NOTHING = 0;
THUG_ROIDS = 1;
THUG_LITTER = 2;
THUG_CRIPPLE = 3;
THUG_DRUGS = 4;
THUG_POISON = 5;
THUG_GUARD = 6;
THUG_PLAYER = 0;
THUG_ACTION = 1;
THUG_QUIBBLE = 2;
COST[THUG_NOTHING] = 0;
COST[THUG_ROIDS] = 50;
COST[THUG_LITTER] = 20;
COST[THUG_CRIPPLE] = 50;
COST[THUG_DRUGS] = 80;
COST[THUG_POISON] = 120;
COST[THUG_GUARD] = 50;
THUG_ROIDS_AMOUNT = 10;
THUG_CRIPPLE_AMOUNT = 15;
THUG_CRIPPLE_PERM_AMOUNT = 5;
NAME[THUG_NOTHING] = "";
NAME[THUG_ROIDS] = scrStringExt("steroids", 0, 10, 0);
NAME[THUG_LITTER] = scrStringExt("litter", 0, 10, 0);
NAME[THUG_CRIPPLE] = scrStringExt("cripple", 0, 10, 0);
NAME[THUG_DRUGS] = scrStringExt("drugs", 0, 10, 0);
NAME[THUG_POISON] = scrStringExt("poison", 0, 10, 0);
NAME[THUG_GUARD] = scrStringExt("guard", 0, 10, 0);
FINE[THUG_ROIDS] = COST[THUG_ROIDS];
FINE[THUG_LITTER] = COST[THUG_LITTER];
FINE[THUG_CRIPPLE] = COST[THUG_CRIPPLE];
FINE[THUG_DRUGS] = COST[THUG_DRUGS];
FINE[THUG_POISON] = COST[THUG_POISON] * 2;
INFO_COST = 40;
TRAIN_COST = 20;
TRAIN_AMOUNT = 5;
SPEED_UPPER = 65;
SPEED_LOWER = 35;
RANK_FASTEST = 0;
RANK_SECOND_FASTEST = 1;
RANK_SLOWEST = 2;
INTEREST_RATE = 15;
SPONSOR_BONUS = 400;
SPONSOR_BONUS_INCREASE = 100;
NUM_BODY_TYPES = 6;
BODY_NORMAL = 0;
BODY_NO_SPOTS = 1;
BODY_MORE_SPOTS = 2;
BODY_BLUE = 3;
BODY_YELLOW = 4;
BODY_FAT = 5;
BODY_WHITE = 6;
NUM_NOSE_TYPES = 5;
NOSE_NORMAL = 0;
NOSE_BIG = 1;
NOSE_SMALL = 2;
NOSE_YELLOW = 3;
NOSE_PURPLE = 4;
NUM_FACE_TYPES = 5;
FACE_NORMAL = 0;
FACE_HAPPY = 1;
FACE_MOUTH_OPEN = 2;
FACE_SCREAM = 3;
FACE_BLACK_EYE = 4;
FACE_CHEEKS = 5;
FACE_WHITE = 6;
NUM_BOP_TYPES = 4;
BOP_NORMAL = 0;
BOP_LONG = 1;
BOP_BIG = 2;
BOP_SHORT = 3;
BOP_YELLOW = 4;
EVENT_NONE = 0;
EVENT_METEOR = 1;
EVENT_GARBAGE = 2;
EVENT_POLLUTION = 3;
currQ[0] = 0;
currQ[1] = 0;
currQ[2] = 0;
odds[0] = 0;
odds[1] = 0;
odds[2] = 0;
winPercent[0] = 0;
winPercent[1] = 0;
winPercent[2] = 0;
numBets[0] = 0;
numBets[1] = 0;
numBets[2] = 0;
rank[0] = 0;
rank[1] = 1;
rank[2] = 2;
debugOn = false;
timer = 0;
state = STATE_GAME_SETUP;
futurestate = state;
substate = 0;
stateTimer = 0;
prevstate = STATE_GAME_SETUP;
currPlayer = -1;
sel = 0;
subsel = 0;
currRound = 0;
roundSetting = 0;
roundsToWin = NUM_ROUNDS[roundSetting];
maxBet = MAX_BET;
maxBetIncrease = MAX_BET_INCREASE;
sponsorBonus = SPONSOR_BONUS;
sponsorBonusIncrease = SPONSOR_BONUS_INCREASE;
gameWinner = -1;
holdCounter = 0;
holdThreshold = 16;
loanActionTaken = false;
infoActionTaken = false;
thugActionTaken = false;
sponsorActionTaken = false;
infoText = "";
infoTextShort = "";
infoQuibble = -1;
thugActionID = 0;
thugActionName = "";
thugActionCost = 0;
thugActions = false;
newsIndex = -1;
newsHeadline = "";
newsBody = "";
newsWidth = 0;
newsSprite = false;
newsImage = 0;
newsEventToReport = false;
winner = -1;
predictedWinner = -1;
trackType = 0;
eventType = 0;
readyTimer = 100;
sponsee[0] = -4;
sponsee[1] = -4;
sponsee[2] = -4;
sponseeCost[0] = 0;
sponseeCost[1] = 0;
sponseeCost[2] = 0;
numSponsees = 0;
stable[0] = -1;
stable[1] = -1;
trainDelta[0] = 0;
trainDelta[1] = 0;
trainDelta[2] = 0;
numPlayers = global.numPlayers;
numHumanPlayers = numPlayers;

if (numPlayers == 1)
{
    ai[0] = false;
    ai[1] = true;
    ai[2] = true;
}
else if (numPlayers == 2)
{
    ai[0] = false;
    ai[1] = false;
    ai[2] = true;
}
else if (numPlayers == 3)
{
    ai[0] = false;
    ai[1] = false;
    ai[2] = false;
    
    if (global.cheatID > 0)
    {
        ai[1] = true;
        ai[2] = true;
    }
}

aiTrain[0][0] = true;
aiTrain[0][1] = true;
aiTrain[1][0] = true;
aiTrain[1][1] = true;
aiTrain[2][0] = true;
aiTrain[2][1] = true;
cashGap[0] = 0;
cashGap[1] = 0;
cashGap[2] = 0;

for (var i = 0; i < 3; i++)
{
    cash[i] = START_CASH;
    cashDelta[i] = 0;
    bet[i] = 10;
    qBet[i] = 0;
    debt[i] = 0;
    result[i] = 0;
}

portraitList = ds_list_create();

for (var i = 0; i < NUM_PORTRAITS; i++)
    ds_list_add(portraitList, i);

scrShuffle(portraitList);

for (var i = 0; i < 3; i++)
{
    portrait[i] = ds_list_find_value(portraitList, i);
    name[i] = @@array_get@@(ALIEN_NAMES, ds_list_find_value(portraitList, i));
}

ds_list_destroy(portraitList);
portraitList = -1;
scrLoadGame();
scrMessageSet("");
instance_create(camera_get_view_x(view_get_camera(0)) + 80, camera_get_view_y(view_get_camera(0)) + 64, o14_Hand);
instance_create(-32, -32, o14_Hand2);
musicTrig = false;
soundNavi = sfx_navi05;
soundSelect = sfx_select05;
soundInactive = sfx_nope02;
