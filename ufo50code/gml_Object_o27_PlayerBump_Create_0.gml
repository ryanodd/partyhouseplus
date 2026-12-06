depth = -300;
val = 0;
origY = y;
dir = o27_Player.dir;
walkAnimToggle = false;

if (dir == 0)
    vspeed = 1;
else if (dir == 1)
    vspeed = -1;
else if (dir == 2)
    hspeed = 1;
else if (dir == 3)
    hspeed = -1;

z = 1;
zVel = 3;
alarm[0] = 60;
