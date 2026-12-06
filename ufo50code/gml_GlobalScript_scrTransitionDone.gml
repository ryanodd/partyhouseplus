function scrTransitionDone()
{
    if (instance_exists(oTransition))
    {
        if (oTransition.lastFrame)
            return true;
        else
            return false;
    }
    else
    {
        return true;
    }
}
