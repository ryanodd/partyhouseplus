n = 0;

if (x == 544 && y == 3088)
    n = 1;
else if (x == 1696 && y == 2640)
    n = 2;
else if (x == 1696 && y == 3088)
    n = 3;
else if (x == 2080 && y == 2192)
    n = 4;
else if (x == 4000 && y == 2192)
    n = 5;
else if (x == 3616 && y == 3088)
    n = 6;

switch (o37_Game.shop[n])
{
    case 0:
        obj = instance_create(x, y, o37_npcShop);
        obj.type = 0;
        break;
    
    case 1:
        obj = instance_create(x, y, o37_npcShop);
        obj.type = 1;
        break;
    
    case 2:
        obj = instance_create(x, y, o37_npcShop);
        obj.type = 2;
        break;
    
    case 3:
        obj = instance_create(x, y, o37_npcShop);
        obj.type = 3;
        break;
    
    case 4:
        obj = instance_create(x + 32, y + 80, o37_eScorp);
        break;
    
    case 5:
        obj = instance_create(x + 32, y + 80, o37_eScorp);
        break;
    
    case 6:
        obj = instance_create(x + 32, y + 80, o37_eScorp);
        break;
}

instance_destroy();
