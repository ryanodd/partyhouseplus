event_inherited();

while (collision_rectangle(bbox_left, bbox_top, bbox_right, bbox_top + 1, oJPlat___Wall, 0, 1))
    y++;

aY = y;
scrJPlat_ObjectExitWall(id, true);
scr29_InitPhysics();
PLATFORM_GRACE_PIXELS = 2;
scrJPlat_SavePhysics(id, 0);
scr29_SwimInit();
controller = 0;
scrInputClear();
plantDisease = false;
onFire = false;
depth = 200;
landTrig = false;
