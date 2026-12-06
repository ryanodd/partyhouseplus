if (initialized)
    exit;

if (!instance_exists(o12__Game))
    exit;

initialized = true;

if (room == rm12_CowboysMap)
{
    if (x == 3200 && y == 1328)
    {
        chestID = 240;
        item = "j EAGLE";
        visible = false;
        exit;
    }
    
    if (x == 1136 && y == 1248)
    {
        chestID = 241;
        item = "DOGTREAT A";
        visible = false;
        exit;
    }
    
    if (x == 2032 && y == 1600)
    {
        chestID = 242;
        item = "FEATHER";
        visible = false;
        exit;
    }
}

if (room == rm12_Cowboys)
{
    if (x == 2912 && y == 1152)
    {
        chestID = 200;
        item = "DOGTREAT D";
        exit;
    }
    
    if (x == 2912 && y == 1376)
    {
        chestID = 201;
        item = "HOLYWATER";
        exit;
    }
    
    if (x == 2912 && y == 1392)
    {
        chestID = 202;
        item = "ANTIDOTE";
        exit;
    }
    
    if (x == 3600 && y == 272)
    {
        chestID = 220;
        item = "b 4BARREL";
        exit;
    }
    
    if (x == 1808 && y == 1104)
    {
        chestID = 221;
        item = o12__Game.MONEY_SYMBOL + "1000";
        visible = false;
        exit;
    }
    
    if (x == 976 && y == 272)
    {
        chestID = 222;
        item = "BANDAGE";
        visible = false;
        exit;
    }
    
    if (x == 112 && y == 1056)
    {
        chestID = 223;
        item = "HOLYWATER";
        visible = false;
        exit;
    }
    
    if (x == 1200 && y == 1200)
    {
        chestID = 230;
        item = "DOGTREAT D";
        exit;
    }
    
    if (x == 2208 && y == 1280)
    {
        chestID = 231;
        item = "RUBY";
        visible = false;
        exit;
    }
    
    if (x == 1600 && y == 1360)
    {
        chestID = 210;
        item = o12__Game.MONEY_SYMBOL + "333";
        exit;
    }
    
    if (x == 1616 && y == 1360)
    {
        chestID = 211;
        item = o12__Game.MONEY_SYMBOL + "333";
        exit;
    }
    
    if (x == 2560 && y == 608)
    {
        chestID = 213;
        item = "DOGTREAT A";
        visible = false;
        exit;
    }
    
    if (x == 704 && y == 1440)
    {
        chestID = 120;
        item = "HORSESHOE";
        exit;
    }
}

if (x == 448 && y == 528)
{
    chestID = 10;
    item = "i WORN";
    exit;
}

if (x == 608 && y == 144)
{
    chestID = 11;
    item = o12__Game.MONEY_SYMBOL + "100";
    exit;
}

if (x == 752 && y == 128)
{
    chestID = 12;
    item = "BANDAGE";
    exit;
}

if (x == 752 && y == 144)
{
    chestID = 14;
    item = "ANTIDOTE";
    exit;
}

if (x == 864 && y == 80)
{
    chestID = 15;
    item = "IRON ORE";
    exit;
}

if (x == 1008 && y == 496)
{
    chestID = 16;
    item = "a PEPPRBOX";
    exit;
}

if (x == 912 && y == 544)
{
    chestID = 17;
    item = "TOOLBOX";
    exit;
}

if (x == 352 && y == 784)
{
    chestID = 21;
    item = "j WOOD";
    exit;
}

if (x == 336 && y == 144)
{
    chestID = 22;
    item = "BEDROLLS";
    visible = false;
    exit;
}

if (x == 1232 && y == 512)
{
    chestID = 90;
    item = o12__Game.MONEY_SYMBOL + "50";
    exit;
}

if (x == 1232 && y == 112)
{
    chestID = 91;
    item = "SILVER";
    exit;
}

if (x == 1872 && y == 80)
{
    chestID = 92;
    item = o12__Game.MONEY_SYMBOL + "100";
    exit;
}

if (x == 1872 && y == 96)
{
    chestID = 93;
    item = "c LONGRIFL";
    exit;
}

if (x == 1872 && y == 112)
{
    chestID = 94;
    item = "ROOTBEER";
    exit;
}

if (x == 1680 && y == 256)
{
    chestID = 95;
    item = "f BOLO";
    exit;
}

if (x == 2640 && y == 592)
{
    chestID = 100;
    item = "g WOOL";
    exit;
}

if (x == 2640 && y == 608)
{
    chestID = 101;
    item = "OINTMENT";
    exit;
}

if (x == 2368 && y == 512)
{
    chestID = 102;
    item = o12__Game.MONEY_SYMBOL + "1500";
    exit;
}

if (x == 2144 && y == 512)
{
    chestID = 103;
    item = "EMERALD";
    exit;
}

if (x == 2032 && y == 352)
{
    chestID = 104;
    item = "LASSO";
    exit;
}

