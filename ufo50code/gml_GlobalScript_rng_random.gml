function rng_random()
{
    global.rng_state_1 = (65192 * (global.rng_state_1 & 65535)) + ((global.rng_state_1 & 4294901760) >> 16);
    global.rng_state_2 = (64473 * (global.rng_state_2 & 65535)) + ((global.rng_state_2 & 4294901760) >> 16);
    return (((global.rng_state_1 & 65535) << 16) + global.rng_state_2) & 4294967295;
}
