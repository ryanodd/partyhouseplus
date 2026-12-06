function scr50_GetElevation(arg0, arg1)
{
    if (collision_rectangle(arg0, arg1, arg0 + 1, arg1 + 1, o50_ChasmPit, 0, 1) || collision_rectangle(arg0, arg1, arg0 + 1, arg1 + 1, o50_ChasmWall, 0, 1))
        return 0;
    else if (collision_rectangle(arg0, arg1, arg0 + 1, arg1 + 1, o50__SideHigh, 0, 1) || collision_rectangle(arg0, arg1, arg0 + 1, arg1 + 1, o50__ObstacleNoPlat, 0, 1))
        return 3;
    else if (collision_rectangle(arg0, arg1, arg0 + 1, arg1 + 1, o50__HighPlatWide, 0, 1))
        return 2;
    else if (!collision_rectangle(arg0, arg1, arg0 + 1, arg1 + 1, o50__MidPlatWide, 0, 1) && !collision_rectangle(arg0, arg1, arg0 + 1, arg1 + 1, o50__MidPlatNarrow, 0, 1) && !collision_rectangle(arg0, arg1, arg0 + 1, arg1 + 1, o50__SideMid, 0, 1) && !collision_rectangle(arg0, arg1, arg0 + 1, arg1 + 1, o50__SideShortHigh, 0, 1) && !collision_rectangle(arg0, arg1, arg0 + 1, arg1 + 1, o50__HighPlatWide, 0, 1))
        return 0;
    else
        return 1;
}
