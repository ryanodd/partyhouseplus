function scrDrawVarBar(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8)
{
    if (arg8 != -1)
    {
        draw_set_color(arg8);
        draw_rectangle(arg0, arg1, arg2, arg3, false);
    }
    
    if (arg7 != -1 && arg5 > 0)
    {
        draw_set_color(arg7);
        
        if (arg4 == 0)
        {
            var barPos = (((arg2 - arg0) * arg5) / arg6) + arg0;
            draw_rectangle(arg0, arg1, barPos, arg3, false);
        }
        else if (arg4 == 3)
        {
            var barPos = arg2 - (((arg2 - arg0) * arg5) / arg6);
            draw_rectangle(barPos, arg1, arg2, arg3, false);
        }
        else if (arg4 == 1)
        {
            var barPos = arg3 - (((arg3 - arg1) * arg5) / arg6);
            draw_rectangle(arg0, barPos, arg2, arg3, false);
        }
        else if (arg4 == 2)
        {
            var barPos = arg1 + (((arg3 - arg1) * arg5) / arg6);
            draw_rectangle(arg0, arg1, arg2, barPos, false);
        }
    }
}
