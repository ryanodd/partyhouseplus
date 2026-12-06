event_inherited();

if (global.mmObj.type != o41_QueensCrate)
{
    passiveText = false;
    passiveText[0] = scrStringExt("algean_ship3_p1", "*", DIALOGUE_LENGTH, 0);
    passiveText[1] = scrStringExt("algean_ship3_p2", "*", DIALOGUE_LENGTH, 0);
    passiveText[2] = scrStringExt("algean_ship3_p3", "*", DIALOGUE_LENGTH, 0);
    passiveText[3] = scrStringExt("algean_ship3_p4", "*", DIALOGUE_LENGTH, 0);
}
else
{
    passiveText = false;
    passiveText[0] = scrString("algean_ship3_alt1");
    passiveText[1] = scrString("algean_ship3_alt2");
}
