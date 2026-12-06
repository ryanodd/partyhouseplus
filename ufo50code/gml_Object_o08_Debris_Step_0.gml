z -= zsp;

if (!iTrig)
{
    if (z <= 16)
    {
        image_index--;
        iTrig = true;
    }
}

scr08_perspective();

if (z <= -32)
    instance_destroy();
