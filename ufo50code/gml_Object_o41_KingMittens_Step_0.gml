event_inherited();

if (global.mmObj.type != o41_CatFood)
{
    requestShortText = scrStringVal("cut_meet_king_qs", o41_Game.KING_PRICE);
    passiveText = scrString("cut_meet_king_p");
}
else
{
    requestShortText = scrString("king_reject_food");
    passiveText = scrString("king_reject_food");
}
