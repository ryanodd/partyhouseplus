function rng_random_int(arg0, arg1)
{
    var _r = arg0 + floor((((arg1 - arg0) + 1) * rng_random()) / 4294967296);
    return _r;
}
