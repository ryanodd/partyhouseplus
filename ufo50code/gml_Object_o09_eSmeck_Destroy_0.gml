event_inherited();

if (!instance_exists(o09__Game))
    exit;

if (o09__Game.sector == 33 && o09__Game.state >= 0 && o09__Game.state < 300)
{
    with (o09__Game)
        scrSfx(soundSmeckMutate[0], 70);
    
    instance_create(x, y, o09_eSmeckMut);
}
