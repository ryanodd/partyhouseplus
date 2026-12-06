function bboxBottom()
{
    if (argument_count > 0)
        return argument[0].bbox_bottom - 1;
    else
        return bbox_bottom - 1;
}
