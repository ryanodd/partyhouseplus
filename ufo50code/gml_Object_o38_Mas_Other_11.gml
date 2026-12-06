var _currBiome = floor(global.g38_level * 0.5);
event_user(EVENT_GENERATE_OVERWORLD_MAP);
event_user(EVENT_GENERATE_OVERWORLD_INSTANCES);
event_user(EVENT_INITIALIZE_OVERWORLD_INSTANCES);

switch (global.g38_level)
{
    case 0:
        for (var i = 0; i < 3; i++)
            scr38_lvGenSide(i, i);
        
        break;
    
    case 5:
        for (var i = 0; i < 5; i++)
        {
            if (i == 1)
                scr38_lvGenSide(i, 9);
            else
                scr38_lvGenSide(i, i);
        }
        
        break;
    
    case 6:
        for (var i = 0; i < 4; i++)
        {
            if (i == 1)
                scr38_lvGenSide(i, 5);
            else
                scr38_lvGenSide(i, i);
        }
        
        break;
    
    case 7:
        for (var i = 0; i < 5; i++)
        {
            if (i == 3)
                scr38_lvGenSide(i, 8);
            else
                scr38_lvGenSide(i, i);
        }
        
        break;
    
    case 10:
        for (var i = 0; i < 10; i++)
        {
            if (i == 2)
                scr38_lvGenSide(i, 7);
            else if (i < 4)
                scr38_lvGenSide(i, i);
            else
                scr38_lvGenSide(i, 6);
        }
        
        break;
    
    case 12:
        for (var i = 0; i < 4; i++)
        {
            if (i == 2)
                scr38_lvGenSide(i, 7);
            else
                scr38_lvGenSide(i, i);
        }
        
        break;
    
    default:
        if ((global.g38_level % 2) == 0)
        {
            for (var i = 0; i < 4; i++)
                scr38_lvGenSide(i, i);
        }
        else
        {
            for (var i = 0; i < 5; i++)
                scr38_lvGenSide(i, i);
        }
        
        break;
}

xCamMax = (overworldWidth * 16) - 384;
yCamMax = (overworldHeight * 16) - 216;
var _bg = instance_create(x, y, o38_BG);
_bg.siz = max(overworldWidth * 16, overworldHeight * 16);
_bg.lv = _currBiome;

if (ds_exists(lvMap, ds_type_grid))
    ds_grid_destroy(lvMap);

lvMap = -1;
