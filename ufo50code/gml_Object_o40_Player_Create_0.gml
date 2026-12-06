scrInputClear();
state = 8;
pState = state;

if (x > (camera_get_view_x(view_get_camera(0)) + 192))
    face = -1;
else
    face = 1;

xx = x;
yy = y;
xMov = 0;
tMove = 0;
tAttack = 0;
tCrouch = 0;
tClimb = 0;
tEgg = 0;
jumpAtt = 0;
stepEgg = 0;
ySpeed = 0;
ySpeedMax = 3;
xTran = 0;
yTran = 0;
rTrans = 0;
stab = -4;
image_speed = 0;
depth = -10;
