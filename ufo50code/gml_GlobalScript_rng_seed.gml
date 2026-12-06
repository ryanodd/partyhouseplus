function rng_seed()
{
    var mask = 1431655765;
    global.rng_state_1 = 1253089769 ^ (argument[0] & mask);
    global.rng_state_2 = 2342871706 ^ (argument[0] & ~mask);
    
    repeat (20)
        rng_random();
}