if (x == 2096 && y == 352)
{
    chestID = 105;
    item = "e DAGGER";
    exit;
}

if (x == 1968 && y == 48)
{
    chestID = 106;
    item = "BANDAGE";
    exit;
}

if (x == 2496 && y == 352)
{
    chestID = 108;
    item = "i SNAKE";
    exit;
}

if (x == 2496 && y == 112)
{
    chestID = 109;
    item = o12__Game.MONEY_SYMBOL + "139";
    exit;
}

if (x == 2224 && y == 128)
{
    chestID = 96;
    item = "EMPTY";
    exit;
}

if (x == 2560 && y == 512)
{
    chestID = 97;
    item = "HOLYWATER";
    visible = false;
    exit;
}

if (x == 3536 && y == 144)
{
    chestID = 260;
    item = "OINTMENT";
    exit;
}

if (x == 3136 && y == 144)
{
    chestID = 261;
    item = o12__Game.MONEY_SYMBOL + "890";
    exit;
}

if (x == 2976 && y == 16)
{
    chestID = 262;
    item = "BEDROLLS";
    exit;
}

if (x == 3280 && y == 1872)
{
    chestID = 150;
    item = "HOLYWATER";
    exit;
}

if (x == 3424 && y == 2032)
{
    chestID = 151;
    item = "h LEATHER";
    exit;
}

if (x == 3472 && y == 2032)
{
    chestID = 152;
    item = "RUBY";
    exit;
}

if (x == 288 && y == 2064)
{
    chestID = 30;
    item = "MEDKIT";
    exit;
}

if (x == 16 && y == 3072)
{
    chestID = 31;
    item = o12__Game.MONEY_SYMBOL + "640";
    exit;
}

if (x == 16 && y == 3088)
{
    chestID = 32;
    item = "OINTMENT";
    exit;
}

if (x == 32 && y == 2864)
{
    chestID = 33;
    item = "SALT";
    exit;
}

if (x == 208 && y == 2992)
{
    chestID = 34;
    item = "LASSO";
    exit;
}

if (x == 192 && y == 2320)
{
    chestID = 35;
    item = o12__Game.MONEY_SYMBOL + "909";
    exit;
}

if (x == 208 && y == 2304)
{
    chestID = 36;
    item = "d RATLING";
    exit;
}

if (x == 224 && y == 1648)
{
    chestID = 37;
    item = "COFFEE";
    visible = false;
    exit;
}

if (x == 480 && y == 1072)
{
    chestID = 40;
    item = o12__Game.MONEY_SYMBOL + "1400";
    exit;
}

if (x == 832 && y == 1008)
{
    chestID = 41;
    item = "f BONE";
    exit;
}

if (x == 816 && y == 864)
{
    chestID = 42;
    item = "OINTMENT";
    exit;
}

if (x == 1104 && y == 1040)
{
    chestID = 43;
    item = "DETONATOR";
    exit;
}

if (x == 3040 && y == 288)
{
    chestID = 110;
    item = "SALT";
    exit;
}

if (x == 3248 && y == 304)
{
    chestID = 111;
    item = o12__Game.MONEY_SYMBOL + "830";
    exit;
}

if (x == 2752 && y == 368)
{
    chestID = 112;
    item = "ANTIDOTE";
    exit;
}

if (x == 2720 && y == 512)
{
    chestID = 113;
    item = "BEDROLLS";
    exit;
}

if (x == 2720 && y == 592)
{
    chestID = 114;
    item = o12__Game.MONEY_SYMBOL + "1800";
    exit;
}

if (x == 3280 && y == 608)
{
    chestID = 115;
    item = "a DRAGOON";
    exit;
}

if (x == 3632 && y == 288)
{
    chestID = 116;
    item = "COFFEE";
    exit;
}

if (x == 2464 && y == 3072)
{
    chestID = 160;
    item = o12__Game.MONEY_SYMBOL + "3600";
    exit;
}

if (x == 2944 && y == 3072)
{
    chestID = 161;
    item = "f FOCUS";
    exit;
}

if (x == 2624 && y == 2528)
{
    chestID = 162;
    item = o12__Game.MONEY_SYMBOL + "390";
    exit;
}

if (x == 3248 && y == 2864)
{
    chestID = 163;
    item = "COFFEE";
    exit;
}

if (x == 3248 && y == 2880)
{
    chestID = 164;
    item = o12__Game.MONEY_SYMBOL + "4280";
    exit;
}

if (x == 3152 && y == 2912)
{
    chestID = 165;
    item = "g PONCHO";
    exit;
}

if (x == 3200 && y == 816)
{
    chestID = 130;
    item = "i MOCASIN";
    exit;
}

if (x == 2704 && y == 1520)
{
    chestID = 131;
    item = "P.PEAR";
    exit;
}

if (x == 2752 && y == 1568)
{
    chestID = 132;
    item = "HOLYWATER";
    exit;
}

