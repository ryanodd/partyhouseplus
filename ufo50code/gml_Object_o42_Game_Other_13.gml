with (o42__Player)
    instance_destroy();

with (o42__Weapon)
    instance_destroy();

with (o42_Hammer)
    instance_destroy();

with (o42_Bomb)
    instance_destroy();

with (o42_Boomerang)
    instance_destroy();

with (o42_Platform)
    instance_destroy();

with (o42_LandMine)
    instance_destroy();

with (o42__Weapon)
    instance_destroy();

with (o42_Ring)
    instance_destroy();

with (o42_KOBody)
    instance_destroy();

with (o42_PlatformMoving)
    instance_destroy();

with (o42_WallTorch)
    instance_destroy();

with (o42_BGShadowCorner)
    visible = true;

with (o42_BGShadowSide)
    visible = true;

with (o42_BGShadowTop)
    visible = true;

with (o42_BG)
    instance_destroy();

currTheme = rand(1, 3);
var bg = instance_create(-32, -32, o42_BG);
bg.bgStyle = currTheme;
bg.bgModStyle = currTheme;
endState = END_NONE;
var map = scrIRandomRange(1, 12);

if (numPlayers == 1 && char[1] == CHAR_SEPHY)
    map = scrChoose(1, 3, 5, 6, 7, 8, 10, 11, 12);

if (FORCE_MAP)
    map = FORCE_MAP;

var levelMap = "";

if (map == 1)
{
    levelMap += "....................";
    levelMap += "==.........==.......";
    levelMap += "................==..";
    levelMap += ".....==.............";
    levelMap += "..........==........";
    levelMap += "..==.............==.";
    levelMap += "............==......";
    levelMap += "......==............";
    levelMap += ".==...............==";
    levelMap += "....................";
}

if (map == 2)
{
    levelMap += "....................";
    levelMap += ".....==...........==";
    levelMap += "..............==....";
    levelMap += ".........==.......==";
    levelMap += "...==...............";
    levelMap += "...............==...";
    levelMap += "==........==........";
    levelMap += ".....==.............";
    levelMap += "==............==....";
    levelMap += "....................";
}

if (map == 3)
{
    levelMap += "....................";
    levelMap += "...==......==.......";
    levelMap += "................==..";
    levelMap += "......==............";
    levelMap += "==..................";
    levelMap += "....==.......==.....";
    levelMap += "..................==";
    levelMap += ".......==...........";
    levelMap += ".==............==...";
    levelMap += "....................";
}

if (map == 4)
{
    levelMap += "....................";
    levelMap += "...........==.......";
    levelMap += "....==...........==.";
    levelMap += "==........==........";
    levelMap += "..................==";
    levelMap += "...==...............";
    levelMap += "..............==....";
    levelMap += ".==....==...........";
    levelMap += "...........==.......";
    levelMap += "....................";
}

if (map == 5)
{
    levelMap += "....................";
    levelMap += ".==..........==.....";
    levelMap += "......==............";
    levelMap += "................==..";
    levelMap += "....==.....==.......";
    levelMap += "...............==...";
    levelMap += "..==................";
    levelMap += "...........==.....==";
    levelMap += "......==............";
    levelMap += "....................";
}

if (map == 6)
{
    levelMap += "....................";
    levelMap += "....................";
    levelMap += "...===........===...";
    levelMap += "....................";
    levelMap += ".......======.......";
    levelMap += "===..............===";
    levelMap += "....................";
    levelMap += ".==..............==.";
    levelMap += "......===..===......";
    levelMap += "....................";
}

if (map == 7)
{
    levelMap += "....................";
    levelMap += "===..............===";
    levelMap += ".....==......==.....";
    levelMap += "..==.....==......==.";
    levelMap += "....................";
    levelMap += "....=====..=====....";
    levelMap += "....................";
    levelMap += "..===..........===..";
    levelMap += "==................==";
    levelMap += "....................";
}

if (map == 8)
{
    levelMap = "";
    levelMap += "....................";
    levelMap += "....................";
    levelMap += "...==============...";
    levelMap += "....................";
    levelMap += "....................";
    levelMap += "=====..........=====";
    levelMap += "....................";
    levelMap += "........====........";
    levelMap += "==................==";
    levelMap += "....................";
}

if (map == 9)
{
    levelMap = "";
    levelMap += "....................";
    levelMap += "===.................";
    levelMap += "................==..";
    levelMap += "....................";
    levelMap += "=======.............";
    levelMap += "....................";
    levelMap += "....................";
    levelMap += "============........";
    levelMap += "....................";
    levelMap += "....................";
}

if (map == 10)
{
    levelMap += "....................";
    levelMap += "....................";
    levelMap += "===..............===";
    levelMap += "....................";
    levelMap += "....................";
    levelMap += "..====........====..";
    levelMap += "....................";
    levelMap += "......========......";
    levelMap += "....................";
    levelMap += "....................";
}

