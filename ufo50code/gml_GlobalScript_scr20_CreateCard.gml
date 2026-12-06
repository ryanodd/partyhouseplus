function scr20_CreateCard(arg0)
{
    var newCard = instance_create(0, 0, o20_Card);
    
    with (newCard)
    {
        scr20_InitConstants();
        name = arg0;
        name = string_replace(name, "+", "");
        var stringKey = "card_" + string_replace_all(string_lower(name), " ", "_");
        displayName = scrStringExt(stringKey, 0, 10, 0);
        diagonal = false;
        range = 0;
        numUses = 1;
        category = 0;
        subCategory = 0;
        level = 0;
        sprite_index = s20_CardRun;
        active = true;
        diagramSprite = 0;
        descriptionSprite = -4;
        stringKey = "card_" + string_replace_all(string_lower(name), " ", "_") + "_desc";
        description = scrStringExt(stringKey, 0, 90, 0);
        downgrade = -4;
        cost = 2;
        playerCount = PC_BOTH;
        cardID = 0;
        
        for (var g = 0; g < 5; g++)
        {
            for (var h = 0; h < 5; h++)
                grid[g][h] = 0;
        }
    }
    
    with (newCard)
    {
        switch (arg0)
        {
            case "RUN":
                category = CARD_MOVEMENT;
                subCategory = CARD_CONTINUOUS;
                level = 0;
                sprite_index = s20_CardRun;
                diagramSprite = 0;
                range = 2;
                cardID = 0;
                break;
            
            case "DASH":
                category = CARD_MOVEMENT;
                subCategory = CARD_CONTINUOUS;
                level = 1;
                sprite_index = s20_CardDash;
                diagramSprite = 2;
                range = 2;
                diagonal = true;
                cardID = 1;
                break;
            
            case "SPRINT":
                category = CARD_MOVEMENT;
                subCategory = CARD_CONTINUOUS;
                level = 1;
                sprite_index = s20_CardSprint;
                diagramSprite = 4;
                range = 5;
                cardID = 2;
                break;
            
            case "ZOOM":
                category = CARD_MOVEMENT;
                subCategory = CARD_CONTINUOUS;
                level = 2;
                cost = 4;
                sprite_index = s20_CardZoom;
                diagramSprite = 6;
                range = 5;
                diagonal = true;
                cardID = 3;
                break;
            
            case "HOP":
                category = CARD_MOVEMENT;
                subCategory = CARD_DISCRETE;
                level = 0;
                sprite_index = s20_CardHop;
                diagramSprite = 8;
                grid[2][0] = 1;
                grid[2][4] = 1;
                grid[0][2] = 1;
                grid[4][2] = 1;
                grid[2][1] = 1;
                grid[2][3] = 1;
                grid[1][2] = 1;
                grid[3][2] = 1;
                cardID = 4;
                break;
            
            case "JUMP":
                category = CARD_MOVEMENT;
                subCategory = CARD_DISCRETE;
                level = 1;
                sprite_index = s20_CardJump;
                diagramSprite = 10;
                grid[2][0] = 1;
                grid[2][4] = 1;
                grid[0][2] = 1;
                grid[4][2] = 1;
                grid[0][0] = 1;
                grid[4][0] = 1;
                grid[0][4] = 1;
                grid[4][4] = 1;
                grid[2][1] = 1;
                grid[2][3] = 1;
                grid[1][2] = 1;
                grid[3][2] = 1;
                grid[1][1] = 1;
                grid[3][1] = 1;
                grid[3][3] = 1;
                grid[1][3] = 1;
                cardID = 5;
                break;
            
            case "VAULT":
                category = CARD_MOVEMENT;
                subCategory = CARD_DISCRETE;
                level = 2;
                cost = 4;
                sprite_index = s20_CardVault;
                diagramSprite = 12;
                grid[0][0] = 1;
                grid[1][0] = 1;
                grid[2][0] = 1;
                grid[3][0] = 1;
                grid[4][0] = 1;
                grid[0][1] = 1;
                grid[1][1] = 1;
                grid[2][1] = 1;
                grid[3][1] = 1;
                grid[4][1] = 1;
                grid[0][2] = 1;
                grid[1][2] = 1;
                grid[3][2] = 1;
                grid[4][2] = 1;
                grid[0][3] = 1;
                grid[1][3] = 1;
                grid[2][3] = 1;
                grid[3][3] = 1;
                grid[4][3] = 1;
                grid[0][4] = 1;
                grid[1][4] = 1;
                grid[2][4] = 1;
                grid[3][4] = 1;
                grid[4][4] = 1;
                cardID = 6;
                break;
            
            case "SHOOT":
                category = CARD_ATTACK;
                subCategory = CARD_CONTINUOUS;
                level = 0;
                sprite_index = s20_CardShoot;
                diagramSprite = 1;
                range = 2;
                cardID = 7;
                break;
            
            case "BLAST":
                category = CARD_ATTACK;
                subCategory = CARD_CONTINUOUS;
                level = 1;
                sprite_index = s20_CardBlast;
                diagramSprite = 3;
                range = 2;
                diagonal = true;
                cardID = 8;
                break;
            
            case "SNIPE":
                category = CARD_ATTACK;
                subCategory = CARD_CONTINUOUS;
                level = 1;
                sprite_index = s20_CardSnipe;
                diagramSprite = 5;
                range = 5;
                cardID = 9;
                break;
            
            case "ANNIHILATE":
                category = CARD_ATTACK;
                subCategory = CARD_CONTINUOUS;
                level = 2;
                cost = 4;
                sprite_index = s20_CardAnnihilate;
                diagramSprite = 7;
                range = 5;
                diagonal = true;
                cardID = 10;
                break;
            
            case "LOB":
                category = CARD_ATTACK;
                subCategory = CARD_DISCRETE;
                level = 0;
                sprite_index = s20_CardLob;
                diagramSprite = 9;
                grid[2][0] = 1;
                grid[2][4] = 1;
                grid[0][2] = 1;
                grid[4][2] = 1;
                grid[2][1] = 1;
                grid[2][3] = 1;
                grid[1][2] = 1;
                grid[3][2] = 1;
                cardID = 11;
                break;
            
            case "THROW":
                category = CARD_ATTACK;
                subCategory = CARD_DISCRETE;
                level = 1;
                sprite_index = s20_CardThrow;
                diagramSprite = 11;
                grid[2][0] = 1;
                grid[2][4] = 1;
                grid[0][2] = 1;
                grid[4][2] = 1;
                grid[0][0] = 1;
                grid[4][0] = 1;
                grid[0][4] = 1;
                grid[4][4] = 1;
                grid[2][1] = 1;
                grid[2][3] = 1;
                grid[1][2] = 1;
                grid[3][2] = 1;
                grid[1][1] = 1;
                grid[3][1] = 1;
                grid[3][3] = 1;
                grid[1][3] = 1;
                cardID = 12;
                break;
            
            case "LAUNCH":
                category = CARD_ATTACK;
                subCategory = CARD_DISCRETE;
                level = 2;
                cost = 4;
                sprite_index = s20_CardLaunch;
                diagramSprite = 13;
                grid[0][0] = 1;
                grid[1][0] = 1;
                grid[2][0] = 1;
                grid[3][0] = 1;
                grid[4][0] = 1;
                grid[0][1] = 1;
                grid[1][1] = 1;
                grid[2][1] = 1;
                grid[3][1] = 1;
                grid[4][1] = 1;
                grid[0][2] = 1;
                grid[1][2] = 1;
                grid[3][2] = 1;
                grid[4][2] = 1;
                grid[0][3] = 1;
                grid[1][3] = 1;
                grid[2][3] = 1;
                grid[3][3] = 1;
                grid[4][3] = 1;
                grid[0][4] = 1;
                grid[1][4] = 1;
                grid[2][4] = 1;
                grid[3][4] = 1;
                grid[4][4] = 1;
                cardID = 13;
                break;
            
            case "REST":
                category = CARD_RELOAD;
                subCategory = CARD_SELECT_NONE;
                level = 0;
                sprite_index = s20_CardReload;
                diagramSprite = 14;
                active = false;
                cardID = 14;
                break;
            
            case "RESUPPLY":
                category = CARD_SPECIAL;
                subCategory = CARD_SELECT_OPEN;
                level = 1;
                sprite_index = s20_CardEnergy;
                diagramSprite = 14;
                cardID = 15;
                break;
            
            case "SHIFT":
                category = CARD_SPECIAL;
                subCategory = CARD_SELECT_WALL;
                level = 1;
                numUses = 2;
                sprite_index = s20_CardGroundShift;
                diagramSprite = 14;
                cardID = 16;
                break;
            
            case "POWER UP":
                category = CARD_SPECIAL;
                subCategory = CARD_SELECT_NONE;
                level = 2;
                cost = 4;
                sprite_index = s20_CardPowerUp;
                diagramSprite = 14;
                cardID = 17;
                break;
            
            case "COLLECT":
                category = CARD_SPECIAL;
                subCategory = CARD_SELECT_TREASURE;
                level = 1;
                sprite_index = s20_CardCollect;
                diagramSprite = 14;
                cardID = 18;
                
                if (global.numPlayers == 2)
                    cost = 3;
                
                break;
            
            case "BARRAGE":
                category = CARD_SPECIAL;
                subCategory = CARD_SELECT_NONE;
                level = 2;
                cost = 4;
                sprite_index = s20_CardAttackRefresh;
                diagramSprite = 14;
                playerCount = PC_1P;
                cardID = 19;
                break;
            
            case "ACCELERATE":
                category = CARD_SPECIAL;
                subCategory = CARD_SELECT_NONE;
                level = 2;
                cost = 4;
                sprite_index = s20_CardMovementRefresh;
                diagramSprite = 14;
                playerCount = PC_1P;
                cardID = 20;
                break;
            
            case "WARP":
                category = CARD_SPECIAL_MOVEMENT;
                subCategory = CARD_SELECT_TREASURE;
                level = 2;
                cost = 3;
                sprite_index = s20_CardWarpTreasure;
                diagramSprite = 14;
                cardID = 21;
                break;
            
            case "TRANSPORT":
                category = CARD_SPECIAL_MOVEMENT;
                subCategory = CARD_SELECT_WALL_UNOCCUPIED;
                level = 2;
                cost = 3;
                sprite_index = s20_CardWarpWall;
                diagramSprite = 14;
                cardID = 22;
                break;
            
            case "DETONATE":
                category = CARD_SPECIAL_ATTACK;
                subCategory = CARD_SELECT_TREASURE;
                level = 2;
                cost = 4;
                sprite_index = s20_CardDetonate;
                diagramSprite = 14;
                cardID = 23;
                break;
            
            case "MAXIMIZE":
                category = CARD_SPECIAL;
                subCategory = CARD_SELECT_NONE;
                level = 2;
                cost = 4;
                sprite_index = s20_CardMaximize;
                diagramSprite = 14;
                cardID = 24;
                break;
            
            case "DIG":
                category = CARD_SPECIAL;
                subCategory = CARD_SELECT_NEAR_HOLE;
                level = 2;
                cost = 4;
                sprite_index = s20_CardDig;
                diagramSprite = 14;
                cardID = 25;
                break;
            
            case "ERUPT":
                category = CARD_SPECIAL_ATTACK;
                subCategory = CARD_SELECT_HOLE;
                level = 2;
                cost = 4;
                sprite_index = s20_CardErupt;
                diagramSprite = 14;
                cardID = 26;
                break;
            
            case "INTENSIFY":
                category = CARD_SPECIAL;
                subCategory = CARD_SELECT_NONE;
                level = 2;
                cost = 4;
                sprite_index = s20_CardIntensify;
                diagramSprite = 14;
                cardID = 27;
                break;
            
            case "DEVOLVE":
                category = CARD_SPECIAL;
                subCategory = CARD_SELECT_ENEMY;
                level = 2;
                cost = 3;
                sprite_index = s20_CardDevolve;
                diagramSprite = 14;
                playerCount = PC_1P;
                cardID = 28;
                break;
            
            case "SPRAY":
                category = CARD_SPECIAL;
                subCategory = CARD_SELECT_SPRAY;
                level = 2;
                cost = 2;
                numUses = 2;
                sprite_index = s20_CardSpray;
                diagramSprite = 14;
                playerCount = PC_1P;
                cardID = 29;
                break;
            
            case "REPLENISH":
                category = CARD_SPECIAL;
                subCategory = CARD_SELECT_NONE;
                level = 2;
                cost = 4;
                sprite_index = s20_CardReplenish;
                diagramSprite = 14;
                playerCount = PC_1P;
                cardID = 30;
                break;
            
            case "RECHARGE":
                category = CARD_SPECIAL;
                subCategory = CARD_SELECT_NONE;
                level = 2;
                cost = 4;
                sprite_index = s20_CardAdjacentRefresh;
                diagramSprite = 14;
                playerCount = PC_1P;
                cardID = 31;
                break;
            
            case "RADIATE":
                category = CARD_SPECIAL_ATTACK;
                subCategory = CARD_SELECT_NEAR_PLAYER;
                level = 2;
                cost = 3;
                sprite_index = s20_CardRadiate;
                diagramSprite = 14;
                cardID = 32;
                break;
            
            case "BOMBARD":
                category = CARD_SPECIAL_ATTACK;
                subCategory = CARD_SELECT_WALL;
                level = 2;
                cost = 4;
                sprite_index = s20_CardCook;
                diagramSprite = 14;
                cardID = 33;
                break;
            
            case "INVERT":
                category = CARD_SPECIAL;
                subCategory = CARD_SELECT_NONE;
                level = 2;
                cost = 2;
                sprite_index = s20_CardInvert;
                diagramSprite = 14;
                cardID = 34;
                break;
            
            case "BURST":
                category = CARD_SPECIAL_ATTACK;
                subCategory = CARD_SELECT_EGG;
                level = 2;
                cost = 3;
                sprite_index = s20_CardBurst;
                diagramSprite = 14;
                playerCount = PC_1P;
                cardID = 35;
                break;
            
            case "TRAVERSE":
                category = CARD_SPECIAL;
                subCategory = CARD_SELECT_NONE;
                level = 2;
                cost = 2;
                sprite_index = s20_CardTraverse;
                diagramSprite = 14;
                cardID = 36;
                break;
            
            case "AIM":
                category = CARD_SPECIAL;
                subCategory = CARD_SELECT_NONE;
                level = 2;
                cost = 2;
                sprite_index = s20_CardAim;
                diagramSprite = 14;
                cardID = 37;
                break;
            
            case "TUNNEL":
                category = CARD_SPECIAL_MOVEMENT;
                subCategory = CARD_SELECT_TUNNEL;
                level = 2;
                cost = 3;
                sprite_index = s20_CardTunnel;
                diagramSprite = 14;
                cardID = 38;
                break;
            
            case "SCATTER":
                category = CARD_SPECIAL;
                subCategory = CARD_SELECT_NONE;
                level = 2;
                cost = 4;
                
                if (global.numPlayers == 2)
                    cost = 5;
                
                sprite_index = s20_CardScatter;
                diagramSprite = 14;
                cardID = 39;
                break;
            
            case "ENGAGE":
                category = CARD_ATTACK;
                subCategory = CARD_CONTINUOUS;
                level = 2;
                cost = 4;
                range = 2;
                sprite_index = s20_CardEngage;
                diagramSprite = 14;
                descriptionSprite = s20_CardShoot;
                playerCount = PC_1P;
                grid[2][1] = 1;
                grid[2][3] = 1;
                grid[1][2] = 1;
                grid[3][2] = 1;
                grid[1][1] = 1;
                grid[3][1] = 1;
                grid[3][3] = 1;
                grid[1][3] = 1;
                cardID = 40;
                break;
            
            case "MANEUVER":
                category = CARD_MOVEMENT;
                subCategory = CARD_CONTINUOUS;
                level = 2;
                cost = 4;
                range = 2;
                sprite_index = s20_CardManeuver;
                diagramSprite = 14;
                descriptionSprite = s20_CardRun;
                playerCount = PC_1P;
                grid[2][1] = 1;
                grid[2][3] = 1;
                grid[1][2] = 1;
                grid[3][2] = 1;
                grid[1][1] = 1;
                grid[3][1] = 1;
                grid[3][3] = 1;
                grid[1][3] = 1;
                cardID = 41;
                break;
            
            case "BLITZ":
                category = CARD_ATTACK;
                subCategory = CARD_CONTINUOUS;
                level = 2;
                cost = 4;
                range = 2;
                sprite_index = s20_CardBlitz;
                diagramSprite = 14;
                descriptionSprite = s20_CardShoot;
                playerCount = PC_2P;
                grid[2][1] = 1;
                grid[2][3] = 1;
                grid[1][2] = 1;
                grid[3][2] = 1;
                grid[1][1] = 1;
                grid[3][1] = 1;
                grid[3][3] = 1;
                grid[1][3] = 1;
                cardID = 42;
                break;
            
            case "FLIT":
                category = CARD_MOVEMENT;
                subCategory = CARD_CONTINUOUS;
                level = 2;
                cost = 4;
                range = 2;
                sprite_index = s20_CardFlit;
                diagramSprite = 14;
                descriptionSprite = s20_CardRun;
                playerCount = PC_2P;
                grid[2][1] = 1;
                grid[2][3] = 1;
                grid[1][2] = 1;
                grid[3][2] = 1;
                grid[1][1] = 1;
                grid[3][1] = 1;
                grid[3][3] = 1;
                grid[1][3] = 1;
                cardID = 43;
                break;
            
            case "ENGAGE+":
                category = CARD_ATTACK;
                subCategory = CARD_CONTINUOUS;
                level = 2;
                cost = 3;
                range = 5;
                diagonal = true;
                sprite_index = s20_CardEngagePlus;
                diagramSprite = 14;
                descriptionSprite = s20_CardAnnihilate;
                playerCount = PC_1P;
                grid[2][1] = 1;
                grid[2][3] = 1;
                grid[1][2] = 1;
                grid[3][2] = 1;
                grid[1][1] = 1;
                grid[3][1] = 1;
                grid[3][3] = 1;
                grid[1][3] = 1;
                cardID = 40;
                break;
            
            case "MANEUVER+":
                category = CARD_MOVEMENT;
                subCategory = CARD_CONTINUOUS;
                level = 2;
                cost = 4;
                range = 5;
                diagonal = true;
                sprite_index = s20_CardManeuverPlus;
                diagramSprite = 14;
                descriptionSprite = s20_CardZoom;
                playerCount = PC_1P;
                grid[2][1] = 1;
                grid[2][3] = 1;
                grid[1][2] = 1;
                grid[3][2] = 1;
                grid[1][1] = 1;
                grid[3][1] = 1;
                grid[3][3] = 1;
                grid[1][3] = 1;
                cardID = 41;
                break;
        }
    }
    
    return newCard;
}
