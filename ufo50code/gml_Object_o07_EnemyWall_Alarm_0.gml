active = true;

if (doSmoke && !place_meeting(x, y, obj_floor))
{
    if (scrOnScreenEx(32))
    {
        with (o07__Game)
            scrSfx(soundWallClear, 70, false, false);
        
        instance_create(x + 8, y + 8, oFX_CloudPuff);
    }
}

with (o07__Enemy)
{
    if (place_meeting(x - 2, y, other.id) || place_meeting(x + 2, y, other.id) || place_meeting(x, y - 2, other.id) || place_meeting(x, y + 2, other.id))
        instance_destroy();
}

with (o07__EnemyMoveable)
{
    if (place_meeting(x - 2, y, other.id) || place_meeting(x + 2, y, other.id) || place_meeting(x, y - 2, other.id) || place_meeting(x, y + 2, other.id))
        instance_destroy();
}

doSmoke = true;
visible = false;
instance_deactivate_object(id);
