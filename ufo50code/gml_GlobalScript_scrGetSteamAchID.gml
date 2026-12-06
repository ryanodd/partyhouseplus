function scrGetSteamAchID(arg0)
{
    var _result;
    
    switch (arg0)
    {
        case global.ACH_OPEN_1:
            _result = "ACH_TASTE_TEST";
            break;
        
        case global.ACH_OPEN_25:
            _result = "ACH_SAMPLER";
            break;
        
        case global.ACH_OPEN_50:
            _result = "ACH_ALL_YOU_CAN_EAT";
            break;
        
        case global.ACH_SCORE_ANY:
            _result = "ACH_SCORE_LORD";
            break;
        
        case global.ACH_SCORE_TOP_3:
            _result = "ACH_ARCADE_ACE";
            break;
        
        case global.ACH_SCORE_FIRST:
            _result = "ACH_POINTS_POTENTATE";
            break;
        
        case global.ACH_GOLD_1:
            _result = "ACH_ROAD_TO_GOLD";
            break;
        
        case global.ACH_GOLD_2:
            _result = "ACH_2_GOLD_CARTS";
            break;
        
        case global.ACH_GOLD_3:
            _result = "ACH_3_GOLD_CARTS";
            break;
        
        case global.ACH_GOLD_4:
            _result = "ACH_4_GOLD_CARTS";
            break;
        
        case global.ACH_GOLD_5:
            _result = "ACH_5_GOLD_CARTS";
            break;
        
        case global.ACH_GOLD_10:
            _result = "ACH_10_GOLD_CARTS";
            break;
        
        case global.ACH_GOLD_15:
            _result = "ACH_15_GOLD_CARTS";
            break;
        
        case global.ACH_GOLD_20:
            _result = "ACH_20_GOLD_CARTS";
            break;
        
        case global.ACH_GOLD_30:
            _result = "ACH_30_GOLD_CARTS";
            break;
        
        case global.ACH_GOLD_40:
            _result = "ACH_40_GOLD_CARTS";
            break;
        
        case global.ACH_GOLD_50:
            _result = "ACH_PURE_GOLD";
            break;
        
        case global.ACH_CHERRY_1:
            _result = "ACH_ROAD_TO_CHERRY";
            break;
        
        case global.ACH_CHERRY_2:
            _result = "ACH_2_CHERRY_CARTS";
            break;
        
        case global.ACH_CHERRY_3:
            _result = "ACH_3_CHERRY_CARTS";
            break;
        
        case global.ACH_CHERRY_4:
            _result = "ACH_4_CHERRY_CARTS";
            break;
        
        case global.ACH_CHERRY_5:
            _result = "ACH_5_CHERRY_CARTS";
            break;
        
        case global.ACH_CHERRY_10:
            _result = "ACH_10_CHERRY_CARTS";
            break;
        
        case global.ACH_CHERRY_15:
            _result = "ACH_15_CHERRY_CARTS";
            break;
        
        case global.ACH_CHERRY_20:
            _result = "ACH_20_CHERRY_CARTS";
            break;
        
        case global.ACH_CHERRY_30:
            _result = "ACH_30_CHERRY_CARTS";
            break;
        
        case global.ACH_CHERRY_40:
            _result = "ACH_40_CHERRY_CARTS";
            break;
        
        case global.ACH_CHERRY_50:
            _result = "ACH_CHERRY_PIE";
            break;
        
        case global.ACH_TERMINAL:
            _result = "ACH_SUPERUSER";
            break;
        
        case global.ACH_ALL:
            _result = "ACH_MASTER_OF_PLAY";
            break;
        
        default:
            _result = "";
            break;
    }
    
    return _result;
}
