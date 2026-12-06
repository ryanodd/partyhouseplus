EVENT_DEBUG = 0;
scrRandomize(3939);
state = 60;
t = 0;
scroll = false;
navi = 0;
p = array_create(2, -4);
tWater = 0;
sWater = 0;
iWater = 0;
instance_create(x, y, o34_Water);
tText = 0;
mText = 0;
set_xview(-384);

if (global.numPlayers == 1)
    multip = false;
else
    multip = true;

xcs = camera_get_view_x(view_get_camera(0)) + 64;
ycs = camera_get_view_y(view_get_camera(0)) + 144;
xIntro = 0;
yIntro = 0;
blinkIntro = 0;
depth = 150;
xEnd = 192;
imgEnd = 0;

if (global.g34_loop == 1)
{
    depth = 0;
    state = 70;
}
else
{
    scrResetSpeedRun();
}

scrLoadGame();
scr34_AttractMode();

if (global.cheatID == 1)
{
    state = 10;
    depth = 0;
}

scrInputClear();
