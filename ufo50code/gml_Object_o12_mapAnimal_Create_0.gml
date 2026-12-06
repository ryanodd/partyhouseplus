event_inherited();
depth = 101;
image_speed = 0.1;
name = "ANIMAL";
skill1 = "SKILL1";
skill2 = "SKILL2";
s1_str1 = "";
s1_str2 = "";
s1_str3 = "";
s2_str1 = "";
s2_str2 = "";
s2_str3 = "";
no_str1 = "";
no_str2 = "";
no_str3 = "";
ANIMAL_ID_RABBIT = 0;
ANIMAL_ID_BAT = 1;
ANIMAL_ID_COYOTE = 2;
ANIMAL_ID_HAWK = 3;
ANIMAL_ID_HORSE = 4;
ANIMAL_ID_TORTOISE = 5;
ANIMAL_ID_SNAKE = 6;
ANIMAL_ID_LIZARD = 7;
ANIMAL_ID_WOLF = 9;
ANIMAL_ID_EAGLE = 10;
type = NPC_TYPE_RABBIT;
animalID = 0;
convoID = 0;
convo = 0;
str1 = "GREETINGS, STRANGER.";
str2 = "";
str3 = "";
shaman = -1;
dog = -1;
fadeOut = false;
kill = false;
startBattle = false;
startWarp = false;
dir = 1;
moveDir = -1;
walkAnimToggle = 0;
alarm[0] = 20;
wanderCountMax = 4;
wanderCount = wanderCountMax;
canMove = true;
moveTimer = 0;
deltaX = 0;
deltaY = 0;

if (room == rm12_CowboysMap)
{
    if (x == 2032 && y == 2016)
    {
        type = NPC_TYPE_RABBIT;
        animalID = ANIMAL_ID_RABBIT;
        name = scrString("animal_rabbit");
        skill1 = "HEAL";
        skill2 = "FORAGE";
        s1_str1 = scrString("animal_rabbit_01");
        s2_str1 = scrString("animal_rabbit_02");
        no_str1 = scrString("animal_rabbit_03");
    }
    else if (x == 2864 && y == 1040)
    {
        type = NPC_TYPE_COYOTE;
        animalID = ANIMAL_ID_COYOTE;
        name = scrString("animal_coyote");
        skill1 = "HOWL";
        skill2 = "FANG";
        s1_str1 = scrString("animal_coyote_01");
        s2_str1 = scrString("animal_coyote_02");
        no_str1 = scrString("animal_coyote_03");
    }
    else if (x == 1552 && y == 1168)
    {
        type = NPC_TYPE_TORTOISE;
        animalID = ANIMAL_ID_TORTOISE;
        name = scrString("animal_tortoise");
        skill1 = "SHIELD";
        skill2 = "SNAP";
        s1_str1 = scrString("animal_tortoise_01");
        s2_str1 = scrString("animal_tortoise_02");
        no_str1 = scrString("animal_tortoise_03");
    }
    else if (x == 1920 && y == 240)
    {
        type = NPC_TYPE_WOLF;
        animalID = ANIMAL_ID_WOLF;
        name = scrString("animal_wolf");
        skill1 = "HEAL2";
        skill2 = "CRUSH";
        s1_str1 = scrString("animal_wolf_01");
        s2_str1 = scrString("animal_wolf_02");
        no_str1 = scrString("animal_wolf_03");
    }
    else if (x == 608 && y == 1408)
    {
        type = NPC_TYPE_EAGLE;
        animalID = ANIMAL_ID_EAGLE;
        name = scrString("animal_eagle");
        skill1 = "REVIVE";
        skill2 = "FLURRY";
        s1_str1 = scrString("animal_eagle_01");
        s2_str1 = scrString("animal_eagle_02");
        no_str1 = scrString("animal_eagle_03");
    }
}
else if (room == rm12_Cowboys)
{
    if (x == 2192 && y == 960)
    {
        type = 0;
        animalID = ANIMAL_ID_HORSE;
        canMove = false;
        name = scrString("animal_horse");
        skill1 = "GALLOP";
        skill2 = "KICK";
        s1_str1 = scrString("animal_horse_01");
        s2_str1 = scrString("animal_horse_02");
        no_str1 = scrString("animal_horse_03");
    }
}
else if (room == rm12_CowboysDun)
{
    if (x == 208 && y == 512)
    {
        type = NPC_TYPE_BAT;
        animalID = ANIMAL_ID_BAT;
        name = scrString("animal_bat");
        skill1 = "FLAP";
        skill2 = "LEECH";
        s1_str1 = scrString("animal_bat_01");
        s2_str1 = scrString("animal_bat_02");
        no_str1 = scrString("animal_bat_03");
    }
    else if (x == 3232 && y == 128)
    {
        type = NPC_TYPE_HAWK;
        animalID = ANIMAL_ID_HAWK;
        name = scrString("animal_hawk");
        skill1 = "HAWKEYE";
        skill2 = "GUST";
        s1_str1 = scrString("animal_hawk_01");
        s2_str1 = scrString("animal_hawk_02");
        no_str1 = scrString("animal_hawk_03");
    }
    else if (x == 3776 && y == 2656)
    {
        type = NPC_TYPE_SNAKE;
        animalID = ANIMAL_ID_SNAKE;
        name = scrString("animal_snake");
        skill1 = "ANTI";
        skill2 = "SQUEEZE";
        s1_str1 = scrString("animal_snake_01");
        s2_str1 = scrString("animal_snake_02");
        no_str1 = scrString("animal_snake_03");
    }
    else if (x == 288 && y == 2560)
    {
        type = NPC_TYPE_LIZARD;
        animalID = ANIMAL_ID_LIZARD;
        name = scrString("animal_lizard");
        skill1 = "REGEN";
        skill2 = "CAMO";
        s1_str1 = scrString("animal_lizard_01");
        s2_str1 = scrString("animal_lizard_02");
        no_str1 = scrString("animal_lizard_03");
    }
}
