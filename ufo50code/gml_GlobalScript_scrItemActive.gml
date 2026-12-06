function scrItemActive(arg0)
{
    with (oPet_Buddy)
    {
        if (instance_exists(item[arg0]) && item[arg0].active)
            return true;
        else
            return false;
    }
}
