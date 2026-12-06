event_inherited();
image_speed = 0.1;
depth = 101;
type = NPC_TYPE_ANGEL;
specialID = -1;
convoID = 0;
convo = 0;
str1 = "GREETINGS, STRANGER.";
str2 = "";
str3 = "";
fadeOut = false;
kill = false;
startBattle = false;
startWarp = false;
singleString = true;
dispTeeth = false;
SOUND_ITEM_GET = 1;
SOUND_ITEM_BUY = 2;
dir = 1;
moveDir = -1;
walkAnimToggle = 0;
alarm[0] = 20;
wanderCountMax = 4;
wanderCount = wanderCountMax;
canMove = true;
canTurn = true;
moveTimer = 0;
deltaX = 0;
deltaY = 0;
forceMove = false;
hestonDemon = false;

if (room == rm12_CowboysMap)
{
    if (x == 1168 && y == 832)
    {
        type = NPC_TYPE_SIGN;
        canMove = false;
        str1 = scrString("map_sign_01");
        str2 = scrString("map_sign_02");
        str3 = scrString("map_sign_03");
        singleString = false;
    }
    
    exit;
}

if (room == rm12_CowboysEnd)
{
    if (x == 208 && y == 112)
    {
        type = NPC_TYPE_WOMAN;
        exit;
    }
    
    if (x == 256 && y == 96)
    {
        type = NPC_TYPE_COWBOY_2;
        exit;
    }
    
    if (x == 384 && y == 240)
    {
        type = NPC_TYPE_COWBOY;
        exit;
    }
    
    if (x == 176 && y == 80)
    {
        type = NPC_TYPE_SHOPKEEP;
        canMove = false;
        exit;
    }
    
    if (x == 80 && y == 240)
    {
        type = NPC_TYPE_COWBOY_2;
        canMove = false;
        dir = 2;
        exit;
    }
    
    if (x == 192 && y == 80)
    {
        type = NPC_TYPE_COWBOY;
        canMove = false;
        exit;
    }
    
    if (x == 192 && y == 144)
    {
        type = NPC_TYPE_ANGEL;
        canMove = false;
        exit;
    }
    
    if (x == 1344 && y == 352)
    {
        type = NPC_TYPE_COWBOY;
        exit;
    }
    
    if (x == 1168 && y == 400)
    {
        type = NPC_TYPE_OLD_MAN;
        exit;
    }
    
    if (x == 1120 && y == 480)
    {
        type = NPC_TYPE_WOMAN;
        exit;
    }
    
    if (x == 1296 && y == 160)
    {
        type = NPC_TYPE_ANGEL;
        dir = 0;
        canMove = false;
        exit;
    }
    
    if (x == 1264 && y == 128)
    {
        type = NPC_TYPE_WOMAN;
        dir = 3;
        canMove = false;
        exit;
    }
    
    if (x == 1296 && y == 96)
    {
        type = NPC_TYPE_COWBOY_2;
        dir = 1;
        canMove = false;
        exit;
    }
    
    if (x == 1328 && y == 128)
    {
        type = NPC_TYPE_DEMON;
        dir = 2;
        canMove = false;
        exit;
    }
    
    if (x == 1952 && y == 1312)
    {
        type = NPC_TYPE_WOMAN_2;
        dir = 3;
        canMove = false;
        exit;
    }
    
    if (x == 1968 && y == 1376)
    {
        type = NPC_TYPE_COWBOY;
        dir = 0;
        canMove = false;
        exit;
    }
    
    if (x == 1936 && y == 1456)
    {
        type = NPC_TYPE_CHILD_2;
        dir = 3;
        exit;
    }
    
    if (x == 1952 && y == 1456)
    {
        type = NPC_TYPE_DOG;
        dir = 2;
        exit;
    }
    
    if (x == 2032 && y == 1408)
    {
        type = NPC_TYPE_LADY;
        dir = 0;
        canMove = false;
        exit;
    }
    
    if (x == 1952 && y == 1184)
    {
        type = NPC_TYPE_SIGN;
        canMove = false;
        exit;
    }
    
    if (x == 1792 && y == 1056)
    {
        type = NPC_TYPE_DOG;
        str1 = "GRRR...";
        exit;
    }
    
    if (x == 1968 && y == 1024)
    {
        type = NPC_TYPE_WOMAN;
        exit;
    }
    else if (x == 2080 && y == 1008)
    {
        type = NPC_TYPE_OLD_MAN;
        canMove = false;
        exit;
    }
    
    if (x == 2192 && y == 1008)
    {
        type = NPC_TYPE_WOMAN;
        canMove = false;
        exit;
    }
    
    if (x == 2048 && y == 1168)
    {
        type = NPC_TYPE_SOLDIER;
        exit;
    }
    
    if (x == 1888 && y == 1008)
    {
        type = NPC_TYPE_SHOPKEEP_2;
        canMove = false;
        exit;
    }
    
    if (x == 96 && y == 912)
    {
        type = NPC_TYPE_SIGN;
        canMove = false;
        exit;
    }
    
    if (x == 96 && y == 848)
    {
        type = NPC_TYPE_WOMAN;
        exit;
    }
    
    if (x == 224 && y == 880)
    {
        type = NPC_TYPE_COWBOY_2;
        canMove = false;
        exit;
    }
    
    if (x == 320 && y == 784)
    {
        type = NPC_TYPE_SHOPKEEP;
        exit;
    }
    
    if (x == 448 && y == 912)
    {
        type = NPC_TYPE_WOMAN;
        exit;
    }
    
    if (x == 144 && y == 496)
    {
        type = NPC_TYPE_COWBOY_2;
        dir = 3;
        canMove = false;
        exit;
    }
    
    if (x == 224 && y == 496)
    {
        type = NPC_TYPE_SOLDIER;
        canMove = false;
        exit;
    }
    
    if (x == 240 && y == 496)
    {
        type = NPC_TYPE_DEMON;
        canMove = false;
        exit;
    }
    
    if (x == 240 && y == 544)
    {
        type = NPC_TYPE_SHOPKEEP;
        dir = 0;
        canMove = false;
        exit;
    }
    
    if (x == 224 && y == 560)
    {
        type = NPC_TYPE_WOMAN_2;
        dir = 0;
        canMove = false;
        exit;
    }
    
    if (x == 256 && y == 560)
    {
        type = NPC_TYPE_COWBOY;
        dir = 0;
        canMove = false;
        exit;
    }
    
    if (x == 288 && y == 416)
    {
        type = NPC_TYPE_SHOPKEEP;
        canMove = false;
        exit;
    }
    
    if (x == 336 && y == 528)
    {
        type = NPC_TYPE_WOMAN;
        dir = 2;
        canMove = false;
    }
    
    if (x == 752 && y == 480)
    {
        type = NPC_TYPE_COWBOY_2;
        canMove = false;
        exit;
    }
    
    if (x == 832 && y == 464)
    {
        type = NPC_TYPE_WOMAN;
        exit;
    }
    
    if (x == 896 && y == 496)
    {
        type = NPC_TYPE_SHOPKEEP;
        canMove = false;
        exit;
    }
    
    if (x == 816 && y == 224)
    {
        type = NPC_TYPE_CHILD;
        canMove = false;
        dir = 3;
        exit;
    }
    
    if (x == 832 && y == 224)
    {
        type = NPC_TYPE_DOG;
        canMove = false;
        dir = 2;
        exit;
    }
    
    if (x == 944 && y == 320)
    {
        type = NPC_TYPE_SHOPKEEP;
        canMove = false;
        exit;
    }
    
    if (x == 960 && y == 208)
    {
        type = NPC_TYPE_SHOPKEEP_2;
        specialID = 201;
        canMove = false;
        exit;
    }
    
    if (x == 944 && y == 112)
    {
        type = NPC_TYPE_WOMAN;
        exit;
    }
}

