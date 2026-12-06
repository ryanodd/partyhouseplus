alarm[1] = 1;
alarm[0] = 5;

if (doSmoke && !place_meeting(x, y, obj_floor))
{
    with (o07__Game)
        scrSfx(soundWallClear, 70, false, false);
    
    instance_create(x + 8, y + 8, oFX_CloudPuff);
}

with (o07_SwitchWall)
{
    if (abs(x - other.x) <= 16 && abs(y - other.y) <= 16)
        active = false;
}

with (o07_ShootButton)
{
    if (abs(x - other.x) <= 16 && abs(y - other.y) <= 16)
        visible = false;
}

with (o07__Enemy)
{
    if (abs(x - (other.x + 8)) <= 16 && abs(y - (other.y + 8)) <= 16)
        instance_destroy();
}

if (o07__Game.currArea == 0)
    tile_layer_delete_at(100000, x + 8, y + 8);

with (o07__iClone)
{
    if (abs(x - other.x) <= 16 && abs(y - other.y) <= 16)
        visible = true;
}

doSmoke = true;
visible = false;
instance_deactivate_object(id);
