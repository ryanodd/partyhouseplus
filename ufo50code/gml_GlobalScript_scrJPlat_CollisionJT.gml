function scrJPlat_CollisionJT(arg0)
{
    return collision_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom + ADDITIONAL_HEIGHT, arg0, false, true);
}
