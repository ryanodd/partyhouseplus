if (instance_exists(dad))
{
    if (dad.setup == 20)
        exit;
    
    var sPoint = dad.spawn[dad.currStage];
    var egg = instance_create(-1000, -1000, o28_Egg);
    egg.image_index = myId;
    egg.sUfo = sUfo;
    egg.human = human;
    egg.dad = dad;
    egg.firstSpawn = false;
    egg.myId = myId;
    egg.num = num;
    egg.sNum = sNum;
    egg.lap = lap;
    egg.lapPos = lapPos;
    egg.inGoal = inGoal;
    egg.vspeed = 0;
    egg.gravity = 0;
    egg.xshot = sPoint.x + 8;
    egg.yshot = sPoint.y + 8;
    egg.state = 10;
    
    if (inGoal)
        egg.state = -1;
    
    dad.racer[sNum] = egg;
    
    with (dad)
        scr28_RankUpdate();
}