if (room == rm12_Cowboys)
{
    if (x == 2960 && y == 512)
    {
        type = NPC_TYPE_WOMAN;
        specialID = 2700;
        convoID = 31;
        canMove = false;
        exit;
    }
    
    if (x == 1984 && y == 1440)
    {
        type = NPC_TYPE_INVISIBLE;
        specialID = 7300;
        convoID = 35;
        canMove = false;
        exit;
    }
    
    if (x == 2992 && y == 976)
    {
        type = NPC_TYPE_DOOR;
        specialID = 12000;
        canMove = false;
        str1 = "";
        exit;
    }
    
    if (x == 2976 && y == 1008)
    {
        type = NPC_TYPE_COWBOY;
        specialID = 12001;
        str1 = "";
        exit;
    }
    
    if (x == 3024 && y == 1008)
    {
        type = NPC_TYPE_WOMAN;
        specialID = 12002;
        canMove = false;
        str1 = "";
        exit;
    }
    
    if (x == 3088 && y == 976)
    {
        type = NPC_TYPE_DOOR;
        specialID = 12003;
        canMove = false;
        str1 = "";
        exit;
    }
    
    if (x == 3120 && y == 1008)
    {
        type = NPC_TYPE_COWBOY;
        specialID = 12004;
        canMove = false;
        str1 = "";
        exit;
    }
    
    if (x == 3184 && y == 976)
    {
        type = NPC_TYPE_DOOR;
        specialID = 12005;
        canMove = false;
        str1 = "";
        exit;
    }
    
    if (x == 3216 && y == 1008)
    {
        type = NPC_TYPE_COWBOY;
        specialID = 12006;
        str1 = "";
        exit;
    }
    
    if (x == 224 && y == 128)
    {
        type = NPC_TYPE_ANGEL;
        specialID = 101;
        convoID = 1;
        canMove = false;
        dir = 0;
        exit;
    }
    
    if (x == 48 && y == 128)
    {
        type = NPC_TYPE_WOMAN;
        str1 = scrString("npc_pleasant_01");
        exit;
    }
    
    if (x == 416 && y == 192)
    {
        type = NPC_TYPE_OLD_MAN;
        str1 = scrString("npc_pleasant_02");
        exit;
    }
    
    if (x == 384 && y == 240)
    {
        type = NPC_TYPE_COWBOY;
        str1 = scrString("npc_pleasant_03");
        exit;
    }
    
    if (x == 176 && y == 80)
    {
        type = NPC_TYPE_SHOPKEEP;
        canMove = false;
        str1 = scrString("npc_pleasant_04");
        exit;
    }
    
    if (x == 80 && y == 240)
    {
        type = NPC_TYPE_COWBOY_2;
        canMove = false;
        dir = 2;
        str1 = scrString("npc_pleasant_05");
        exit;
    }
    
    if (x == 2784 && y == 128)
    {
        type = NPC_TYPE_NUN;
        canMove = false;
        str1 = scrString("npc_pleasant_06");
        exit;
    }
    
    if (x == 2576 && y == 96)
    {
        type = NPC_TYPE_NUN;
        canMove = false;
        str1 = scrString("npc_pleasant_07");
        exit;
    }
    
    if (x == 3056 && y == 1424)
    {
        type = NPC_TYPE_PRIEST;
        str1 = scrString("npc_francesco_01");
        exit;
    }
    
    if (x == 2960 && y == 1376)
    {
        type = NPC_TYPE_PRIEST;
        canMove = false;
        str1 = scrString("npc_francesco_02");
        exit;
    }
    
    if (x == 3184 && y == 1424)
    {
        type = NPC_TYPE_LADY;
        dir = 0;
        canMove = false;
        str1 = scrString("npc_francesco_03");
        exit;
    }
    
    if (x == 3120 && y == 1232)
    {
        type = NPC_TYPE_OLD_MAN;
        dir = 0;
        canMove = false;
        str1 = scrString("npc_francesco_04");
        exit;
    }
    
    if (x == 3200 && y == 1232)
    {
        type = NPC_TYPE_SHOPKEEP;
        dir = 0;
        canMove = false;
        str1 = scrString("npc_francesco_05");
        exit;
    }
    
    if (x == 3168 && y == 1200)
    {
        type = NPC_TYPE_CHILD;
        dir = 0;
        canMove = false;
        str1 = scrString("npc_francesco_06");
        exit;
    }
    
    if (x == 3184 && y == 1200)
    {
        type = NPC_TYPE_WOMAN;
        dir = 0;
        canMove = false;
        canTurn = false;
        str1 = scrString("npc_francesco_07");
        exit;
    }
    
    if (x == 3072 && y == 1168)
    {
        type = NPC_TYPE_PRIEST;
        convoID = 16;
        canMove = false;
        dir = 1;
        exit;
    }
    
    if (x == 3184 && y == 1152)
    {
        type = NPC_TYPE_ANGEL;
        convoID = 17;
        canMove = false;
        dir = 1;
        exit;
    }
    else if (x == 2992 && y == 1152)
    {
        type = NPC_TYPE_PRIEST;
        convoID = 18;
        canMove = false;
        dir = 1;
        exit;
    }
    
    if (x == 752 && y == 480)
    {
        type = NPC_TYPE_COWBOY_2;
        canMove = false;
        str1 = scrString("npc_santonio_01");
        exit;
    }
    
    if (x == 832 && y == 464)
    {
        type = NPC_TYPE_WOMAN;
        str1 = scrString("npc_santonio_02");
        exit;
    }
    
    if (x == 896 && y == 496)
    {
        type = NPC_TYPE_SHOPKEEP;
        canMove = false;
        str1 = scrString("npc_santonio_03");
        exit;
    }
    
    if (x == 816 && y == 224)
    {
        type = NPC_TYPE_CHILD;
        canMove = false;
        dir = 3;
        str1 = scrString("npc_santonio_04");
        exit;
    }
    
    if (x == 832 && y == 224)
    {
        type = NPC_TYPE_DOG;
        convoID = 37;
        canMove = false;
        dir = 2;
        str1 = scrString("npc_santonio_05");
        exit;
    }
    
    if (x == 944 && y == 320)
    {
        type = NPC_TYPE_SHOPKEEP_2;
        canMove = false;
        str1 = scrString("npc_santonio_06");
        exit;
    }
    
    if (x == 720 && y == 160)
    {
        type = NPC_TYPE_SIGN;
        canMove = false;
        str1 = scrString("npc_santonio_07a");
        str2 = scrString("npc_santonio_07b");
        str3 = scrString("npc_santonio_07c");
        singleString = false;
        exit;
    }
    
    if (x == 960 && y == 208)
    {
        type = NPC_TYPE_SHOPKEEP;
        specialID = 201;
        canMove = false;
        str1 = scrString("npc_santonio_08");
        exit;
    }
    
    if (x == 944 && y == 112)
    {
        type = NPC_TYPE_WOMAN;
        str1 = scrString("npc_santonio_09");
        exit;
    }
    
    if (x == 1840 && y == 736)
    {
        type = NPC_TYPE_COWBOY;
        specialID = 1400;
        canMove = false;
        str1 = "";
        exit;
    }
    
    if (x == 2032 && y == 736)
    {
        type = NPC_TYPE_DEMON;
        specialID = 1401;
        str1 = "";
        exit;
    }
    
    if (x == 2016 && y == 784)
    {
        type = NPC_TYPE_SHERIFF_BARS;
        canMove = false;
        specialID = 1402;
        str1 = "";
        exit;
    }
    
    if (x == 2032 && y == 784)
    {
        type = NPC_TYPE_SHERIFF_BARS;
        canMove = false;
        specialID = 1402;
        str1 = "";
        exit;
    }
    
    if (x == 2192 && y == 560)
    {
        type = NPC_TYPE_COWBOY_2;
        canMove = false;
        str1 = scrString("npc_santonio_10");
        exit;
    }
    
    if (x == 2400 && y == 576)
    {
        type = NPC_TYPE_COWBOY;
        specialID = 100000;
        canMove = false;
        str1 = scrString("npc_santonio_11");
        exit;
    }
    
    if (x == 2336 && y == 576)
    {
        type = NPC_TYPE_LADY;
        str1 = scrString("npc_santonio_12");
        exit;
    }
    
    if (x == 2304 && y == 512)
    {
        type = NPC_TYPE_WOMAN_2;
        canMove = false;
        str1 = "";
        exit;
    }
    
    if (x == 2304 && y == 528)
    {
        type = NPC_TYPE_INVISIBLE;
        canMove = false;
        str1 = scrString("npc_santonio_13");
        exit;
    }
    
    if (x == 2368 && y == 512)
    {
        type = NPC_TYPE_WOMAN;
        canMove = false;
        str1 = "";
        exit;
    }
    
    if (x == 1120 && y == 704)
    {
        type = NPC_TYPE_CHILD;
        specialID = 10300;
        convoID = 24;
        canMove = false;
        dir = 0;
        exit;
    }
    
    if (x == 736 && y == 992)
    {
        type = NPC_TYPE_COWBOY;
        canMove = false;
        str1 = scrString("npc_bridge_01");
        exit;
    }
    
    if (x == 704 && y == 976)
    {
        type = NPC_TYPE_WOMAN;
        convoID = 2;
        canMove = false;
        exit;
    }
    
    if (x == 1184 && y == 848)
    {
        type = NPC_TYPE_COWBOY;
        canMove = false;
        exit;
    }
    
    if (x == 1104 && y == 912)
    {
        type = NPC_TYPE_WOMAN;
        canMove = false;
        str1 = scrString("npc_bridge_02");
        exit;
    }
    
    if (x == 224 && y == 592)
    {
        type = NPC_TYPE_WOMAN;
        specialID = 301;
        str1 = scrString("npc_heston_01");
        exit;
    }
    
    if (x == 256 && y == 560)
    {
        type = NPC_TYPE_SIGN;
        canMove = false;
        str1 = scrString("npc_heston_02");
        exit;
    }
    
    if (x == 64 && y == 464)
    {
        hestonDemon = true;
        type = NPC_TYPE_DEMON;
        canMove = false;
        canTurn = false;
        dir = 2;
        str1 = scrString("npc_heston_03");
        exit;
    }
    
    if (x == 48 && y == 464)
    {
        type = NPC_TYPE_COWBOY;
        specialID = 302;
        canMove = false;
        dir = 3;
        str1 = scrString("npc_heston_04");
        exit;
    }
    
    if (x == 288 && y == 512)
    {
        hestonDemon = true;
        type = NPC_TYPE_DEMON;
        str1 = scrString("npc_heston_05");
        exit;
    }
    
    if (x == 128 && y == 416)
    {
        hestonDemon = true;
        type = NPC_TYPE_DEMON;
        canMove = false;
        convoID = 19;
        exit;
    }
    
    if (x == 416 && y == 384)
    {
        hestonDemon = true;
        type = NPC_TYPE_DEMON;
        canMove = false;
        str1 = scrString("npc_heston_06");
        exit;
    }
    
    if (x == 224 && y == 400)
    {
        hestonDemon = true;
        type = NPC_TYPE_DEMON;
        specialID = 300;
        convoID = 13;
        canMove = false;
        exit;
    }
    
    if (x == 3552 && y == 144)
    {
        type = NPC_TYPE_COWBOY;
        dir = 3;
        canMove = false;
        str1 = scrString("npc_heston_07");
        exit;
    }
    
    if (x == 3344 && y == 144)
    {
        specialID = 303;
        type = NPC_TYPE_COWBOY;
        dir = 0;
        canMove = false;
        str1 = scrString("npc_heston_08");
        exit;
    }
    
    if (x == 3584 && y == 128)
    {
        type = NPC_TYPE_LADY;
        dir = 1;
        canMove = false;
        str1 = scrString("npc_heston_09");
        exit;
    }
    
    if (x == 3456 && y == 64)
    {
        type = NPC_TYPE_SHOPKEEP;
        dir = 1;
        canMove = false;
        str1 = "";
        exit;
    }
    
    if (x == 3456 && y == 80)
    {
        specialID = 304;
        type = NPC_TYPE_INVISIBLE;
        canMove = false;
        str1 = scrString("npc_heston_10");
        exit;
    }
    
    if (x == 96 && y == 912)
    {
        type = NPC_TYPE_SIGN;
        canMove = false;
        str1 = scrString("npc_auster_01");
        exit;
    }
    
    if (x == 96 && y == 848)
    {
        type = NPC_TYPE_COWBOY;
        str1 = scrString("npc_auster_02");
        exit;
    }
    
    if (x == 224 && y == 880)
    {
        type = NPC_TYPE_COWBOY_2;
        canMove = false;
        str1 = scrString("npc_auster_03");
        exit;
    }
    
    if (x == 320 && y == 784)
    {
        type = NPC_TYPE_SHOPKEEP;
        str1 = scrString("npc_auster_04");
        exit;
    }
    
    if (x == 448 && y == 912)
    {
        type = NPC_TYPE_WOMAN;
        str1 = scrString("npc_auster_05");
        exit;
    }
    
    if (x == 432 && y == 768)
    {
        type = NPC_TYPE_COWBOY;
        specialID = 401;
        convoID = 14;
        canMove = false;
        exit;
    }
    
    if (x == 1792 && y == 592)
    {
        type = NPC_TYPE_COWBOY;
        dir = 2;
        specialID = 402;
        canMove = false;
        str1 = scrString("npc_auster_06");
        exit;
    }
    
    if (x == 2000 && y == 512)
    {
        type = NPC_TYPE_WOMAN;
        dir = 2;
        specialID = 403;
        canMove = false;
        str1 = scrString("npc_auster_07");
        exit;
    }
    
    if (x == 3424 && y == 352)
    {
        type = NPC_TYPE_NUN;
        str1 = scrString("npc_auster_08");
        exit;
    }
    
    if (x == 3552 && y == 336)
    {
        type = NPC_TYPE_COWBOY;
        str1 = scrString("npc_auster_09");
        exit;
    }
    
    if (x == 3456 && y == 288)
    {
        type = NPC_TYPE_PRIEST;
        dir = 1;
        canMove = false;
        str1 = scrString("npc_auster_10");
        exit;
    }
    
    if (x == 3328 && y == 272)
    {
        type = NPC_TYPE_PRIEST;
        str1 = scrString("npc_auster_10");
        exit;
    }
    
    if (x == 224 && y == 1376)
    {
        type = NPC_TYPE_SOLDIER;
        canMove = false;
        str1 = scrString("npc_fortjason_01");
        specialID = 501;
        exit;
    }
    
    if (x == 240 && y == 1376)
    {
        type = NPC_TYPE_LEO;
        convoID = 6;
        canMove = false;
        specialID = 502;
        exit;
    }
    
    if (x == 256 && y == 1376)
    {
        type = NPC_TYPE_SOLDIER_2;
        canMove = false;
        str1 = scrString("npc_fortjason_02");
        specialID = 501;
        exit;
    }
    
    if (x == 272 && y == 1376)
    {
        type = NPC_TYPE_SOLDIER;
        canMove = false;
        str1 = scrString("npc_fortjason_02");
        specialID = 501;
        exit;
    }
    
    if (x == 256 && y == 1296)
    {
        type = NPC_TYPE_SOLDIER_2;
        str1 = scrString("npc_fortjason_03");
        exit;
    }
    
    if (x == 256 && y == 1232)
    {
        type = NPC_TYPE_SIGN;
        canMove = false;
        str1 = scrString("npc_fortjason_04a");
        str2 = scrString("npc_fortjason_04b");
        str3 = scrString("npc_fortjason_04c");
        singleString = false;
        exit;
    }
    
    if (x == 128 && y == 1248)
    {
        type = NPC_TYPE_SOLDIER;
        str1 = scrString("npc_fortjason_05");
        exit;
    }
    
    if (x == 96 && y == 1184)
    {
        type = NPC_TYPE_SOLDIER;
        canMove = false;
        str1 = scrString("npc_fortjason_06");
        exit;
    }
    
    if (x == 240 && y == 1168)
    {
        type = NPC_TYPE_SOLDIER;
        str1 = scrString("npc_fortjason_07");
        exit;
    }
    
    if (x == 352 && y == 1248)
    {
        type = NPC_TYPE_SOLDIER_2;
        canMove = false;
        dir = 3;
        str1 = scrString("npc_fortjason_08");
        exit;
    }
    
    if (x == 368 && y == 1248)
    {
        type = NPC_TYPE_SOLDIER;
        canMove = false;
        dir = 2;
        str1 = scrString("npc_fortjason_09");
        exit;
    }
    
    if (x == 1952 && y == 1184)
    {
        type = NPC_TYPE_SIGN;
        canMove = false;
        str1 = scrString("npc_riovalle_01");
        exit;
    }
    
    if (x == 1792 && y == 1056)
    {
        type = NPC_TYPE_DOG;
        convoID = 41;
        exit;
    }
    
    if (x == 1968 && y == 1024)
    {
        type = NPC_TYPE_WOMAN;
        str1 = scrString("npc_riovalle_02");
        exit;
    }
    
    if (x == 2080 && y == 1008)
    {
        type = NPC_TYPE_OLD_MAN_LAYING;
        canMove = false;
        str1 = scrString("npc_riovalle_03");
        exit;
    }
    
    if (x == 2192 && y == 1008)
    {
        type = NPC_TYPE_WOMAN;
        specialID = 6000;
        canMove = false;
        convoID = 15;
    }
    
    if (x == 2048 && y == 1168)
    {
        type = NPC_TYPE_OUTLAW;
        convoID = 20;
        exit;
    }
    
    if (x == 1888 && y == 1008)
    {
        type = NPC_TYPE_SHOPKEEP_2;
        convoID = 7;
        canMove = false;
        exit;
    }
    
    if (x == 3392 && y == 592)
    {
        type = NPC_TYPE_OLD_MAN_2;
        convoID = 40;
        canMove = false;
        exit;
    }
    
    if (x == 3312 && y == 512)
    {
        type = NPC_TYPE_SOLDIER_2;
        specialID = 6400;
        canMove = false;
        dir = 3;
        str1 = scrString("npc_riovalle_04");
        exit;
    }
    
    if (x == 3472 && y == 560)
    {
        type = NPC_TYPE_WOMAN_2;
        canMove = false;
        dir = 3;
        str1 = scrString("npc_riovalle_05");
        exit;
    }
    
    if (x == 3504 && y == 560)
    {
        type = NPC_TYPE_COWBOY;
        canMove = false;
        dir = 2;
        str1 = scrString("npc_riovalle_06");
        exit;
    }
    
    if (x == 3424 && y == 480)
    {
        type = NPC_TYPE_LADY_2;
        specialID = 6401;
        canMove = false;
        dir = 1;
        str1 = scrString("npc_riovalle_07");
        exit;
    }
    
    if (x == 3568 && y == 496)
    {
        type = NPC_TYPE_LADY;
        specialID = 6402;
        canMove = false;
        dir = 1;
        str1 = scrString("npc_riovalle_08");
        exit;
    }
    
    if (x == 3536 && y == 512)
    {
        type = NPC_TYPE_OLD_MAN;
        specialID = 6403;
        canMove = false;
        dir = 1;
        str1 = scrString("npc_riovalle_09");
        exit;
    }
    
    if (x == 3600 && y == 528)
    {
        type = NPC_TYPE_OUTLAW;
        specialID = 6404;
        canMove = false;
        dir = 2;
        convoID = 33;
    }
    
    if (x == 3328 && y == 592)
    {
        type = NPC_TYPE_SHOPKEEP;
        canMove = false;
        str1 = "";
        exit;
    }
    
    if (x == 3552 && y == 592)
    {
        type = NPC_TYPE_INVISIBLE;
        dir = 2;
        canMove = false;
        str1 = scrString("npc_riovalle_10");
        exit;
    }
    
    if (x == 3568 && y == 592)
    {
        type = NPC_TYPE_WOMAN_2;
        dir = 2;
        canMove = false;
        str1 = "";
        exit;
    }
    
    if (x == 1568 && y == 1648)
    {
        specialID = 11700;
        type = NPC_TYPE_NUN;
        str1 = scrString("npc_angelina_01");
        exit;
    }
    
    if (x == 1520 && y == 1456)
    {
        specialID = 11701;
        type = NPC_TYPE_NUN;
        str1 = scrString("npc_angelina_02");
        exit;
    }
    
    if (x == 1408 && y == 1456)
    {
        specialID = 11702;
        type = NPC_TYPE_NUN;
        str1 = scrString("npc_angelina_03");
        dir = 0;
        canMove = false;
        exit;
    }
    
    if (x == 1616 && y == 1488)
    {
        specialID = 11703;
        type = NPC_TYPE_SHOPKEEP;
        str1 = scrString("npc_angelina_04");
        dir = 0;
        canMove = false;
    }
    
    if (x == 1504 && y == 1376)
    {
        specialID = 11704;
        type = NPC_TYPE_PRIEST;
        convoID = 9;
        canMove = false;
        exit;
    }
    
    if (x == 2544 && y == 1536)
    {
        type = NPC_TYPE_COWBOY_2;
        str1 = scrString("npc_elpasaje_01");
        str2 = "";
        str3 = "";
        exit;
    }
    
    if (x == 2336 && y == 1344)
    {
        type = NPC_TYPE_SHOPKEEP_2;
        canMove = false;
        str1 = scrString("npc_elpasaje_02");
        exit;
    }
    
    if (x == 2704 && y == 1456)
    {
        type = NPC_TYPE_SHOPKEEP;
        canMove = false;
        convoID = 43;
        exit;
    }
    
    if (x == 2384 && y == 1568)
    {
        type = NPC_TYPE_COWBOY;
        canMove = false;
        str1 = scrString("npc_elpasaje_03");
        exit;
    }
    
    if (x == 2656 && y == 1568)
    {
        type = NPC_TYPE_LADY_2;
        canMove = false;
        str1 = scrString("npc_elpasaje_04");
        exit;
    }
    
    if (x == 2416 && y == 1440)
    {
        type = NPC_TYPE_DOG;
        convoID = 42;
        exit;
    }
    
    if (x == 2512 && y == 1456)
    {
        type = NPC_TYPE_CHILD;
        dir = 0;
        canMove = false;
        str1 = scrString("npc_elpasaje_05");
        exit;
    }
    
    if (x == 2672 && y == 1312)
    {
        type = NPC_TYPE_COWBOY;
        canMove = false;
        convoID = 27;
        exit;
    }
    
    if (x == 2512 && y == 1376)
    {
        type = NPC_TYPE_WOMAN;
        canMove = false;
        str1 = scrString("npc_elpasaje_06");
        exit;
    }
    
    if (x == 2576 && y == 496)
    {
        type = NPC_TYPE_OLD_MAN;
        convoID = 21;
        canMove = false;
        dir = 1;
        exit;
    }
    
    if (x == 1376 && y == 496)
    {
        type = NPC_TYPE_SIGN;
        canMove = false;
        str1 = scrString("npc_lawbuck_01a");
        str2 = scrString("npc_lawbuck_01b");
        str3 = "";
        singleString = false;
        exit;
    }
    
    if (x == 1344 && y == 352)
    {
        type = NPC_TYPE_COWBOY;
        str1 = scrString("npc_lawbuck_02");
        str2 = "";
        str3 = "";
        exit;
    }
    
    if (x == 1168 && y == 400)
    {
        type = NPC_TYPE_OLD_MAN;
        str1 = scrString("npc_lawbuck_03");
        exit;
    }
    
    if (x == 1120 && y == 480)
    {
        type = NPC_TYPE_WOMAN_2;
        str1 = scrString("npc_lawbuck_04");
        exit;
    }
    
    if (x == 1280 && y == 176)
    {
        type = NPC_TYPE_CHILD;
        str1 = scrString("npc_lawbuck_05");
        exit;
    }
    
    if (x == 1248 && y == 144)
    {
        type = NPC_TYPE_DOG;
        convoID = 44;
        exit;
    }
    
    if (x == 1408 && y == 96)
    {
        type = NPC_TYPE_COWBOY_2;
        str1 = scrString("npc_lawbuck_06");
        exit;
    }
    
    if (x == 2368 && y == 736)
    {
        type = NPC_TYPE_COWBOY;
        str1 = scrString("npc_lawbuck_07");
        exit;
    }
    
    if (x == 3376 && y == 800)
    {
        type = NPC_TYPE_WOMAN;
        str1 = scrString("npc_lawbuck_08");
        exit;
    }
    
    if (x == 3344 && y == 784)
    {
        type = NPC_TYPE_ANGEL;
        canMove = false;
        dir = 1;
        str1 = scrString("npc_lawbuck_09");
        exit;
    }
    
    if (x == 3328 && y == 816)
    {
        type = NPC_TYPE_COWBOY;
        canMove = false;
        dir = 0;
        str1 = scrString("npc_lawbuck_10");
        exit;
    }
    
    if (x == 3568 && y == 800)
    {
        type = NPC_TYPE_SOLDIER_2;
        canMove = false;
        dir = 1;
        str1 = scrString("npc_lawbuck_11");
        exit;
    }
    
    if (x == 3584 && y == 832)
    {
        type = NPC_TYPE_SOLDIER;
        canMove = false;
        dir = 0;
        str1 = scrString("npc_lawbuck_12");
        exit;
    }
    
    if (x == 3456 && y == 736)
    {
        type = NPC_TYPE_SHOPKEEP_2;
        canMove = false;
        dir = 1;
        exit;
    }
    
    if (x == 768 && y == 1680)
    {
        type = NPC_TYPE_NUN;
        str1 = scrString("npc_cactus_01");
        exit;
    }
    
    if (x == 656 && y == 1632)
    {
        type = NPC_TYPE_NUN;
        str1 = scrString("npc_cactus_02");
        exit;
    }
    
    if (x == 720 && y == 1440)
    {
        type = NPC_TYPE_ELDER_SHAMAN;
        canMove = false;
        convoID = 10;
        exit;
    }
    
    if (x == 1120 && y == 1440)
    {
        type = NPC_TYPE_CHILD;
        canMove = false;
        convoID = 11;
        exit;
    }
    
    if (x == 1168 && y == 1680)
    {
        type = NPC_TYPE_DOOR;
        str1 = "";
        str2 = scrString("npc_cactus_03");
        str3 = "";
        singleString = false;
        exit;
    }
    
    if (x == 1056 && y == 1632)
    {
        type = NPC_TYPE_DOG;
        str1 = scrString("npc_cactus_04");
        exit;
    }
    
    if (x == 2592 && y == 1136)
    {
        type = NPC_TYPE_DEMON;
        str1 = scrString("npc_agartha_01");
        exit;
    }
    else if (x == 2480 && y == 976)
    {
        type = NPC_TYPE_DEMON;
        str1 = scrString("npc_agartha_02");
        exit;
    }
    else if (x == 2336 && y == 1040)
    {
        type = NPC_TYPE_DEMON;
        str1 = scrString("npc_agartha_03");
        exit;
    }
    
    if (x == 2960 && y == 768)
    {
        type = NPC_TYPE_DEMON;
        str1 = scrString("npc_agartha_04");
        exit;
    }
    
    if (x == 3168 && y == 784)
    {
        type = NPC_TYPE_DEMON;
        str1 = scrString("npc_agartha_05");
        exit;
    }
    
    if (x == 3072 && y == 736)
    {
        type = NPC_TYPE_DEMON;
        canMove = false;
        dir = 1;
        exit;
    }
    
    if (x == 3072 && y == 752)
    {
        type = NPC_TYPE_INVISIBLE;
        visible = false;
        canMove = false;
        str1 = scrString("npc_agartha_06");
        exit;
    }
    
    if (x == 3184 && y == 720)
    {
        type = NPC_TYPE_DEMON;
        dir = 2;
        canMove = false;
        str1 = scrString("npc_agartha_07");
        exit;
    }
    
    if (x == 3440 && y == 1200)
    {
        type = NPC_TYPE_NUN;
        canMove = false;
        convoID = 12;
        exit;
    }
    
    if (x == 1488 && y == 1200)
    {
        type = NPC_TYPE_DEMON;
        canMove = false;
        convoID = 26;
        exit;
    }
    
    if (x == 1856 && y == 80)
    {
        type = NPC_TYPE_ANGEL;
        canMove = false;
        exit;
    }
    
    if (x == 1968 && y == 80)
    {
        type = NPC_TYPE_SHOPKEEP;
        canMove = false;
        exit;
    }
    
    if (x == 1968 && y == 96)
    {
        type = NPC_TYPE_INVISIBLE;
        canMove = false;
        str1 = scrString("npc_cloud9_01");
        exit;
    }
    
    if (x == 1888 && y == 112)
    {
        type = NPC_TYPE_ANGEL;
        canMove = false;
        dir = 0;
        str1 = scrString("npc_cloud9_02");
        exit;
    }
    
    if (x == 1776 && y == 112)
    {
        type = NPC_TYPE_ANGEL;
        str1 = scrString("npc_cloud9_03");
        exit;
    }
    
    if (x == 2016 && y == 144)
    {
        type = NPC_TYPE_ANGEL;
        canMove = false;
        dir = 3;
        str1 = scrString("npc_cloud9_04");
        exit;
    }
    
    if (x == 2048 && y == 144)
    {
        type = NPC_TYPE_WOMAN_2;
        canMove = false;
        dir = 2;
        str1 = scrString("npc_cloud9_05");
        exit;
    }
    
    if (x == 1856 && y == 16)
    {
        type = NPC_TYPE_ANGEL;
        canMove = false;
        dir = 2;
        str1 = scrString("npc_cloud9_06");
        exit;
    }
    
    if (x == 1984 && y == 32)
    {
        type = NPC_TYPE_ANGEL;
        str1 = scrString("npc_cloud9_07");
        exit;
    }
    
    if (x == 3072 && y == 64)
    {
        type = NPC_TYPE_SHOPKEEP;
        canMove = false;
        exit;
    }
    
    if (x == 3072 && y == 288)
    {
        type = NPC_TYPE_WOMAN;
        canMove = false;
        exit;
    }
    
    if (x == 2992 && y == 368)
    {
        type = NPC_TYPE_SOLDIER_2;
        dir = 0;
        str1 = scrString("npc_shop_01");
        exit;
    }
    
    if (x == 3168 && y == 592)
    {
        type = NPC_TYPE_WOMAN;
        dir = 2;
        canMove = false;
        exit;
    }
    
    if (x == 2576 && y == 288)
    {
        type = NPC_TYPE_COWBOY;
        dir = 3;
        canMove = false;
        exit;
    }
    
    if (x == 2192 && y == 144)
    {
        type = NPC_TYPE_SHOPKEEP;
        dir = 3;
        canMove = false;
        exit;
    }
    
    if (x == 2192 && y == 144)
    {
        type = NPC_TYPE_SHOPKEEP;
        dir = 3;
        canMove = false;
        exit;
    }
}

