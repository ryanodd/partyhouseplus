function scr06_MoveToHeightLevel(arg0)
{
    if (arg0 == 0)
    {
        if (variable_instance_exists(id, "heightLevel") && heightLevel == 1)
            highBounce = true;
        
        heightLevel = 0;
    }
    else
    {
        heightLevel = 1;
    }
}
