function scrDeactivateOutsideArea(arg0, arg1, arg2, arg3)
{
    scrDeactivateRegion(arg0, arg1, arg2, arg3, false, true);
    scrActivateRegion(arg0, arg1, arg2, arg3, true);
    instance_activate_object(obj_floor);
    instance_activate_object(oSaveIcon);
}
