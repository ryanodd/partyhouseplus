function scrSpriteColored(arg0, arg1, arg2, arg3, arg4, arg5, arg6)
{
    gpu_set_fog(true, arg6, 0, 0);
    draw_sprite_ext(arg0, arg1, arg2, arg3, arg4, arg5, 0, c_white, 1);
    gpu_set_fog(false, arg6, 0, 0);
}
