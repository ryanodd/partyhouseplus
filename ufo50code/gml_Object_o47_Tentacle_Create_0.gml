event_inherited();
depth = 1000;
invincible = true;
destroyOnScreenClear = false;
basicMovement = false;
time = x;
timediv = 30;
state2timerdefault = 90;
state2timer = state2timerdefault;
tentastretchdefault = 2;
tentastretch = tentastretchdefault;
xgoal = xstart;
y += 100;
yy = y;

for (var i = 0; i < 3; i++)
{
    partx[i] = x;
    party[i] = y + (28 * (i + 1));
    partystart[i] = party[i] - 100;
}

sprite_index = s47_TentaclePartDark;
image_index = 2;
image_speed = 0;
mask_index = s47_NoMask;
