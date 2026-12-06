state = 0;
t = 0;
textDone = false;
var wall = instance_create(x, y, oBlockSq);
wall.visible = false;
image_speed = 0.025;
num = 0;
s[1] = s16_Npc01;
s[2] = s16_Npc02;
s[3] = s16_Npc03;
s[4] = s16_Npc04;
s[5] = s16_Npc05;
s[6] = s16_Npc06;
s[7] = s16_Npc07;
s[8] = s16_Npc08;
s[9] = s16_Npc09;
s[10] = -1;
var strBreak = scrStringSplit("npc_crane_fisher", 32, 3);
text[1][0] = strBreak[0];
text[1][1] = strBreak[1];
text[1][2] = strBreak[2];
strBreak = scrStringSplit("npc_sports_car", 32, 3);
text[2][0] = strBreak[0];
text[2][1] = strBreak[1];
text[2][2] = strBreak[2];

if (global.g16_bossClear != UnknownEnum.Value_3)
    strBreak = scrStringSplit("npc_smelly_truck", 32, 3);
else
    strBreak = scrStringSplit("npc_smelly_truck_alt", 32, 3);

text[3][0] = strBreak[0];
text[3][1] = strBreak[1];
text[3][2] = strBreak[2];
strBreak = scrStringSplit("npc_barista", 32, 3);
text[4][0] = strBreak[0];
text[4][1] = strBreak[1];
text[4][2] = strBreak[2];
text[5][0] = scrString("npc_traveller_1");
text[5][1] = "";
text[5][2] = scrString("npc_traveller_2");
text[6][0] = scrString("npc_shadow_1");
text[6][1] = "";
text[6][2] = scrString("npc_shadow_2");

if (global.g16_bossClear != UnknownEnum.Value_3)
    strBreak = scrStringSplit("npc_brain", 32, 3);
else
    strBreak = scrStringSplit("npc_brain_alt", 32, 3);

text[7][0] = strBreak[0];
text[7][1] = strBreak[1];
text[7][2] = strBreak[2];
strBreak = scrStringSplit("npc_tank_friend", 32, 3);
text[8][0] = strBreak[0];
text[8][1] = strBreak[1];
text[8][2] = strBreak[2];
text[9][0] = scrString("npc_little_guy_1");
text[9][1] = "";
text[9][2] = scrString("npc_little_guy_2");
strBreak = string_line_breaks(scrStringManual("game_meta_message_16", 0), 32, 3);
text[10][0] = strBreak[0];
text[10][1] = strBreak[1];
text[10][2] = strBreak[2];

enum UnknownEnum
{
    Value_3 = 3
}
