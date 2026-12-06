function scrRandomize(arg0)
{
    if (inRecordOrPlayback() && arg0 != 0)
    {
        rng_seed(arg0);
    }
    else
    {
        randomize();
        rng_seed(random(99999999));
    }
}
