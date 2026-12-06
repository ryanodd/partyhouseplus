ox = 0;
oy = 0;
si = 48;
sirange = 2;
visRangeMax = 2;
visRangeMin = 0;
isWall = false;
canMove = false;
throneUse = 0;
sitPoints = 3;

switch (o35_Game.currentFloor)
{
    case 1:
        sitCost = 200;
        break;
    
    case 2:
        sitCost = 400;
        break;
    
    case 3:
        sitCost = 800;
        break;
    
    case 4:
        sitCost = 1400;
        break;
    
    case 5:
        sitCost = 2000;
        break;
    
    case 6:
        sitCost = 0;
        break;
    
    default:
        sitCost = 100;
        break;
}

used = false;
interactName[0] = scrStringFormat(scrString("throne_sit_prompt"), other.sitCost);
interactRange = 0;
levelList = ds_list_create();
ds_list_set(levelList, 0, scrString("throne_stat_upgrade_str"));
ds_list_set(levelList, 1, scrString("throne_stat_upgrade_con"));
ds_list_set(levelList, 2, scrString("throne_stat_upgrade_mag"));
