depth = -400;
scrInputClear();
x = camera_get_view_x(view_get_camera(0));
y = camera_get_view_y(view_get_camera(0));
xc = x + 192;
phase = 0;
tDelay = 0;
ufoX = -100;
ufoY = -100;
ufoSIndex = 0;
ufoIIndex = 0;
col = 0;
wid = 0;
t = 0;
cdraw = 1;

if (room == rm03_UFO_w1)
    stageString = scrString("stageA");
else if (room == rm03_UFO_w2)
    stageString = scrString("stageB");
else if (room == rm03_UFO_w3)
    stageString = scrString("stageC");
else if (room == rm03_UFO_w4)
    stageString = scrString("stageD");
else if (room == rm03_UFO_w5)
    stageString = scrString("stageE");

timeString = "";
coffeeString = "";
scoreString = "";
coffeeNum = 0;
