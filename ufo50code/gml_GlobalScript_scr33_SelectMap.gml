function scr33_SelectMap(arg0)
{
    instance_deactivate_object(o33_Node);
    instance_deactivate_object(o33_Castle);
    instance_deactivate_object(o33_ThreatenPoint);
    instance_deactivate_object(o33__MapObject);
    set_view(384 * arg0, 0);
    scrActivateRegion(384 * arg0, 0, 383, room_height, true);
    return 384 * arg0;
}
