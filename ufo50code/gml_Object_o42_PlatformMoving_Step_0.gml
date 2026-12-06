if (disableAll)
    exit;

event_inherited();

if (touchRight)
    faceDirection = -1;

if (touchLeft)
    faceDirection = 1;

if (collision_rectangle(bbox_right, bbox_top, bbox_right + 1, bbox_bottom, o42_Platform, 0, 1))
    faceDirection = -1;

if (collision_rectangle(bbox_left - 1, bbox_top, bbox_left, bbox_bottom, o42_Platform, 0, 1))
    faceDirection = 1;

if (collision_rectangle(bbox_right, bbox_top, bbox_right + 1, bbox_bottom, o42_PlatformMoving, 0, 1))
    faceDirection = -1;

if (collision_rectangle(bbox_left - 1, bbox_top, bbox_left, bbox_bottom, o42_PlatformMoving, 0, 1))
    faceDirection = 1;

scrJPlat_Accelerate(id, 1, 0, faceDirection, false);
