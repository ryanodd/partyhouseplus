event_inherited();
scr35_EnemyInit();
scr35_EnemyDetails("MIMIC", 10 + (o35_Game.currentFloor * 5), 24 + (o35_Game.currentFloor * 5));
depth = 10;
ySpeed = 0;
xSpeed = 0;
z = (camera_get_view_y(view_get_camera(0)) + 216) - 64 - (16 * !inForeground) - y;
spitLast = false;
spitCount = 0;
