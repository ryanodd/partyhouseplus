event_inherited();
state = 0;
image_speed = 0.2;
depth = 400;
zap[0] = instance_create(x - 32, y, o15__Zap);
zap[1] = instance_create(x - 16, y, o15__Zap);
zap[2] = instance_create(x + 16, y, o15__Zap);
zap[3] = instance_create(x + 32, y, o15__Zap);

for (i = 0; i < 4; i++)
    zap[i].owner = id;

offTimer = 0;
OFF_TIME = 24;
