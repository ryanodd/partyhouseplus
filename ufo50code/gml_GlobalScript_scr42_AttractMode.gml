function scr42_AttractMode()
{
    futureState = STATE_LEVEL_GEN;
    char[0] = rand(0, 7);
    char[1] = rand(0, 7);
    char0 = char[0];
    char1 = char[1];
    alt[0] = rand(0, 1);
    alt[1] = !alt[0];
    mode = MODE_NORMAL;
    objective = OBJECTIVE_RING;
}
