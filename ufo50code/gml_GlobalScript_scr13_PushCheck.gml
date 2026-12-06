function scr13_PushCheck(arg0, arg1, arg2, arg3)
{
    if (arg2 == 1)
        return collision_rectangle(arg0 + bbox_right + 1, (arg1 + bbox_bottom) - 15, arg0 + bbox_right + 1 + 1, arg1 + bbox_bottom, arg3, 0, 1);
    else if (arg2 == -1)
        return collision_rectangle((arg0 + bbox_left) - 1 - 1, (arg1 + bbox_bottom) - 15, (arg0 + bbox_left) - 1, arg1 + bbox_bottom, arg3, 0, 1);
    else
        return -4;
}
