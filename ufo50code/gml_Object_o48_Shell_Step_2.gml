if (verify(o48_Spaceman))
{
    if (faceDirection == UP || faceDirection == DOWN)
    {
        if (o48_Spaceman.shrunk && abs(o48_Spaceman.x - x) <= 4 && !passThru)
        {
            passThru = true;
            
            with (wall1)
                instance_destroy();
            
            with (wall2)
                instance_destroy();
            
            with (wall3)
                instance_destroy();
            
            wall1 = instance_create(x - 16, y - 16, o48_VerticalWall);
            wall2 = instance_create(x + 8, y - 16, o48_VerticalWall);
            wall3 = -4;
            overlap = instance_create(x, y, o48_ShellOverlap);
            overlap.image_index = image_index;
            overlap.image_xscale = displayXScale;
            overlap.image_speed = 0;
        }
        else if ((!o48_Spaceman.shrunk || abs(o48_Spaceman.x - x) > 4) && passThru)
        {
            passThru = false;
            
            with (wall1)
                instance_destroy();
            
            with (wall2)
                instance_destroy();
            
            with (wall3)
                instance_destroy();
            
            wall1 = instance_create(x - 16, y - 16, o48_SquareWall);
            wall2 = -4;
            wall3 = -4;
            
            with (overlap)
                instance_destroy();
            
            overlap = -4;
        }
    }
    else if (faceDirection == LEFT || faceDirection == RIGHT)
    {
        if (o48_Spaceman.shrunk && abs(o48_Spaceman.y - (y + 8)) <= 4 && !passThru)
        {
            passThru = true;
            
            with (wall1)
                instance_destroy();
            
            with (wall2)
                instance_destroy();
            
            with (wall3)
                instance_destroy();
            
            wall1 = instance_create(x - 16, y - 16, o48_HorizontalWall);
            wall2 = instance_create(x - 16, y - 8, o48_HorizontalWall);
            wall3 = instance_create(x - 16, y + 16, o48_HorizontalWall);
            overlap = instance_create(x, y, o48_ShellOverlap);
            overlap.image_index = image_index;
            overlap.image_xscale = displayXScale;
            overlap.image_speed = 0;
        }
        else if ((!o48_Spaceman.shrunk || abs(o48_Spaceman.y - (y + 8)) > 4) && passThru)
        {
            passThru = false;
            
            with (wall1)
                instance_destroy();
            
            with (wall2)
                instance_destroy();
            
            with (wall3)
                instance_destroy();
            
            wall1 = instance_create(x - 16, y - 16, o48_SquareWall);
            wall2 = -4;
            wall3 = -4;
            
            with (overlap)
                instance_destroy();
            
            overlap = -4;
        }
    }
}
