function scr05_InitVariables()
{
    state = STATE_INTRO;
    subState = 0;
    stateTimer = 0;
    rotTimer = 0;
    demonCounter = 0;
    townieCounter = 0;
    addCounter = 0;
    image_speed = 0.2;
    secs = 0;
    mins = 0;
    hours = 0;
    alarm[0] = 60;
    turn = 1;
    explodeTimer = 0;
    scr05_ResetBag();
    pieces = STARTING_PIECE_COUNT;
    rocketAlt = true;
    townieAlt = 0;
    ds_list_clear(townieBag);
    ds_list_add(townieBag, s05_TownieWoman);
    ds_list_add(townieBag, s05_TownieMan);
    ds_list_add(townieBag, s05_TownieWomanAlt);
    ds_list_add(townieBag, s05_TownieManAlt);
    var womanFirst, womanSecond;
    
    do
    {
        scrShuffle(townieBag);
        womanFirst = false;
        
        if (ds_list_find_value(townieBag, 0) == s05_TownieWoman || ds_list_find_value(townieBag, 0) == s05_TownieWomanAlt)
            womanFirst = true;
        
        womanSecond = false;
        
        if (ds_list_find_value(townieBag, 1) == s05_TownieWoman || ds_list_find_value(townieBag, 1) == s05_TownieWomanAlt)
            womanSecond = true;
    }
    until (womanFirst && !womanSecond);
    
    currSel = 0;
    sel[0] = scr05_DrawPiece();
    sel[1] = scr05_DrawPiece();
    sel[2] = scr05_DrawPiece();
    detSel = false;
    pieceAvail = true;
    detAvail = false;
    rocketID[0] = -1;
    rocketID[1] = -1;
    rocketID[2] = -1;
    cursorX = floor((BOARD_WIDTH - 1) / 2);
    cursorY = floor((BOARD_HEIGHT - 1) / 2);
    
    with (o05_Cursor)
    {
        x = BOARD_OFF_X + (other.cursorX * SQUARE_WIDTH);
        y = BOARD_OFF_Y + (other.cursorY * SQUARE_HEIGHT);
    }
    
    cultistsTriggered = false;
    scrMessageSet("");
    womanX = 168;
    womanY = 64;
    womanSprite = ds_list_find_value(townieBag, 0);
    manX = 192;
    manY = 64;
    manSprite = ds_list_find_value(townieBag, 1);
    cancelTimer = 0;
    cheatTimer = 0;
    leftoverPieces = 0;
    finalMinutes = 0;
    finalScore = 0;
    lightningX = scrIRandomRange(0, 5) * 64;
    firstPieceHint = true;
    metaTrigger = false;
}
