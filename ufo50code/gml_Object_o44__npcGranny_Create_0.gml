image_speed = 0.05;
var splitStr = scrStringSplit("?", 42, 3);
isBaby = false;

if (x == 1584 && y == 384)
{
    splitStr = scrStringSplit("dialogue_0", 42, 3);
}
else if (x == 1728 && y == 416)
{
    splitStr = scrStringSplit("dialogue_10", 42, 3);
    isBaby = true;
}
else if (x == 1872 && y == 272)
{
    splitStr = scrStringSplit("dialogue_1", 42, 3);
}
else if (x == 1600 && y == 384)
{
    splitStr = scrStringSplit("dialogue_2", 42, 3);
}
else if (x == 1776 && y == 256)
{
    splitStr = scrStringSplit("dialogue_3", 42, 3);
}
else if (x == 1648 && y == 272)
{
    splitStr = scrStringSplit("dialogue_4", 42, 3);
}
else if (x == 1632 && y == 256)
{
    splitStr = scrStringSplit("dialogue_5", 42, 3);
}
else if (x == 1648 && y == 400)
{
    splitStr = scrStringSplit("dialogue_6", 42, 3);
}
else if (x == 1872 && y == 400)
{
    splitStr = scrStringSplit("dialogue_7", 42, 3);
}
else if (x == 1840 && y == 272)
{
    splitStr = scrStringSplit("dialogue_8", 42, 3);
}
else if (x == 1808 && y == 400)
{
    splitStr = scrStringSplit("dialogue_9", 42, 3);
}
else if (x == 1616 && y == 272)
{
    splitStr = scrStringSplit("dialogue_11", 42, 3);
}
else if (x == 1680 && y == 368)
{
    splitStr = scrStringSplit("dialogue_12", 42, 3);
}
else if (x == 1688 && y == 552)
{
    splitStr = scrStringSplit("dialogue_14", 42, 3);
}
else if (x == 1736 && y == 600)
{
    splitStr = scrStringSplit("dialogue_15", 42, 3);
}
else if (x == 1752 && y == 504)
{
    splitStr = scrStringSplit("dialogue_16", 42, 3);
}
else if (x == 1784 && y == 504)
{
    splitStr = scrStringSplit("dialogue_17", 42, 3);
}
else if (x == 1832 && y == 472)
{
    splitStr = scrStringSplit("dialogue_18", 42, 3);
}
else if (x == 1864 && y == 520)
{
    splitStr = scrStringSplit("dialogue_19", 42, 3);
}
else if (x == 1856 && y == 544)
{
    splitStr = scrStringSplit("dialogue_20", 42, 3);
}
else if (x == 1880 && y == 536)
{
    splitStr = scrStringSplit("dialogue_21", 42, 3);
}
else if (x == 584 && y == 568)
{
    isBaby = false;
    splitStr = string_line_breaks(scrStringManual("game_meta_message_44_1", 0), 42, 3);
}
else if (x == 600 && y == 552)
{
    isBaby = false;
    splitStr = string_line_breaks(scrStringManual("game_meta_message_44_2", 0), 42, 3);
}
else if (x == 616 && y == 568)
{
    isBaby = false;
    splitStr = string_line_breaks(scrStringManual("game_meta_message_44_3", 0), 42, 3);
}
else if (x == 600 && y == 584)
{
    isBaby = false;
    splitStr = string_line_breaks(scrStringManual("game_meta_message_44_4", 0), 42, 3);
}

str1 = splitStr[0];
str2 = splitStr[1];
str3 = splitStr[2];
visible = false;
