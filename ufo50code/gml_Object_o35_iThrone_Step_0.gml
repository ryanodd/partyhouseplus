if (sitPoints == 0)
{
    if (instance_exists(oTextBox))
    {
        if (visible)
            visible = false;
        else
            visible = true;
    }
    else
    {
        instance_destroy();
    }
}
