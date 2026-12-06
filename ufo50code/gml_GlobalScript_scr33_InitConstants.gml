function scr33_InitConstants()
{
    MODE_WAR = 1;
    MODE_SKIRMISH = 2;
    META_STORY = 1;
    META_MATCH = 2;
    META_STREAK = 3;
    STATE_MODE_SELECT = 0;
    STATE_WAR_SETUP = 1;
    STATE_MAP_GEN = 2;
    STATE_MAP = 3;
    STATE_MAP_INTERACT = 4;
    STATE_LEVEL_GEN = 5;
    STATE_ARMY_SETUP = 6;
    STATE_PLAY = 7;
    STATE_MATCH_OVER = 8;
    STATE_WAR_OVER = 9;
    STATE_MESSAGE = 10;
    STATE_ENDING = 11;
    CHERRY_GOAL = 3;
    GARDEN_GOAL = 5;
    DIFF_CURRENT = 0;
    DIFF_EXTRA_EASY = 1;
    DIFF_EASY = 2;
    DIFF_MEDIUM = 3;
    DIFF_HARD = 4;
    DIFF_FLAWLESS = 5;
    NUM_LEVELS = 10;
    GC_CHARGE_TIME = 5;
    GC_MIN_SPEED = 0.25;
    GC_SPEED_PER_POW = 1.4;
    STUN_POW = 6;
    PREDICT_POW = 12;
    TURNS_UNTIL_STALEMATE = 12;
    UC_NUM_UNITS = 15;
    UC_NUM_ALL_UNITS = 16;
    UC_AVERAGE_COST = 4;
    UNIT_KNIGHT = UnknownEnum.Value_1;
    UNIT_ELF = UnknownEnum.Value_2;
    UNIT_OGRE = UnknownEnum.Value_3;
    UNIT_RAT = UnknownEnum.Value_4;
    UNIT_FISHMAN = UnknownEnum.Value_5;
    UNIT_SPIDER = UnknownEnum.Value_6;
    UNIT_CLERIC = UnknownEnum.Value_7;
    UNIT_BARD = UnknownEnum.Value_8;
    UNIT_VAMPIRE = UnknownEnum.Value_9;
    UNIT_GOLEM = UnknownEnum.Value_10;
    UNIT_MAGE = UnknownEnum.Value_11;
    UNIT_MINER = UnknownEnum.Value_12;
    UNIT_SLIME = UnknownEnum.Value_13;
    UNIT_DRAGON = UnknownEnum.Value_14;
    UNIT_CHAMPION = UnknownEnum.Value_15;
    UNIT_KING = UnknownEnum.Value_16;
    POOL_SIZE = 8;
    RESERVE_SIZE = 6;
    ATOM_WIDTH = 352;
    ATOM_HEIGHT = 288;
    ATOM_POOL_WIDTH = 3;
    ATOM_POOL_HEIGHT = 6;
    ATOM_POOL_SIZE = ATOM_POOL_WIDTH * ATOM_POOL_HEIGHT;
    LEVEL_WIDTH = 2;
    LEVEL_HEIGHT = 2;
    LEVEL_BORDER = 64;
    ROOM_WIDTH = (LEVEL_WIDTH * ATOM_WIDTH) + (2 * LEVEL_BORDER);
    ROOM_HEIGHT = (LEVEL_HEIGHT * ATOM_HEIGHT) + (2 * LEVEL_BORDER);
    NUM_TERRAIN = 4;
    TERRAIN_WALL = 3;
    TERRAIN_WATER = 2;
    TERRAIN_SAND = 1;
    TERRAIN_OPEN = 0;
    MAP_TYPE = 1;
    MAP_X = 2;
    MAP_Y = 3;
    MAP_V1 = 6;
    MAP_V2 = 7;
    MAP_V3 = 8;
    MAP_V4 = 9;
    MAP_DESTROY = 4;
    MAP_PLAYER = 5;
    MO_GOLD = 1;
    MO_MINE = 2;
    MO_TAVERN = 3;
    MO_SCROLL = 4;
    UP_NAME = 0;
    UP_DESC = 1;
    UP_FULL_NAME = 2;
    NUM_UPGRADES = 8;
    UP_LEADERSHIP = 0;
    UP_BALLISTICS = 1;
    UP_LOGISTICS = 2;
    UP_BARGAINING = 3;
    UP_MINING = 4;
    UP_AIMING = 5;
    UP_SANDMOVE = 6;
    UP_MEDICINE = 7;
    
    for (var i = 0; i < NUM_UPGRADES; i++)
    {
        upgradeInfo[i][UP_NAME] = scrString("up_name_" + string(i));
        upgradeInfo[i][UP_FULL_NAME] = scrString("up_fullname_" + string(i));
        upgradeInfo[i][UP_DESC] = scrStringVal("up_desc_" + string(i), UC_AVERAGE_COST);
    }
    
    NODE_X_NUM = 9;
    NODE_Y_NUM = 6;
    NODE_LEFT_X = 8;
    NODE_TOP_Y = 8;
    NODE_X_SPACING = 32;
    NODE_Y_SPACING = 32;
    NODE_X_CENTER = 16;
    NODE_Y_CENTER = 16;
    TER_X_NUM = 18;
    TER_Y_NUM = 10;
    TER_LEFT_X = 8;
    TER_TOP_Y = 8;
    TER_X_SPACING = 16;
    TER_Y_SPACING = 16;
    MESSAGE_MAX = 36;
    CRYSTAL_COLLECT_TIME = 104;
    GOLD_COLLECT_TIME = 104;
    CRYSTAL_RISE_TIME = 64;
    GOLD_RISE_TIME = 64;
    END_SHOT_TIME = 0;
    END_TURN_TIME = 30;
    CANCEL_MESSAGE_TIME = 104;
    NO_CRYSTALS_MESSAGE_TIME = 104;
    CAM_SLOW_FOLLOW = 0;
    FOG_TURN_START = 16;
    FOG_MARGIN_START = 32;
    FOG_MARGIN_DELTA = 32;
    FOG_TURN_DELTA = 4;
    FOG_COLOR = 31;
    FOG_ALPHA[0] = 0;
    FOG_ALPHA[1] = 0.3;
    FOG_ALPHA[2] = 0.5;
    FOG_MESSAGE_TIME = 240;
    TIMEOUT_LENGTH = 360;
}

enum UnknownEnum
{
    Value_1 = 1,
    Value_2,
    Value_3,
    Value_4,
    Value_5,
    Value_6,
    Value_7,
    Value_8,
    Value_9,
    Value_10,
    Value_11,
    Value_12,
    Value_13,
    Value_14,
    Value_15,
    Value_16
}
