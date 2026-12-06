if (subState == 0)
{
    subState = 1;
    titleY = 0;
}

if (subState == 1)
{
    subState = 2;
    var n = 0;
    optionName = false;
    optionStr = false;
    optionVal = false;
    optionMax = false;
    optionIndex = false;
    var k = 0;
    OP_CHALLENGE = n;
    optionName[n] = scrString("challenge");
    optionStr[n][k] = scrString("normal");
    optionVal[n][k++] = CHALLENGE_NORMAL;
    optionStr[n][k] = scrString("hard");
    optionVal[n][k++] = CHALLENGE_HARD;
    optionStr[n][k] = scrString("hardest");
    optionVal[n][k++] = CHALLENGE_HARDEST;
    optionMax[n] = k - 1;
    optionIndex[n] = 0;
    
    for (var i = 0; i <= optionMax[n]; i++)
    {
        if (optionVal[n][i] == challenge)
            optionIndex[n] = i;
    }
    
    n++;
    k = 0;
    OP_BRAZZ_CONTROL_FLIP = n;
    optionName[n] = scrString("antigrav_controls");
    optionStr[n][k] = scrString("consistent");
    optionVal[n][k++] = false;
    optionStr[n][k] = scrString("reversed");
    optionVal[n][k++] = true;
    optionMax[n] = k - 1;
    optionIndex[n] = 0;
    
    for (var i = 0; i <= optionMax[n]; i++)
    {
        if (optionVal[n][i] == brazzControlFlip)
            optionIndex[n] = i;
    }
    
    n++;
    k = 0;
    OP_RINGS_REQUIRED = n;
    optionName[n] = scrString("rings_to_win");
    optionStr[n][k] = "3";
    optionVal[n][k++] = 3;
    optionStr[n][k] = "4";
    optionVal[n][k++] = 4;
    optionStr[n][k] = "5";
    optionVal[n][k++] = 5;
    optionStr[n][k] = "6";
    optionVal[n][k++] = 6;
    optionStr[n][k] = "1";
    optionVal[n][k++] = 1;
    optionStr[n][k] = "2";
    optionVal[n][k++] = 2;
    optionMax[n] = k - 1;
    optionIndex[n] = 0;
    
    for (var i = 0; i <= optionMax[n]; i++)
    {
        if (optionVal[n][i] == ringsRequired)
            optionIndex[n] = i;
    }
    
    n++;
    k = 0;
    OP_STARTING_RINGS = n;
    optionName[n] = scrString("rings_at_start");
    optionStr[n][k] = "1";
    optionVal[n][k++] = 1;
    optionStr[n][k] = "2";
    optionVal[n][k++] = 2;
    optionStr[n][k] = "3";
    optionVal[n][k++] = 3;
    optionStr[n][k] = "4";
    optionVal[n][k++] = 4;
    optionStr[n][k] = "5";
    optionVal[n][k++] = 5;
    optionStr[n][k] = "6";
    optionVal[n][k++] = 6;
    optionStr[n][k] = "0";
    optionVal[n][k++] = 0;
    optionMax[n] = k - 1;
    optionIndex[n] = 0;
    
    for (var i = 0; i <= optionMax[n]; i++)
    {
        if (optionVal[n][i] == startingRings)
            optionIndex[n] = i;
    }
    
    n++;
    k = 0;
    OP_RING_DROP = n;
    optionName[n] = scrString("rings_dropped_per_hit");
    optionStr[n][k] = "1";
    optionVal[n][k++] = 1;
    optionStr[n][k] = "2";
    optionVal[n][k++] = 2;
    optionStr[n][k] = "3";
    optionVal[n][k++] = 3;
    optionStr[n][k] = "4";
    optionVal[n][k++] = 4;
    optionStr[n][k] = "5";
    optionVal[n][k++] = 5;
    optionStr[n][k] = "6";
    optionVal[n][k++] = 6;
    optionStr[n][k] = "0";
    optionVal[n][k++] = 0;
    optionMax[n] = k - 1;
    optionIndex[n] = 0;
    
    for (var i = 0; i <= optionMax[n]; i++)
    {
        if (optionVal[n][i] == ringDrop)
            optionIndex[n] = i;
    }
    
    n++;
    k = 0;
    OP_RING_DROP_DIZZY = n;
    optionName[n] = scrString("rings_dropped_per_hit_dizzy");
    optionStr[n][k] = "1";
    optionVal[n][k++] = 1;
    optionStr[n][k] = "2";
    optionVal[n][k++] = 2;
    optionStr[n][k] = "3";
    optionVal[n][k++] = 3;
    optionStr[n][k] = "4";
    optionVal[n][k++] = 4;
    optionStr[n][k] = "5";
    optionVal[n][k++] = 5;
    optionStr[n][k] = "6";
    optionVal[n][k++] = 6;
    optionStr[n][k] = "0";
    optionVal[n][k++] = 0;
    optionMax[n] = k - 1;
    optionIndex[n] = 0;
    
    for (var i = 0; i <= optionMax[n]; i++)
    {
        if (optionVal[n][i] == ringDropDizzy)
            optionIndex[n] = i;
    }
    
    n++;
    k = 0;
    OP_RING_SPAWN_TIME = n;
    optionName[n] = scrString("ring_spawn_time");
    optionStr[n][k] = "15";
    optionVal[n][k++] = 750;
    optionStr[n][k] = "16";
    optionVal[n][k++] = 800;
    optionStr[n][k] = "17";
    optionVal[n][k++] = 850;
    optionStr[n][k] = "18";
    optionVal[n][k++] = 900;
    optionStr[n][k] = "19";
    optionVal[n][k++] = 950;
    optionStr[n][k] = "20";
    optionVal[n][k++] = 1000;
    optionStr[n][k] = "21";
    optionVal[n][k++] = 1050;
    optionStr[n][k] = "22";
    optionVal[n][k++] = 1100;
    optionStr[n][k] = "23";
    optionVal[n][k++] = 1150;
    optionStr[n][k] = "24";
    optionVal[n][k++] = 1200;
    optionStr[n][k] = "25";
    optionVal[n][k++] = 1250;
    optionStr[n][k] = "26";
    optionVal[n][k++] = 1300;
    optionStr[n][k] = "27";
    optionVal[n][k++] = 1350;
    optionStr[n][k] = "28";
    optionVal[n][k++] = 1400;
    optionStr[n][k] = "29";
    optionVal[n][k++] = 1450;
    optionStr[n][k] = "30";
    optionVal[n][k++] = 1500;
    optionStr[n][k] = "1";
    optionVal[n][k++] = 50;
    optionStr[n][k] = "2";
    optionVal[n][k++] = 100;
    optionStr[n][k] = "3";
    optionVal[n][k++] = 150;
    optionStr[n][k] = "4";
    optionVal[n][k++] = 200;
    optionStr[n][k] = "5";
    optionVal[n][k++] = 250;
    optionStr[n][k] = "6";
    optionVal[n][k++] = 300;
    optionStr[n][k] = "7";
    optionVal[n][k++] = 350;
    optionStr[n][k] = "8";
    optionVal[n][k++] = 400;
    optionStr[n][k] = "9";
    optionVal[n][k++] = 450;
    optionStr[n][k] = "10";
    optionVal[n][k++] = 500;
    optionStr[n][k] = "11";
    optionVal[n][k++] = 550;
    optionStr[n][k] = "12";
    optionVal[n][k++] = 600;
    optionStr[n][k] = "13";
    optionVal[n][k++] = 650;
    optionStr[n][k] = "14";
    optionVal[n][k++] = 700;
    optionMax[n] = k - 1;
    optionIndex[n] = 0;
    
    for (var i = 0; i <= optionMax[n]; i++)
    {
        if (optionVal[n][i] == ringSpawnTime)
            optionIndex[n] = i;
    }
    
    n++;
    maxY = n - 1;
}

