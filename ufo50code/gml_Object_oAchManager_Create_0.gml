achQueue = ds_queue_create();

if (instance_number(oAchManager) > 1)
{
    instance_destroy();
    exit;
}

STATE_INACTIVE = 0;
STATE_APPEAR = 1;
scrInitStateMachine();
state = STATE_INACTIVE;
NOTIF_WIDTH = 256;
achCurr = -1;
xPos = 0;
depth = -11000;
