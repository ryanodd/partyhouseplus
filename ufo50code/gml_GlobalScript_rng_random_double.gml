function rng_random_double()
{
    return argument[0] + (((argument[1] - argument[0]) * rng_random()) / 4294967295);
}
