function scrDeactivateRegion(arg0, arg1, arg2, arg3, arg4, arg5)
{
    var ret = instance_deactivate_region(arg0 + 1, arg1 + 1, arg2 - 1, arg3 - 1, arg4, arg5);
    scrActivateCoreObjects();
    return ret;
}