if (x == 2880 && y == 1840)
{
    chestID = 140;
    item = "TOPAZ";
    exit;
}

if (x == 1072 && y == 2752)
{
    chestID = 80;
    item = "ANTIDOTE";
    exit;
}

if (x == 1088 && y == 2848)
{
    chestID = 81;
    item = "SALT";
    exit;
}

if (x == 800 && y == 2928)
{
    chestID = 82;
    item = o12__Game.MONEY_SYMBOL + "201";
    exit;
}

if (x == 800 && y == 2944)
{
    chestID = 83;
    item = "j RECURVE";
    exit;
}

if (x == 800 && y == 2960)
{
    chestID = 84;
    item = o12__Game.MONEY_SYMBOL + "1890";
    exit;
}

if (x == 544 && y == 2832)
{
    chestID = 85;
    item = "FEATHER";
    exit;
}

if (x == 1088 && y == 2304)
{
    chestID = 60;
    item = "a PEACEMKR";
    exit;
}

if (x == 704 && y == 2304)
{
    chestID = 61;
    item = "d BLITZER";
    exit;
}

if (x == 672 && y == 2304)
{
    chestID = 62;
    item = o12__Game.MONEY_SYMBOL + "1190";
    exit;
}

if (x == 688 && y == 2592)
{
    chestID = 63;
    item = "c MUSKET";
    exit;
}

if (x == 928 && y == 2400)
{
    chestID = 64;
    item = "e OBSIDIAN";
    exit;
}

if (x == 688 && y == 1968)
{
    chestID = 70;
    item = "EMPTY";
    exit;
}

if (x == 512 && y == 1936)
{
    chestID = 71;
    item = "EMPTY";
    exit;
}

if (x == 832 && y == 1840)
{
    chestID = 72;
    item = "EMPTY";
    exit;
}

if (x == 848 && y == 1840)
{
    chestID = 73;
    item = "EMPTY";
    exit;
}

if (x == 864 && y == 1840)
{
    chestID = 74;
    item = "EMPTY";
    exit;
}

if (x == 1104 && y == 2032)
{
    chestID = 75;
    item = "EMPTY";
    exit;
}

if (x == 432 && y == 2160)
{
    chestID = 76;
    item = "DOGTREAT E";
    exit;
}

if (x == 928 && y == 1536)
{
    chestID = 50;
    item = "MEDKIT";
    exit;
}

if (x == 944 && y == 1536)
{
    chestID = 51;
    item = "FEATHER";
    exit;
}

if (x == 1024 && y == 1600)
{
    chestID = 52;
    item = "HOLYWATER";
    exit;
}

if (x == 1056 && y == 1600)
{
    chestID = 53;
    item = "LASSO";
    exit;
}

if (x == 1040 && y == 1632)
{
    chestID = 54;
    item = o12__Game.MONEY_SYMBOL + "2220";
    exit;
}

if (x == 720 && y == 1568)
{
    chestID = 55;
    item = "a HELLFANG";
    exit;
}

if (x == 1616 && y == 1008)
{
    chestID = 170;
    item = "MEDKIT";
    exit;
}

if (x == 1264 && y == 1392)
{
    chestID = 171;
    item = "i MOCASIN";
    exit;
}

if (x == 1264 && y == 1408)
{
    chestID = 172;
    item = o12__Game.MONEY_SYMBOL + "3000";
    exit;
}

if (x == 2192 && y == 1200)
{
    chestID = 173;
    item = "SALT";
    exit;
}

if (x == 1216 && y == 2048)
{
    chestID = 180;
    item = "HOLYWATER";
    exit;
}

if (x == 1232 && y == 2048)
{
    chestID = 181;
    item = "b PUNTER";
    exit;
}

if (x == 1200 && y == 2400)
{
    chestID = 182;
    item = "f DIAMOND";
    exit;
}

if (x == 2208 && y == 2352)
{
    chestID = 183;
    item = o12__Game.MONEY_SYMBOL + "666";
    exit;
}

if (x == 2208 && y == 2368)
{
    chestID = 184;
    item = "LASSO";
    exit;
}

if (x == 2512 && y == 2272)
{
    chestID = 185;
    item = "h ROYAL";
    exit;
}

if (x == 2432 && y == 2112)
{
    chestID = 186;
    item = "COFFEE";
    exit;
}

if (x == 2448 && y == 2112)
{
    chestID = 187;
    item = "EMPTY";
    exit;
}

if (x == 2464 && y == 2112)
{
    chestID = 188;
    item = o12__Game.MONEY_SYMBOL + "9999";
    exit;
}

if (x == 2432 && y == 2128)
{
    chestID = 189;
    item = "RUBY";
    exit;
}

if (x == 2448 && y == 2128)
{
    chestID = 190;
    item = "g DEMON";
    exit;
}

if (x == 2464 && y == 2128)
{
    chestID = 191;
    item = "DOGTREAT D";
    exit;
}