if (subState == 2)
{
    if (pressUp || pressDown)
    {
        scrSfx(soundMenuNavi, 10);
        
        if (pressUp)
        {
            titleY--;
            
            if (titleY == -1)
                titleY = 99;
            else if (titleY == 97)
                titleY = maxY;
        }
        
        if (pressDown)
        {
            titleY++;
            
            if (titleY == (maxY + 1))
                titleY = 98;
            else if (titleY == 100)
                titleY = 0;
        }
    }
    
    if (fire1pressed || fire2pressed || pressLeft || pressRight)
    {
        if (titleY <= maxY)
        {
            scrSfx(soundMenuNavi, 10);
            
            if (fire1pressed || pressLeft)
            {
                optionIndex[titleY]--;
                
                if (optionIndex[titleY] < 0)
                    optionIndex[titleY] = optionMax[titleY];
            }
            
            if (fire2pressed || pressRight)
            {
                optionIndex[titleY]++;
                
                if (optionIndex[titleY] > optionMax[titleY])
                    optionIndex[titleY] = 0;
            }
            
            var val = optionVal[titleY][optionIndex[titleY]];
            
            if (titleY == OP_CHALLENGE)
                challenge = val;
            else if (titleY == OP_BRAZZ_CONTROL_FLIP)
                brazzControlFlip = val;
            else if (titleY == OP_RINGS_REQUIRED)
                ringsRequired = val;
            else if (titleY == OP_STARTING_RINGS)
                startingRings = val;
            else if (titleY == OP_RING_DROP)
                ringDrop = val;
            else if (titleY == OP_RING_DROP_DIZZY)
                ringDropDizzy = val;
            else if (titleY == OP_RING_SPAWN_TIME)
                ringSpawnTime = val;
            
            subState = 1;
        }
        else if (titleY == 98 && fire2pressed)
        {
            scrSfx(soundMenuSelect, 15);
            challenge = DEFAULT_CHALLENGE;
            ringsRequired = DEFAULT_RINGS_REQUIRED;
            startingRings = DEFAULT_STARTING_RINGS;
            ringDrop = DEFAULT_RING_DROP;
            ringDropDizzy = DEFAULT_RING_DROP_DIZZY;
            ringSpawnTime = DEFAULT_RING_SPAWN_TIME;
            brazzControlFlip = DEFAULT_ANTI_GRAV_SETTING;
            subState = 1;
        }
        else if (titleY == 99 && fire2pressed)
        {
            scrSfx(soundMenuSelect, 15);
            scrSaveGame(0);
            subState = 3;
        }
    }
}

if (subState == 3)
{
    stateTimer++;
    
    if (stateTimer >= 48)
        scrExitToTitleScreen();
}
