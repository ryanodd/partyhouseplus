if (disableMovement)
    exit;

dripTimer++;

if (dripTimer >= 144)
{
    dripTimer = 0;
    image_index = 0;
    scr41_FireProjectile(o41_AcidDrop, x, y + 16, 0, 0);
}
else if (dripTimer >= 120)
{
    image_index = 1;
}
else
{
    image_index = 0;
}

if (!collision_rectangle(bbox_left, bbox_top - 1, bbox_right, bbox_top, oJPlat____Floor, 0, 0))
    instance_destroy();
