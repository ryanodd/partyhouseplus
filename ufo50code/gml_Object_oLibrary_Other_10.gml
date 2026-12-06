SUB_CRACK_INIT = 0;
SUB_CRACK_WAIT = 1;
SUB_CRACK_EXIT_ANIM = 2;
SUB_CRACK_EXIT_PLAIN = 3;

if (substate == SUB_CRACK_INIT)
{
    if (!audio_group_is_loaded(global.AUDIOGROUP_BGM[0]))
        exit;
    
    if (texturegroup_get_status("texturegroup00_shared") != 3)
        exit;
    
    if (texturegroup_get_status(global.TEXTUREGROUP[0]) != 3)
        exit;
    
    with (oAudioHandler)
        bgmCracktro = audio_play_sound(bgm00_cracktro, 100, true);
    
    CROSS_FADE = 2;
    ANIMATE_END = false;
    FRAMES_PER_IMG = 850;
    instance_create_depth(0, 0, 50, oCrackHelix);
    crackImg = 0;
    fadeState = 0;
    imgEnd = false;
    STYLE_HEADER = 0;
    STYLE_CREDIT_MAIN = 1;
    STYLE_CREDIT = 2;
    STYLE_MOSSMOUTH = 3;
    STYLE_DISCLAIMER = 4;
    cracktroLeftX = camera_get_view_x(view_get_camera(0)) + 216;
    cracktroRightX = (camera_get_view_x(view_get_camera(0)) + 384) - 40;
    cracktroTopY = camera_get_view_y(view_get_camera(0)) + 216;
    cracktroHeight = 0;
    scrCrackCredit(STYLE_HEADER, -1, 16, scrString("crack_credit_publisher"));
    scrCrackCredit(STYLE_MOSSMOUTH, -1, 80, "");
    scrCrackCredit(STYLE_HEADER, -1, 16, scrString("crack_credit_presenters"));
    scrCrackCredit(STYLE_CREDIT_MAIN, -1, 8, "UFO 50", "RECOVERY", "TEAM @");
    scrCrackCredit(STYLE_CREDIT_MAIN, 1, 8, "DEREK", "YU");
    scrCrackCredit(STYLE_CREDIT_MAIN, 0, 8, "JON", "PERRY");
    scrCrackCredit(STYLE_CREDIT_MAIN, 2, 8, "EIRIK", "SUHRKE");
    scrCrackCredit(STYLE_CREDIT_MAIN, 3, 8, "PAUL", "HUBANS");
    scrCrackCredit(STYLE_CREDIT_MAIN, 4, 8, "TYRIQ", "PLUMMER");
    scrCrackCredit(STYLE_CREDIT_MAIN, 5, 48, "OJIRO", "FUMOTO");
    scrCrackCredit(STYLE_HEADER, -1, 0, scrString("crack_credit_port1"));
    scrCrackCredit(STYLE_HEADER, -1, 16, scrString("crack_credit_port2"));
    scrCrackCredit(STYLE_CREDIT, -1, 8, "EMILIO MOLINA");
    scrCrackCredit(STYLE_CREDIT, -1, 32, "DANIEL SEGARRA");
    scrCrackCredit(STYLE_HEADER, -1, 0, scrString("crack_credit_loc1"));
    scrCrackCredit(STYLE_HEADER, -1, 16, scrString("crack_credit_loc2"));
    scrCrackCredit(STYLE_CREDIT, -1, 8, "CHRISTOPHE", "PALLARÈS", "(PROJECT", "MANAGEMENT)");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "ALEXIS BARROSO", "(FRENCH)");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "MEREDITH LACUVE", "(FRENCH)");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "ELINA MÂCON", "(FRENCH)");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "CLÉMENT MARTIN", "(FRENCH)");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "KILLIAN NARI", "(FRENCH)");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "CARLO DE RENSIS", "(ITALIAN)");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "CRISTIANO CALIENDO", "(ITALIAN)");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "STEFANO ROSSITTO", "(ITALIAN)");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "HANS PIEPER", "(GERMAN)");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "IRENE IGUALADA", "(ES SPANISH)");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "IZIA G. LOMBARDERO", "(ES SPANISH)");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "TAMARA MORALES", "(ES SPANISH)");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "ANA ÁVALOS REYES", "(ES SPANISH)");
    scrCrackCredit(STYLE_CREDIT, -1, 32, "RÔMULO WEHLING", "(BR PORTUGUESE)");
    scrCrackCredit(STYLE_HEADER, -1, 0, scrString("crack_credit_jp1"));
    scrCrackCredit(STYLE_HEADER, -1, 0, scrString("crack_credit_jp2"));
    scrCrackCredit(STYLE_HEADER, -1, 16, scrString("crack_credit_jp3"));
    scrCrackCredit(STYLE_CREDIT, -1, 8, "GRAEME HOWARD", "(LOCALIZATION", "PRODUCER)");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "KEIKO FUKUICHI", "(TRANSLATOR)");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "RYOICHI HASEGAWA", "(TRANSLATOR)");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "RYU ITO", "(TRANSLATOR)");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "HIROYUKI", "MATSUSHITA", "(TRANSLATOR)");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "MASANOBU SUTO", "(TRANSLATOR)");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "TOMOKO TAKAHASHI", "(TRANSLATOR)");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "HIROKO MINAMOTO", "(LOCALIZATION", "SUPPORT)");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "SAMI RAGONE", "(LOCALIZATION", "SUPPORT)");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "JOHN RICCIARDI", "(LOCALIZATION", "SUPPORT)");
    scrCrackCredit(STYLE_CREDIT, -1, 32, "JP WENTZ", "(LOCALIZATION", "SUPPORT)");
    scrCrackCredit(STYLE_HEADER, -1, 16, scrString("crack_credit_testers"));
    scrCrackCredit(STYLE_CREDIT, -1, 8, "MIKE BECKERT");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "GABE CUZILLO");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "ANDREW FEDERSPIEL");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "DAN FESSLER");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "JAMES FIRNHABER");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "BENNETT FODDY");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "MONTANA GRABOYES");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "HELM");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "KRISTOFFER", "JETMUNDSEN");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "TYLER KILGORE");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "CHRISTIAN KUDAHL");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "SVEN 'PTOING'", "RUTHNER");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "JIM STORMDANCER");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "JUSTIN VICKERS");
    scrCrackCredit(STYLE_CREDIT, -1, 32, "CAROLINE YU");
    scrCrackCredit(STYLE_HEADER, -1, 0, scrString("crack_credit_qa1"));
    scrCrackCredit(STYLE_HEADER, -1, 16, scrString("crack_credit_qa2"));
    scrCrackCredit(STYLE_CREDIT, -1, 8, "IVÁN DE ROSA", "GUILLÉN", "(QA MANAGER)");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "ESTHER", "FERNÁNDEZ PALOU", "(QA TESTER)");
    scrCrackCredit(STYLE_CREDIT, -1, 32, "DANIEL GARÍN BOIRA", "(QA TESTER)");
    scrCrackCredit(STYLE_HEADER, -1, 16, scrString("crack_credit_thanks"));
    scrCrackCredit(STYLE_CREDIT, -1, 8, "BURST ERROR");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "DAY OF THE DEVS");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "FANGAMER");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "FRANCES FONTANILLA");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "GAMEMAKER");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "GLOVETHEGLOVE");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "ANDY HULL");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "AUDREY KORNS");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "MARTIN KVALE");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "SHAUN LEE");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "JEFF LINDSAY");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "MUSHBUH");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "LISE NILSEN");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "CATHERINE PERRY");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "PIXEL THE CAT");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "CARTER RANDOLPH");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "CARLOS REIAKVAM");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "TINUS SUHRKE");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "JOONAS TURNER");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "CHRIS YAMAOKA");
    scrCrackCredit(STYLE_CREDIT, -1, 8, "K. AND E. YU");
    scrCrackCredit(STYLE_HEADER, -1, 96, "");
    var _disclaimer = scrString("crack_disclaimer");
    _disclaimer = string_line_breaks(_disclaimer, 18, 8);
    scrCrackCredit(STYLE_DISCLAIMER, -1, 0, _disclaimer[0], _disclaimer[1], _disclaimer[2], _disclaimer[3], _disclaimer[4], _disclaimer[5], _disclaimer[6], _disclaimer[7]);
    scrSwitchSub(SUB_CRACK_WAIT);
}
else if (substate == SUB_CRACK_WAIT)
{
    var FADE_STEP = 40;
    stateCounter++;
    
    if (CROSS_FADE == 2)
    {
        if (stateCounter >= FRAMES_PER_IMG)
        {
            fadeState += 0.01;
            
            if (fadeState == 1)
            {
                crackImg++;
                fadeState = 0;
                stateCounter = 0;
            }
        }
    }
    else if (CROSS_FADE == 1)
    {
        if (stateCounter == FRAMES_PER_IMG)
        {
            fadeState = 0.25;
        }
        else if (stateCounter == (FRAMES_PER_IMG + FADE_STEP))
        {
            fadeState = 0.5;
        }
        else if (stateCounter == (FRAMES_PER_IMG + (2 * FADE_STEP)))
        {
            fadeState = 0.75;
        }
        else if (stateCounter == (FRAMES_PER_IMG + (3 * FADE_STEP)))
        {
            crackImg++;
            fadeState = 0;
            
            if (crackImg == (sprite_get_number(sCrackImages) - 1))
                imgEnd = true;
            
            stateCounter = 0;
        }
    }
    else if (stateCounter == FRAMES_PER_IMG)
    {
        fadeState = 0.33;
    }
    else if (stateCounter == (FRAMES_PER_IMG + FADE_STEP))
    {
        fadeState = 0.66;
    }
    else if (stateCounter == (FRAMES_PER_IMG + (2 * FADE_STEP)))
    {
        fadeState = 1;
    }
    else if (stateCounter == (FRAMES_PER_IMG + (3 * FADE_STEP)))
    {
        crackImg++;
        fadeState = 0.66;
    }
    else if (stateCounter == (FRAMES_PER_IMG + (4 * FADE_STEP)))
    {
        fadeState = 0.33;
    }
    else if (stateCounter == (FRAMES_PER_IMG + (5 * FADE_STEP)))
    {
        fadeState = 0;
        stateCounter = 0;
        
        if (crackImg == (sprite_get_number(sCrackImages) - 1))
            imgEnd = true;
    }
    
    if (fire2pressed)
    {
        with (oAudioHandler)
        {
            if (audio_is_playing(bgmCracktro))
                audio_sound_gain(bgmCracktro, 0, 100);
        }
        
        if (ANIMATE_END)
            scrSwitchSub(SUB_CRACK_EXIT_ANIM);
        else
            scrSwitchSub(SUB_CRACK_EXIT_PLAIN);
    }
}
else if (substate == SUB_CRACK_EXIT_ANIM)
{
    if (stateCounter++ < 64)
    {
        with (oTextCrack)
            x += 8;
    }
    else
    {
        with (oCrackHelix)
            instance_destroy();
        
        with (oTextCrack)
            instance_destroy();
        
        scrSwitchState(STATE_LASER_X);
    }
}
else if (substate == SUB_CRACK_EXIT_PLAIN)
{
    with (oCrackHelix)
        instance_destroy();
    
    with (oTextCrack)
        instance_destroy();
    
    if (stateCounter++ >= 60)
        scrSwitchState(STATE_LASER_X);
}
