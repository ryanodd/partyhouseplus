scrInputClear();
state = 0;
t = 0;
port = 0;
tPort = 0;
imgPort = 0;
xsp = 0.5;
xP1 = 0;
yP1 = 0;
xP2 = 0;
yP2 = 0;
name[0] = scrString("pro_name1");
name[1] = scrString("pro_name2");
stepText = 0;
lineText = 0;
charText = 0;
strText[0] = "";
strText[1] = "";
strText[2] = "";

for (var i = 0; i < 8; i++)
{
    for (var j = 0; j < 3; j++)
    {
        dImg[i] = 0;
        dText[j][i] = "";
    }
}

dImg[0] = 1;
dText[0][0] = scrString("pro_d_0_1");
dText[1][0] = scrString("pro_d_0_2");
dText[2][0] = scrString("pro_d_0_3");
dImg[1] = 0;
dText[0][1] = scrString("pro_d_1_1");
dText[1][1] = scrString("pro_d_1_2");
dText[2][1] = scrString("pro_d_1_3");
dImg[2] = 0;
dText[0][2] = scrString("pro_d_2_1");
dText[1][2] = scrString("pro_d_2_2");
dText[2][2] = scrString("pro_d_2_3");
dImg[3] = 1;
dText[0][3] = scrString("pro_d_3_1");
dText[1][3] = scrString("pro_d_3_2");
dText[2][3] = scrString("pro_d_3_3");
dImg[4] = 0;
dText[0][4] = scrString("pro_d_4_1");
dText[1][4] = scrString("pro_d_4_2");
dText[2][4] = scrString("pro_d_4_3");
dImg[5] = 1;
dText[0][5] = scrString("pro_d_5_1");
dText[1][5] = scrString("pro_d_5_2");
dText[2][5] = scrString("pro_d_5_3");
dImg[6] = 0;
dText[0][6] = scrString("pro_d_6_1");
dText[1][6] = scrString("pro_d_6_2");
dText[2][6] = scrString("pro_d_6_3");
dImg[7] = 0;
dText[0][7] = scrString("pro_d_7_1");
dText[1][7] = scrString("pro_d_7_2");
dText[2][7] = scrString("pro_d_7_3");
