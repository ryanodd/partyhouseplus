function scr43_HandsFull(arg0)
{
    with (arg0)
    {
        if (SPECIAL_TRAIT == TRAIT_NEVER_DROP || SPECIAL_TRAIT == TRAIT_MONKEY)
        {
            if (hasBeanbag >= 2)
                return true;
            else
                return false;
        }
        else if (hasBeanbag >= 1)
        {
            return true;
        }
        else
        {
            return false;
        }
    }
}
