function scrFX(arg0, arg1, arg2, arg3)
{
    var FXscr = instance_create_depth(arg2, arg3, 0, oFxDummy);
    FXscr.sprite_index = arg0;
    FXscr.image_speed = arg1;
    return FXscr;
}
