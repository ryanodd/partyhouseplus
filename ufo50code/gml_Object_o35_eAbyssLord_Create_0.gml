event_inherited();
scr35_EnemyInit();
scr35_EnemyDetails("ABYSS LORD", 1000, 500);
depth = 10;
generalTimer = 0;
currentDialog = 0;
attackStyle = 0;
bgFade = 0;
biteCount = 0;

repeat (3)
{
    with (instance_create(x, -64, o35_eAbyssLordGem))
    {
        gemIndex = instance_number(o35_eAbyssLordGem);
        
        switch (gemIndex)
        {
            case 1:
                name = scrString("item_ruby");
                enemy_type = 21;
                break;
            
            case 2:
                name = scrString("item_emerald");
                enemy_type = 22;
                break;
            
            case 3:
                name = scrString("item_sapphire");
                enemy_type = 23;
                break;
        }
    }
}

o35_Game.finalBoss = true;
bgmTrig = false;
