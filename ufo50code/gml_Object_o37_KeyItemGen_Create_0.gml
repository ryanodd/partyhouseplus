n = 0;

if (x == 1632 && y == 2496)
    n = 1;
else if (x == 3712 && y == 2944)
    n = 2;
else if (x == 1232 && y == 240)
    n = 3;
else if (x == 1312 && y == 800)
    n = 4;
else if (x == 2512 && y == 960)
    n = 5;
else if (x == 288 && y == 1888)
    n = 6;
else if (x == 4032 && y == 784)
    n = 7;
else if (x == 3712 && y == 2032)
    n = 8;

if (o37_Game.keyItem[n] == 0)
    instance_create(x, y, o37_envChest);
else if (o37_Game.keyItem[n] == 1 && o37_Game.shipPart1 == 0)
    instance_create(x, y, o37__ShipPart1);
else if (o37_Game.keyItem[n] == 2 && o37_Game.shipPart2 == 0)
    instance_create(x, y, o37__ShipPart2);
else if (o37_Game.keyItem[n] == 3 && o37_Game.shipPart3 == 0)
    instance_create(x, y, o37__ShipPart3);
else if (o37_Game.keyItem[n] == 4 && o37_Game.gear == 0)
    instance_create(x, y, o37__Gear);

instance_destroy();
