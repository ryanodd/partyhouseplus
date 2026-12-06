event_inherited();
scrJPlat_ObjectExitWall(id, true);

with (oJPlat_PatrollerNS)
{
    if (instance_place(x, y, other))
        scrJPlat_ObjectExitWall(id, true);
}

scr29_InitPhysics();
PLATFORM_GRACE_PIXELS = 2;
scrJPlat_SavePhysics(id, 0);
scr29_SwimInit();
image_index = image_number - 1;
image_speed = 0;
elevatorY = 0;
