if (scr07_CheckDrawOkay())
    exit;

if (verify(o07__Game) && o07__Game.state == UnknownEnum.Value_m99)
    image_index -= image_speed;

draw_self();

enum UnknownEnum
{
    Value_m99 = -99
}
