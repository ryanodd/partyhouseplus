if (keyboard_check_pressed(ord("1")))
{
    if (golfStrokes == golfStrokesMax)
    {
        golfSandRoll = !golfSandRoll;
        golfWaterRoll = !golfWaterRoll;
        golfBuster = !golfBuster;
        golfBrake = !golfBrake;
    }
    else
    {
        golfStrokes = golfStrokesMax;
    }
    
    with (o06_zPlayer)
    {
        buster = o06__Game.golfBuster;
        sandWalk = o06__Game.golfSandRoll;
        waterWalk = o06__Game.golfWaterRoll;
    }
    
    tee1 = !tee1;
    tee2 = !tee2;
    tee3 = !tee3;
    tee4 = !tee4;
    teesFound[0] = tee1;
    teesFound[1] = tee2;
    teesFound[2] = tee3;
    teesFound[3] = tee4;
}

if (keyboard_check_pressed(ord("2")))
{
    if (room == rm06_Golfania)
        global.g06_game_state = UnknownEnum.Value_100;
    else
        instance_destroy(o06_SwitchBarrier);
}

if (keyboard_check_pressed(ord("3")))
{
    golfStrokes = 3;
    
    with (o06_bCyberGopher)
        hp = 1;
}

if (keyboard_check_pressed(ord("5")))
{
    with (o06_zPlayer)
        freeMove = !freeMove;
}

if (keyboard_check_pressed(ord("6")))
    event_perform(ev_alarm, 0);

if (keyboard_check_pressed(ord("7")))
{
    with (o06_PlayerBall)
        instance_create(x, y, o06_pSand);
}

enum UnknownEnum
{
    Value_100 = 100
}
