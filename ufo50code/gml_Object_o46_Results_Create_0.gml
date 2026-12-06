scrInputClear();
depth = -400;
state = 0;
step = 0;
t = 0;

if (room == rm46_PhotoShoot01)
    clearbonus = 4000;
else if (room == rm46_PhotoShoot03)
    clearbonus = 6000;
else
    clearbonus = 8000;

strClear = string_format(clearbonus, 4, 0);
strClear = string_replace_all(strClear, " ", "0");
strNohit = "0000";
strScore1 = string_format(global.g46_score[0], 6, 0);
strScore1 = string_replace_all(strScore1, " ", "0");
strScore2 = string_format(global.g46_score[1], 6, 0);
strScore2 = string_replace_all(strScore2, " ", "0");
