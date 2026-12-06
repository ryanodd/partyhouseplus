event_inherited();

if (state > 0)
{
    var _new = instance_create(xstart, ystart, object_index);
    _new.active = false;
    instance_destroy();
}
