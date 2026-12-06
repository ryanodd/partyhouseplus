event_inherited();
hpMax = 10;
hp = hpMax;
hprev = hp;
dir = 3;
direction = 270;
mode = 0;
state = 0;
pauseTime = 120;
moveCount = pauseTime;
spotTime = 20;
alarm[1] = spotTime;
image_speed = 0;
sleepCount = 0;
sleepCountMax = 120;
bulletSpeed = 4;
patrolLast = -4;
patrolLastFacing = dir;
patrolPath = path_add();
pursuePointCurr = 0;
pursuePointX = x;
pursuePointY = y;
is_wandering = true;
dead = false;
worth = 300;

with (o45__pTop)
{
    gui_dialog = 1;
    gui_intro = 0;
}
