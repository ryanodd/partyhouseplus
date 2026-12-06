if (state == WAITING)
    sprite_index = s21_Puffin;

if (state == LEAVING)
{
    sprite_index = s21_PuffinFlying;
    image_speed = 0.2;
    x += (3 * faceDirection);
    
    if (x > (camera_get_view_x(view_get_camera(0)) + 420))
        instance_destroy();
    
    if (x < (camera_get_view_x(view_get_camera(0)) - 32))
        instance_destroy();
    
    if (!droppedShell)
    {
        with (o21_PuffinTarget)
        {
            if (abs(x - other.x) <= 3)
            {
                instance_create(other.x + scrIRandomRange(-8, 8), other.y + 32, o21_FallingShell);
                other.droppedShell = true;
            }
        }
    }
}

if (state == RESCUING && verify(targetPlat) && verify(walrus))
{
    sprite_index = s21_PuffinFlying;
    image_speed = 0.2;
    tX = targetPlat.x + round((bboxRight(targetPlat) - targetPlat.bbox_left) / 2);
    tY = targetPlat.y - 64;
    
    if (abs(tX - x) >= 3)
    {
        if (tX < x)
        {
            faceDirection = -1;
            x -= 3;
        }
        else
        {
            faceDirection = 1;
            x += 3;
        }
    }
    
    if (abs(tY - y) >= 4)
    {
        if (tY < y)
            y -= 4;
        else
            y += 4;
    }
    
    walrus.aX = x;
    walrus.aY = y + 31;
    depth = 90;
}
