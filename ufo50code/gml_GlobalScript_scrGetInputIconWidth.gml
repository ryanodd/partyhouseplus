function scrGetInputIconWidth(arg0, arg1)
{
    if (global.inputFocus == 1)
        return global.KEY_ICON_WIDTH[global.keyMap[arg0][arg1]];
    else
        return global.JOY_ICON_WIDTH[scrGetJoyIndex(global.joyMap[arg0][arg1])];
}
