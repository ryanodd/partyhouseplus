if (room == rm03_UFO_w6)
    sprite_index = s03_eMaceCoreProto;

depth = 90;
xx = x + 16;
yy = y + 16;
wid = 48;
rot = 0;
rspeed = -2;
maceNum = 2;

for (i = 0; i < maceNum; i++)
    unit[i] = instance_create(xx + lengthdir_x(wid, i * 180), yy + lengthdir_y(wid, i * 180), o03_eMaceUnit);
