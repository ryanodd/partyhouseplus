function scrDrawTextCenteredPoint(arg0, arg1, arg2, arg3)
{
    strLenTemp = string_length(arg0) * arg3;
    n = ceil(strLenTemp / 2);
    draw_set_halign(fa_left);
    draw_text(arg1 - n, arg2, arg0);
}
