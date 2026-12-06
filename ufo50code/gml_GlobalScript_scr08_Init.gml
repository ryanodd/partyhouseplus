function scr08_Init()
{
    global.gv08_intro = true;
    global.gv08_stage = 0;
    global.gv08_wave = 0;
    global.gv08_lives = 2;
    global.gv08_score = array_create(20, 0);
    global.gv08_stage_highest = 0;
    global.gv08_debugMax = false;
}
