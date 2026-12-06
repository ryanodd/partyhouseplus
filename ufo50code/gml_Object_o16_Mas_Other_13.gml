LEVEL_CLEAR_COUNT = 0;
COFFEE_CLEAR_COUNT = 0;

for (var i = 0; i <= 30; i++)
{
    if (lvRoom[i] == -1)
        continue;
    
    if (global.g16_lvClear[i] != UnknownEnum.Value_0)
        LEVEL_CLEAR_COUNT++;
    
    if (global.g16_lvClear[i] == UnknownEnum.Value_2)
        COFFEE_CLEAR_COUNT++;
}

if (global.g16_bossClear == UnknownEnum.Value_3)
    COFFEE_CLEAR_COUNT++;

strClear = string_format(LEVEL_CLEAR_COUNT, 2, 0);
strClear = string_replace_all(strClear, " ", "0");
strCoffee = string_format(COFFEE_CLEAR_COUNT, 2, 0);
strCoffee = string_replace_all(strCoffee, " ", "0");

enum UnknownEnum
{
    Value_0,
    Value_2 = 2,
    Value_3
}
