if (global.cheatID == 2 && room != rm03_UFO_w6)
{
    global.g03_lives = 1;
    room_goto(rm03_UFO_w6);
}

depth = -100;

if (global.g03_justLaunched)
{
    scrResetSpeedRun();
    scrRandomize(1);
    scr03_AttractMode();
    global.g03_justLaunched = false;
}

scrLoadGame();
draw_set_color(c_white);
scrSetFont(global.fontDefault);
currRoom = 0;
currWorld = 0;

if (room == rm03_UFO_w2)
    currWorld = 1;

if (room == rm03_UFO_w3)
    currWorld = 2;

if (room == rm03_UFO_w4)
    currWorld = 3;

if (room == rm03_UFO_w5)
    currWorld = 4;

currStage = currWorld * 10;

if (global.cheatID == 1)
{
    stateBgm = 1;
    currRoom = 4;
    currStage += 4;
}

spawnTimeP1 = -1;
spawnTimeP2 = -1;
x = 192;
y = 108;
var snum = instance_number(o03_Spawn);

if (snum > 0)
{
    for (var i = 0; i < snum; i++)
    {
        spawn[i] = instance_nearest(x, y, o03_Spawn);
        x += 384;
    }
}

spawnTime = -1;
ufoFuelUse = true;
nview = floor(spawn[currRoom].x / 384) * 384;
set_xview(nview);
rtrans = 3;
trantime = 0;
transSpeed = 4;
tTrans = 0;
screenshake = 0;
points = global.g03_score;
pointsPart = points % 1000;
coffeeCount = 0;
transUfoAnim = 0;
transUfoX = 0;
transUfoY = 0;
t = 0;
timeActive = true;
timeSec = 0;
timeMin = 0;
time60 = 0;
hudFuelGlow = -1;
hbbarPrev = 0;
lifeIndicator = -1;
stageName[50] = "";
stageName[0] = "A-1";
stageName[1] = "A-2";
stageName[2] = "A-3";
stageName[3] = "A-4";
stageName[4] = scrString("a_bonus");
stageName[5] = "A-6";
stageName[6] = "A-7";
stageName[7] = "A-8";
stageName[8] = "A-9";
stageName[9] = scrString("a_boss");
stageName[10] = "B-1";
stageName[11] = "B-2";
stageName[12] = "B-3";
stageName[13] = "B-4";
stageName[14] = scrString("b_bonus");
stageName[15] = "B-6";
stageName[16] = "B-7";
stageName[17] = "B-8";
stageName[18] = "B-9";
stageName[19] = scrString("b_boss");
stageName[20] = "C-1";
stageName[21] = "C-2";
stageName[22] = "C-3";
stageName[23] = "C-4";
stageName[24] = scrString("c_bonus");
stageName[25] = "C-6";
stageName[26] = "C-7";
stageName[27] = "C-8";
stageName[28] = "C-9";
stageName[29] = scrString("c_boss");
stageName[30] = "D-1";
stageName[31] = "D-2";
stageName[32] = "D-3";
stageName[33] = "D-4";
stageName[34] = scrString("d_bonus");
stageName[35] = "D-6";
stageName[36] = "D-7";
stageName[37] = "D-8";
stageName[38] = "D-9";
stageName[39] = scrString("d_boss");
stageName[40] = "E-1";
stageName[41] = "E-2";
stageName[42] = "E-3";
stageName[43] = "E-4";
stageName[44] = scrString("e_bonus");
stageName[45] = "E-6";
stageName[46] = "E-7";
stageName[47] = "E-8";
stageName[48] = "E-9";
stageName[49] = scrString("e_boss");

if (global.numPlayers == 2)
{
    if (room == rm03_UFO_w2)
    {
        set_xview(3840);
        
        with (instance_create(3976, 96, o03_Ufo))
        {
            num = 0;
            state = 0;
        }
        
        with (instance_create(4088, 96, o03_Ufo))
        {
            num = 1;
            state = 0;
        }
    }
    else
    {
        room_goto(rm03_UFO_w2);
    }
}

stateBgm = 0;

if (global.cheatID == 1 && room != rm03_UFO_w1)
    stateBgm = 1;

stageBgm[0] = bgm03_stage01;
stageBgm[1] = bgm03_stage02;
stageBgm[2] = bgm03_stage03;
stageBgm[3] = bgm03_stage04;
stageBgm[4] = bgm03_stage05;
soundLevelEnd = sfx_step00;
soundPressButton = sfx_special08;
soundUfoSpawn = sfx_revive00;
soundUfoDie = sfx_die02;
soundBubblePop = sfx_stab01;
soundSlash = sfx_slash04;
soundNoFuel = sfx_switch04;
soundWaterEnter = sfx_splash00;
soundWaterExit = sfx_plop00;
soundGetFuel[0] = sfx_collect10a;
soundGetFuel[1] = sfx_collect10b;
soundGetFuel[2] = sfx_collect10c;
soundGetScore = sfx_collect09a;
soundGetExtend = sfx_collect09b;
soundCoffee = sfx_magic04;
soundWarp = sfx_elec01;
soundNoDamage = sfx_bonk01b;
soundDamage = sfx_damage11;
soundDestroy = sfx_explosion07a;
soundJewel = sfx_die17a;
soundJewelBounce = sfx_metal01;
soundFurball = sfx_shot23;
soundCirclerTick = sfx_navi09;
soundCirclerPoof = sfx_rubble00a;
soundCoinTimer = sfx_warn02;
soundGBlock = sfx_text00;
soundTeleport = sfx_elec00;
soundSwitch = sfx_switch02;
soundTurretShot = sfx_laser02;
soundFerris1Shot = sfx_shot09;
soundClaymoreWarn = sfx_warn04;
soundHoopShot = sfx_shot09;
soundGhostDoor = sfx_warn01;
soundCupboardShot = sfx_toss04a;
soundPlateSmash = sfx_shatter00;
soundFerris2Shot = sfx_shot17;
soundAnemoneShot = sfx_shot19a;
soundBunShot = sfx_laser01;
soundVeggieShot = sfx_shot06;
soundTomatoBounce = sfx_bonk04;
soundQueenGulp = sfx_shot19c;
soundQueenShot = sfx_shot06;
soundBomb = sfx_explosion02;
soundBigThud = sfx_thud02;
soundFuelLeech = sfx_nope01;
