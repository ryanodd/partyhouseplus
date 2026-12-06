function scrCutsceneAddSlide(arg0, arg1, arg2, arg3, arg4, arg5)
{
    var _cs = ds_map_create();
    ds_map_set(_cs, "slide_width", arg0);
    ds_map_set(_cs, "slide_height", arg1);
    ds_map_set(_cs, "slide_halign", arg2);
    ds_map_set(_cs, "slide_valign", arg3);
    ds_map_set(_cs, "slide_duration", arg4);
    ds_map_set(_cs, "slide_endaction", arg5);
    return _cs;
}
