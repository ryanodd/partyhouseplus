function scr29_ElevatorAddAll(arg0)
{
    var thisElevator = arg0;
    
    with (oJPlat__ObjectNS)
    {
        if (onGround && !ignoreFloor && collision_rectangle(bbox_left, bbox_bottom - 2, bbox_right, bbox_bottom + 1, other, 0, 1))
            scr29_ElevatorAdd(id, thisElevator);
    }
    
    with (o29_PlayerDeadNoPlat)
    {
        if (collision_rectangle(bbox_left, bbox_bottom - 2, bbox_right, bbox_bottom + 1, other, 0, 1))
            scr29_ElevatorAdd(id, thisElevator);
    }
    
    with (oJPlat__Object)
    {
        if (collision_rectangle(bbox_left, bbox_bottom, bbox_right, bbox_bottom + 1, other, 0, 1))
        {
            if (scr29_ElevatorAdd(id, thisElevator))
                scr29_ElevatorAddAll(thisElevator);
        }
    }
    
    return true;
}
