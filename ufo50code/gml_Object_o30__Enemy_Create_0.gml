event_inherited();
IGNORE_WALLS = true;
TOP_BOUNDARY = 28;
BOTTOM_BOUNDARY = 181;
LEFT_BOUNDARY = 18;
RIGHT_BOUNDARY = 364;
EXPLODE_ON_DEATH = false;
IS_BOSS = false;
SHOT_MASK_LEFT = bbox_left - x;
SHOT_MASK_TOP = bbox_top - y;
SHOT_MASK_RIGHT = bboxRight() - x;
SHOT_MASK_BOT = bboxBottom() - y;
LURE_TIME_SETTING = 0;
hp = 5;
damage = 30;
hurtTimer = 0;
lured = false;
harmlessTimer = 40;
flashTimer = 0;
lavaProof = true;

with (o30_Landmine)
{
    if (MINE_LURE)
        other.lured = true;
}

scrFlickerInit(id);
scrRandomize(50);
