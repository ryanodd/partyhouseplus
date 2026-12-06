if (disableMovement)
    exit;

event_inherited();

if (collision_rectangle(bbox_right, bbox_top, bbox_right + 12, bbox_bottom + ADDITIONAL_HEIGHT, o41_MoldWeedTree, 0, 1))
    faceDirection = LEFT;
else if (collision_rectangle(bbox_left - 12, bbox_top, bbox_left, bbox_bottom + ADDITIONAL_HEIGHT, o41_MoldWeedTree, 0, 1))
    faceDirection = RIGHT;
