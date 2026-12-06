function scr46_Init()
{
    global.g46_score[0] = 0;
    global.g46_score[1] = 0;
    global.g46_scoretop[0] = 0;
    global.g46_scoretop[1] = 0;
    global.g46_continues = 0;
    global.g46_extscore = 0;
    global.g46_extchain = 0;
    global.g46_photochain = 0;
    global.g46_nohit = true;
    global.g46_letters[0] = false;
    global.g46_letters[1] = false;
    global.g46_letters[2] = false;
    global.g46_map = true;
    global.g46_practice = 0;
    global.g46_secretPhotos = 0;
    global.g46_justLaunched = true;
    
    for (var i = 0; i <= 42; i++)
    {
        global.g46_photoSprite[i] = -1;
        global.g46_photoImage[i] = -1;
    }
    
    if (global.cheatID == 1)
        global.g46_practice = 1;
}
