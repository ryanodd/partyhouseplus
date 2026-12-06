o05_Preview.visible = false;
var bail = 0;

if (subState == 0)
{
    addCounter = 0;
    stateTimer = 0;
    subState++;
}

if (subState == 1)
{
    var elderHeal = false;
    
    with (o05_Piece)
    {
        if (type == PIECE_DEMON_ELDER && hp == 1)
            elderHeal = true;
    }
    
    if (!elderHeal)
    {
        subState++;
        stateTimer = 0;
    }
    else
    {
        stateTimer++;
        
        if (stateTimer == 10)
        {
            scrSfx(soundHeal, 30);
            
            with (o05_Piece)
            {
                if (type == PIECE_DEMON_ELDER && hp == 1)
                    isFlickering = true;
            }
        }
        
        if (stateTimer == 100)
        {
            with (o05_Piece)
            {
                if (type == PIECE_DEMON_ELDER && hp == 1)
                {
                    isFlickering = false;
                    hp = 2;
                }
            }
            
            subState++;
            stateTimer = 0;
        }
    }
}

if (subState == 2)
{
    stateTimer++;
    
    if (stateTimer >= 10)
    {
        stateTimer = 0;
        
        if (addCounter < DEMON_MINOR_ADD[turn])
        {
            scrSfx(soundSpawnMinorDemon, 30);
            var newDemon;
            
            do
            {
                newDemon = scr05_MakePieceRandom(PIECE_DEMON_MINOR);
                bail++;
                
                if (bail >= 200)
                {
                    bail = 0;
                    break;
                }
            }
            until (newDemon);
            
            addCounter++;
        }
        else
        {
            subState++;
            addCounter = 0;
        }
    }
}

if (subState == 3)
{
    stateTimer++;
    
    if (stateTimer >= 10)
    {
        stateTimer = 0;
        
        if (addCounter < DEMON_MAJOR_ADD[turn])
        {
            scrSfx(soundSpawnMajorDemon, 30);
            var newDemon;
            
            do
            {
                newDemon = scr05_MakePieceRandom(PIECE_DEMON_MAJOR);
                bail++;
                
                if (bail >= 200)
                {
                    bail = 0;
                    break;
                }
            }
            until (newDemon);
            
            addCounter++;
        }
        else
        {
            subState++;
            addCounter = 0;
        }
    }
}

if (subState == 4)
{
    stateTimer++;
    
    if (stateTimer >= 10)
    {
        stateTimer = 0;
        
        if (addCounter < DEMON_ELDER_ADD[turn])
        {
            scrSfx(soundSpawnElderDemon, 30);
            var newDemon;
            
            do
            {
                newDemon = scr05_MakePieceRandom(PIECE_DEMON_ELDER);
                bail++;
                
                if (bail >= 200)
                {
                    bail = 0;
                    break;
                }
            }
            until (newDemon);
            
            addCounter++;
        }
        else
        {
            subState++;
            addCounter = 0;
        }
    }
}

if (subState == 5)
{
    stateTimer++;
    
    if (stateTimer >= 10)
    {
        stateTimer = 0;
        
        if (addCounter < HOLE_ADD[turn])
        {
            scrSfx(soundSpawnHole, 30);
            var newHole;
            
            do
            {
                newHole = scr05_MakePieceRandom(PIECE_HOLE);
                bail++;
                
                if (bail >= 200)
                {
                    bail = 0;
                    break;
                }
            }
            until (newHole);
            
            if (verify(newHole))
                newHole.tSpawnFx = 45;
            
            addCounter++;
        }
        else
        {
            subState++;
            stateTimer = 0;
            addCounter = 0;
        }
    }
}

if (subState == 6)
{
    if (turn == ROUND_NUM)
    {
        state = STATE_BOSS_APPEAR;
        stateTimer = 0;
        subState = 0;
        exit;
    }
    else
    {
        subState++;
    }
}

if (subState == 7)
{
    if (stateTimer++ >= 48)
    {
        stateTimer = 0;
        subState++;
    }
}

if (subState == 8)
{
    if (turn == 1)
    {
        subState++;
        exit;
    }
    
    stateTimer++;
    
    if (stateTimer >= 4)
    {
        stateTimer = 0;
        
        if (addCounter < PIECE_GAIN[turn])
        {
            scrSfx(soundPieceCount, 40);
            pieces++;
            addCounter++;
        }
        else
        {
            subState++;
            addCounter = 0;
        }
    }
}

if (subState == 9)
{
    scrBGM(bgm05_gameplay);
    detSel = 0;
    currSel = 0;
    o05_Preview.type = sel[currSel];
    rotTimer = 0;
    
    if (turn == 1)
        scrResetSpeedRun();
    
    state = STATE_SELECT_PIECE;
}
