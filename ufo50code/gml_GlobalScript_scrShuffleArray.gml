function scrShuffleArray(arg0)
{
    var i = array_length(arg0);
    
    while (i > 1)
    {
        i = i - 1;
        var j = rng_random_int(0, i);
        var f = arg0[j];
        arg0[j] = arg0[i];
        arg0[i] = f;
    }
    
    return arg0;
}
