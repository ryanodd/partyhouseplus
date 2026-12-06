function bboxRight()
{
    if (argument_count > 0)
        return argument[0].bbox_right - 1;
    else
        return bbox_right - 1;
}
