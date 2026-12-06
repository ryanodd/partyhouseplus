function scrDrawTextCentered(arg0, arg1, arg2, arg3, arg4)
{
    var strLen = string_length(arg0) * arg3;
    var n = arg4 - strLen;
    n = ceil(n / 2);
    draw_set_halign(fa_left);
    draw_text(arg1 + n, arg2, arg0);
}
