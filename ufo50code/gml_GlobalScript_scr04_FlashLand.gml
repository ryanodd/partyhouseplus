function scr04_FlashLand(arg0, arg1, arg2)
{
    if (instance_position(arg0 + 8, arg1 + 8, o04_LandFlash))
        exit;
    
    var obj = instance_create(arg0, arg1, o04_LandFlash);
    obj.timer = arg2;
}
