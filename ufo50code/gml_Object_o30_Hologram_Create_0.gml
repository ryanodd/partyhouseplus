event_inherited();
TOP_BOUNDARY = 8;
BOTTOM_BOUNDARY = 168;
LEFT_BOUNDARY = 4;
RIGHT_BOUNDARY = 348;
MOVE_ACCELERATION = 0.6;
FRICTION = 0;
MOVE_DECELERATION = 0.6;
MOVE_MAX_SPEED = 1.2;
ALLOW_DIAGONALS = true;
faceDirection = DOWN;
CMD_LAG = 20;
PRESS_RIGHT = 0;
PRESS_UP = 1;
PRESS_LEFT = 2;
PRESS_DOWN = 3;
PRESS_FIRE = 4;
LAVA_HURT_FREQ = 10;
LAVA_DAMAGE = 10;
SHOT_MASK_LEFT = 7;
SHOT_MASK_TOP = 2;
SHOT_MASK_RIGHT = 23;
SHOT_MASK_BOT = 29;
cmdList = ds_list_create();

repeat (CMD_LAG)
{
    cmdItem = false;
    cmdItem[PRESS_RIGHT] = false;
    cmdItem[PRESS_UP] = false;
    cmdItem[PRESS_LEFT] = false;
    cmdItem[PRESS_DOWN] = false;
    cmdItem[PRESS_FIRE] = false;
    ds_list_add(cmdList, cmdItem);
}

fireX = 0;
fireY = 0;
dashTimer = 0;
dashDir = 0;
timer = 0;
controller = 0;
hurtTimer = 0;
hp = 100 * o30_Game.gear[o30_Game.CLONE];
hoverY = 0;
scrInputClear();
depth = 400;
