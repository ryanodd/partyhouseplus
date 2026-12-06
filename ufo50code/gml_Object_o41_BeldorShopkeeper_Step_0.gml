event_inherited();

if (!verify(o41_Game))
    exit;

if (o41_Game.eventTracker[EVENT_RETURN_BOOK] || global.mmObj.type == o41_MoldokBook || global.mmStoreObj[0].type == o41_MoldokBook || global.mmStoreObj[1].type == o41_MoldokBook || instance_number(o41_MoldokBook) > 0)
{
    if (buyObject[1] == o41_MoldokBook)
    {
        buyObject[1] = buyObject[2];
        buySprite[1] = buySprite[2];
        buySubType[1] = buySubType[2];
        buyPrice[1] = buyPrice[2];
        buyName[1] = buyName[2];
        buylevel[1] = buyLevel[2];
        buyObject[2] = -4;
    }
}
