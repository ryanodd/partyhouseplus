function scrAngleDiff(arg0, arg1)
{
    if (abs(arg0 - arg1) > 180)
    {
        if (arg0 > arg1)
            angleDiff = -((360 - arg0) + arg1);
        else
            angleDiff = (360 - arg1) + arg0;
    }
    else
    {
        angleDiff = arg0 - arg1;
    }
    
    return angleDiff;
}
