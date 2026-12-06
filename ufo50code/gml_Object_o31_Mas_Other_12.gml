powerupText[0] = scrString("powerupText0");
powerupText[1] = scrString("powerupText1");
powerupText[2] = scrString("powerupText2");
powerupText[3] = scrString("powerupText3");
powerupText[4] = scrString("powerupText4");
powerupText[5] = scrString("powerupText5");
powerupText[6] = scrString("powerupText6");
powerupText[7] = scrString("powerupText7");
powerupText[8] = scrString("powerupText8");
powerupText[9] = scrString("powerupText9");
bossTextSlorp = scrString("bossName1");
bossTextWozart = scrString("bossName2");
bossTextElfazar = scrString("bossName3");
bossTextZalfador = scrString("bossName4");
bossTextZalcore = scrString("bossName5");
stageText[0][0] = scrString("stage1");
stageText[0][1] = scrString("stageName1");
stageText[1][0] = scrString("stage2");
stageText[1][1] = scrString("stageName2");
stageText[2][0] = scrString("stage3");
stageText[2][1] = scrString("stageName3");
stageText[3][0] = scrString("stage4");
stageText[3][1] = scrString("stageName4");
stageText[4][0] = scrString("stage5");
stageText[4][1] = scrString("stageName5");
mgText[0] = scrString("mgText0");
mgText[1] = scrString("mgText1");
mgText[2] = scrString("mgText2");
mgText[3] = scrString("mgText3");
mgText[4] = scrString("mgText4");
cutsText[0] = scrString("cutsText00");
cutsText[1] = scrString("cutsText00b");
cutsText[2] = scrString("cutsText01");
cutsText[3] = "";
var _str = scrStringSplit("cutsText02", 44, 2);
cutsText[4] = _str[0];
cutsText[5] = _str[1];
cutsText[6] = "";
cutsText[7] = "";
cutsText[8] = scrString("cutsText03");
cutsText[9] = scrString("cutsText03b");
cutsText[10] = "";
cutsText[11] = "";
_str = scrStringSplit("cutsText04", 44, 2);
cutsText[12] = _str[0];
cutsText[13] = _str[1];
_str = scrStringSplit("cutsText05", 44, 2);
cutsText[14] = _str[0];
cutsText[15] = _str[1];
var _index = 0;
_str = scrStringSplit("endText0_00", 26, 0);

for (var i = 0; i < array_length(_str); i++)
    endText[0][_index++] = _str[i];

endText[0][_index++] = global.CARRIAGE_RETURN;
_str = scrStringSplit("endText0_01", 26, 0);

for (var i = 0; i < array_length(_str); i++)
    endText[0][_index++] = _str[i];

endText[0][_index++] = global.CARRIAGE_RETURN;
_str = scrStringSplit("endText0_02", 26, 0);

for (var i = 0; i < array_length(_str); i++)
    endText[0][_index++] = _str[i];

endText[0][_index++] = global.CARRIAGE_RETURN;
_str = scrString("the_end");
var _pad = 26 - string_length(_str);

repeat (_pad)
    _str = " " + _str;

endText[0][_index++] = _str;
_index = 0;
_str = scrStringSplit("endText1_00", 26, 0);

for (var i = 0; i < array_length(_str); i++)
    endText[1][_index++] = _str[i];

endText[1][_index++] = global.CARRIAGE_RETURN;
_str = scrStringSplit("endText1_01", 26, 0);

for (var i = 0; i < array_length(_str); i++)
    endText[1][_index++] = _str[i];

endText[1][_index++] = global.CARRIAGE_RETURN;
_str = scrStringSplit("endText1_02", 26, 0);

for (var i = 0; i < array_length(_str); i++)
    endText[1][_index++] = _str[i];

endText[1][_index++] = global.CARRIAGE_RETURN;
_str = scrStringSplit("endText1_03", 26, 0);

for (var i = 0; i < array_length(_str); i++)
    endText[1][_index++] = _str[i];

endText[1][_index++] = global.CARRIAGE_RETURN;
_str = scrString("the_end");
_pad = 26 - string_length(_str);

repeat (_pad)
    _str = " " + _str;

endText[1][_index++] = _str;
