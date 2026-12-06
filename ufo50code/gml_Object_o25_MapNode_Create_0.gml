depth = 1000;
name = "NONAME";
type = 0;
indexNum = 0;

if (x == 1416 && y == 312)
{
    name = scrString("map0_name");
    indexNum = 0;
}
else if (x == 1360 && y == 248)
{
    name = scrString("map1_name");
    indexNum = 1;
}
else if (x == 1264 && y == 248)
{
    name = scrString("map2_name");
    indexNum = 2;
}
else if (x == 1264 && y == 88)
{
    name = scrString("map3_name");
    indexNum = 3;
}
else if (x == 1192 && y == 136)
{
    name = scrString("map4_name");
    indexNum = 4;
}
else if (x == 1096 && y == 112)
{
    name = scrString("map5_name");
    indexNum = 5;
}
else if (x == 1120 && y == 344)
{
    name = scrString("map6_name");
    indexNum = 6;
}
else if (x == 936 && y == 328)
{
    name = scrString("map7_name");
    indexNum = 7;
}
else if (x == 856 && y == 248)
{
    name = scrString("map8_name");
    indexNum = 8;
}
else if (x == 856 && y == 64)
{
    name = scrString("map9_name");
    indexNum = 9;
}
else if (x == 984 && y == 184)
{
    name = scrString("map10_name");
    indexNum = 10;
}
else if (x == 1384 && y == 40)
{
    name = scrString("map11_name");
    indexNum = 11;
}
else if (x == 1088 && y == 400)
{
    name = scrStringManual("game_meta_message_25_map_name", 0);
    indexNum = 12;
    visible = false;
}

ant[0] = -4;
ant[1] = -4;
ant[2] = -4;

if (indexNum != 12)
{
    for (i = 0; i < 3; i++)
    {
        obj = instance_create(x + 8 + randSpace(4), y + 8 + randSpace(4), o25_AntMapRed);
        obj.node = id;
        ant[i] = obj;
    }
}
