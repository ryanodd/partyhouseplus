function scrDrawJoyIcon(arg0, arg1, arg2, arg3)
{
    draw_sprite(global.JOY_TYPE_SPRITE[global.joyType[arg3]], scrGetJoyIndex(arg2), arg0, arg1);
}
