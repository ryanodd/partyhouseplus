function scrDefineGenres()
{
    global.NUM_GENRES = 9;
    global.GENRE_NAMES[UnknownEnum.Value_0] = scrStringManual("genre_adventure", 0);
    global.GENRE_NAMES[UnknownEnum.Value_1] = scrStringManual("genre_arcade", 0);
    global.GENRE_NAMES[UnknownEnum.Value_2] = scrStringManual("genre_platformer", 0);
    global.GENRE_NAMES[UnknownEnum.Value_3] = scrStringManual("genre_puzzle", 0);
    global.GENRE_NAMES[UnknownEnum.Value_4] = scrStringManual("genre_rpg", 0);
    global.GENRE_NAMES[UnknownEnum.Value_5] = scrStringManual("genre_shooter", 0);
    global.GENRE_NAMES[UnknownEnum.Value_6] = scrStringManual("genre_sport", 0);
    global.GENRE_NAMES[UnknownEnum.Value_7] = scrStringManual("genre_strategy", 0);
    global.GENRE_NAMES[UnknownEnum.Value_8] = scrStringManual("genre_simulation", 0);
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_3,
    Value_4,
    Value_5,
    Value_6,
    Value_7,
    Value_8
}
