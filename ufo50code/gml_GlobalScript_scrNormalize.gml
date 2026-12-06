function scrNormalize(arg0, arg1, arg2)
{
    var value = arg0;
    var low = arg1;
    var high = arg2;
    var range = arg2 - arg1;
    return (value - low) / range;
}
