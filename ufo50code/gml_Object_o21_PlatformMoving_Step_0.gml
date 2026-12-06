var waldorf;

if (!verify(o21_Waldorf))
    exit;
else
    waldorf = o21_Waldorf.id;

if (waldorf.state == waldorf.LISTENING || waldorf.state == waldorf.READING || waldorf.state == waldorf.SHOPPING)
    exit;

event_inherited();

if (destroy)
{
    destroyTimer++;
    
    if (destroyTimer >= 96)
        instance_destroy();
    
    isFlickering = true;
}

if (x <= leftX)
    moveDirection = 1;

if (x >= rightX)
    moveDirection = -1;

if (!instance_place(x, y, o21_Waldorf))
{
    if (collision_rectangle(bbox_right, bbox_top, bbox_right + 1, bbox_bottom, oJPlat____Floor, false, true))
        moveDirection = -1;
    
    if (collision_rectangle(bbox_left - 1, bbox_top, bbox_left, bbox_bottom, oJPlat____Floor, false, true))
        moveDirection = 1;
}

if (!stopTimer)
{
    scrJPlat_Accelerate(id, spd, 0, moveDirection, false);
}
else
{
    deltaX = 0;
    stopTimer--;
}
