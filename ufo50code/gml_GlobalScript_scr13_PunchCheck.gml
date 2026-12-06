function scr13_PunchCheck(arg0)
{
    var obj;
    
    if (faceDirection == RIGHT)
    {
        if (!inCrouch)
        {
            if (!punchDown && !punchUp)
                obj = collision_rectangle(x, y - 16, x + 15, y - 9, arg0, 0, 1);
            else if (punchDown)
                obj = collision_point(x + 12, y, arg0, 0, 1);
            else if (punchUp)
                obj = collision_point(x + 12, bbox_top - 3, arg0, 0, 1);
        }
        else if (!punchDown && !punchUp)
        {
            obj = collision_rectangle(x, y, x + 15, y + 7, arg0, 0, 1);
        }
        else if (punchDown)
        {
            obj = collision_point(x + 12, bboxBottom() + 1, arg0, 0, 1);
        }
        else if (punchUp)
        {
            obj = collision_point(x + 12, bbox_top - 1, arg0, 0, 1);
        }
    }
    else if (!inCrouch)
    {
        if (!punchDown && !punchUp)
            obj = collision_rectangle(x - 16, y - 16, x, y - 9, arg0, 0, 1);
        else if (punchDown)
            obj = collision_point(x - 12, y, arg0, 0, 1);
        else if (punchUp)
            obj = collision_point(x - 12, bbox_top - 3, arg0, 0, 1);
    }
    else if (!punchDown && !punchUp)
    {
        obj = collision_rectangle(x - 16, y, x, y + 7, arg0, 0, 1);
    }
    else if (punchDown)
    {
        obj = collision_point(x - 12, bboxBottom() + 1, arg0, 0, 1);
    }
    else if (punchUp)
    {
        obj = collision_point(x - 12, bbox_top - 1, arg0, 0, 1);
    }
    
    return obj;
}