if (room == rm12_CowboysDun)
{
    if (x == 160 && y == 304)
    {
        type = NPC_TYPE_CHILD;
        specialID = 10600;
        convoID = 23;
        canMove = false;
        dir = 1;
        exit;
    }
    
    if (x == 2288 && y == 272)
    {
        type = NPC_TYPE_LEO;
        convoID = 3;
        exit;
    }
    
    if (x == 1280 && y == 512)
    {
        type = NPC_TYPE_COWBOY;
        canMove = false;
        str1 = scrString("npc_dungeon_01");
        exit;
    }
    
    if (x == 1280 && y == 240)
    {
        type = NPC_TYPE_COWBOY;
        canMove = false;
        str1 = scrString("npc_dungeon_02");
        str2 = "";
        str3 = "";
        exit;
    }
    
    if (x == 1328 && y == 240)
    {
        type = NPC_TYPE_OLD_MAN;
        canMove = false;
        str1 = scrString("npc_dungeon_03");
        str2 = "";
        str3 = "";
        exit;
    }
    
    if (x == 1776 && y == 240)
    {
        type = NPC_TYPE_SKELETON;
        canMove = false;
        convoID = 32;
        exit;
    }
    
    if (x == 2048 && y == 512)
    {
        type = NPC_TYPE_COWBOY;
        canMove = false;
        str1 = scrString("npc_dungeon_04");
        str2 = "";
        str3 = "";
        exit;
    }
    
    if (x == 3728 && y == 128)
    {
        type = NPC_TYPE_ANGEL;
        convoID = 4;
        canMove = false;
        dir = 3;
        exit;
    }
    
    if (x == 3728 && y == 144)
    {
        type = NPC_TYPE_ANGEL;
        convoID = 5;
        canMove = false;
        dir = 3;
        exit;
    }
    
    if (x == 288 && y == 1680)
    {
        type = NPC_TYPE_WOMAN;
        specialID = 11400;
        convoID = 8;
        canMove = false;
        dir = 0;
        exit;
    }
    
    if (x == 272 && y == 1664)
    {
        type = NPC_TYPE_OUTLAW;
        specialID = 11401;
        canMove = false;
        dir = 3;
        str1 = scrString("npc_dungeon_05");
        exit;
    }
    
    if (x == 304 && y == 1664)
    {
        type = NPC_TYPE_OUTLAW;
        specialID = 11402;
        canMove = false;
        dir = 2;
        str1 = scrString("npc_dungeon_06");
        exit;
    }
    
    if (x == 176 && y == 1392)
    {
        type = NPC_TYPE_DOOR;
        canMove = false;
        str1 = scrString("npc_dungeon_07");
        exit;
    }
    
    if (x == 3440 && y == 1872)
    {
        type = NPC_TYPE_NUN;
        dir = 1;
        canMove = false;
        str1 = scrString("npc_dungeon_08");
        exit;
    }
    
    if (x == 3744 && y == 960)
    {
        type = NPC_TYPE_ELDER_SHAMAN;
        canMove = false;
        convoID = 22;
        exit;
    }
    
    if (x == 3488 && y == 1712)
    {
        type = NPC_TYPE_ELDER_SHAMAN;
        canMove = false;
        visible = false;
        str1 = scrStringManual("game_meta_message_12_hidden", 0);
        exit;
    }
    
    if (x == 768 && y == 1536)
    {
        type = NPC_TYPE_ANGEL;
        specialID = 13500;
        convoID = 25;
        dir = 1;
        canMove = false;
        exit;
    }
    
    if (x == 1504 && y == 3040)
    {
        type = NPC_TYPE_ANGEL;
        canMove = false;
        dir = 3;
        str1 = scrString("npc_dungeon_10");
        exit;
    }
    
    if (x == 1504 && y == 3056)
    {
        type = NPC_TYPE_ANGEL;
        canMove = false;
        dir = 3;
        str1 = scrString("npc_dungeon_11");
        exit;
    }
    
    if (x == 1552 && y == 3040)
    {
        type = NPC_TYPE_DEMON;
        canMove = false;
        dir = 2;
        str1 = scrString("npc_dungeon_12");
        exit;
    }
    
    if (x == 1552 && y == 3056)
    {
        type = NPC_TYPE_DEMON;
        canMove = false;
        dir = 2;
        str1 = scrString("npc_dungeon_13");
        exit;
    }
}
