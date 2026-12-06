event_inherited();

if (!instance_exists(o09__Game))
    exit;

if (o09__Game.sector == 11 && o09__Game.state >= 0 && o09__Game.state < 300 && !o09__Game.survivalMode)
{
    scr09_EndStage();
    alarm[10] = -1;
}
