if (o07__Game.debugOn && o07__Game.state != UnknownEnum.Value_4)
{
    draw_text(x, y, string_upper(string_letters(object_get_name(respawnType))));
    draw_text(x, y + 8, respawnCount);
}

enum UnknownEnum
{
    Value_4 = 4
}