if (map == 11)
{
    levelMap = "";
    levelMap += "....................";
    levelMap += ".===..-.............";
    levelMap += "....................";
    levelMap += "....................";
    levelMap += ".............-..===.";
    levelMap += "....................";
    levelMap += "....................";
    levelMap += "...=====....=====...";
    levelMap += "....................";
    levelMap += "....................";
}

if (map == 12)
{
    levelMap = "";
    levelMap += "....................";
    levelMap += "..............===...";
    levelMap += "...===..............";
    levelMap += "....................";
    levelMap += "......-..........-..";
    levelMap += "....................";
    levelMap += "............===.....";
    levelMap += "===.................";
    levelMap += "................====";
    levelMap += "....................";
}

if (map == 0)
{
    levelMap = "";
    levelMap += "....................";
    levelMap += "....................";
    levelMap += "....................";
    levelMap += "....................";
    levelMap += "....................";
    levelMap += "....................";
    levelMap += "....................";
    levelMap += "....................";
    levelMap += "....................";
    levelMap += "....................";
}

var mirrorLevel = scrChoose(true, false);

for (var i = 0; i < 200; i++)
{
    var obj = string_char_at(levelMap, i + 1);
    var xPos = ((i - (floor(i / 20) * 20)) * 16) + 32;
    
    if (mirrorLevel)
        xPos = 368 - xPos;
    
    var yPos = (floor(i / 20) * 16) + 32;
    
    if (obj == "=")
        instance_create(xPos, yPos, o42_Platform);
    
    if (obj == "-")
    {
        instance_create(xPos, yPos, o42_PlatformMoving);
        i++;
    }
}

if (verify(o42_BG))
{
    with (o42_Wall)
        image_index = o42_BG.wallStyle;
    
    with (o42_TopWall)
        image_index = o42_BG.wallStyle;
    
    with (o42_Platform)
        image_index = o42_BG.wallStyle;
    
    with (o42_FloorPlatform)
        image_index = o42_BG.wallStyle;
}

var torchCounter = rand(1, 5);
var torchMod = scrChoose(2, 3, 4, 5);
var justTorched = false;

for (var i = 0; i < (BOTTOM_BOUNDARY - 16); i += 16)
{
    if (justTorched)
    {
        justTorched = false;
    }
    else
    {
        torchCounter++;
        
        if ((torchCounter % torchMod) == 0)
        {
            instance_create(0, i, o42_WallTorch);
            instance_create(368, i, o42_WallTorch);
            torchMod = scrChoose(2, 3, 4, 5);
            justTorched = true;
        }
    }
}

for (p = 0; p < NUM_FIGHTERS; p++)
{
    maxHP[p] = hpAmount;
    var charIndex = char[p];
    var charX;
    
    if (p == 0)
        charX = scrChoose(48, 64, 80, 96, 112, 128, 144, 160, 176);
    else
        charX = scrChoose(208, 224, 240, 256, 272, 288, 304, 320, 336);
    
    var charY = scrChoose(176, 160, 144, 128, 112, 96, 80, 64, 48, 24);
    fighter[p] = instance_create(charX, charY, charObj[charIndex]);
    
    if (verify(fighter[p]))
    {
        if ((p == 0 || numPlayers == 2) && !global.attractMode)
            fighter[p].controller = p + 1;
        else
            fighter[p].controller = 0;
        
        fighter[p].fightID = p;
        
        if (global.attractMode)
        {
            fighter[p].d = fighter[p].HARD;
        }
        else if (mode == MODE_DRAFT)
        {
            if ((rrWins[0] - rrWins[1]) >= 1)
                fighter[p].d = fighter[p].HARD;
            else if ((rrWins[0] - rrWins[1]) <= -2)
                fighter[p].d = fighter[p].EASY;
            else
                fighter[p].d = fighter[p].MEDIUM;
        }
        else if (match <= 3)
        {
            fighter[p].d = fighter[p].EASY;
        }
        else if (match <= 6)
        {
            fighter[p].d = fighter[p].MEDIUM;
        }
        else if (match <= 8)
        {
            fighter[p].d = fighter[p].HARD;
        }
        
        if (challenge == CHALLENGE_HARD)
            fighter[p].d = fighter[p].HARD;
        
        fighter[p].hp = maxHP[p];
        fighter[p].rings = min(startingRings, ringsRequired);
        
        if (p == 0)
            fighter[p].faceDirection = RIGHT;
        
        if (p == 1)
            fighter[p].faceDirection = LEFT;
        
        if (NUM_FIGHTERS == 3 && p == 2)
            fighter[p].faceDirection = LEFT;
        
        if (alt[p])
            fighter[p].sprite_index = charSpriteAlt[char[p]];
        
        fighter[p].disableMovement = true;
        fighter[p].disableSpecials = true;
        fighter[p].disableAI = true;
    }
}

attractModeGames++;
futureState = STATE_READY_SET;
