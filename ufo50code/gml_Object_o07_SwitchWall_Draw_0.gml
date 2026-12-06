if (verify(o07__Game) && (o07__Game.introPlaying != 0 || o07__Game.tileFlicker >= 30 || (o07__Game.tileFlicker > 0 && (o07__Game.tileFlicker % 2) == 1)))
    exit;

if (verify(o07__Game) && o07__Game.state == UnknownEnum.Value_m99)
    image_index -= image_speed;

draw_self();

enum UnknownEnum
{
    Value_m99 = -99
}
