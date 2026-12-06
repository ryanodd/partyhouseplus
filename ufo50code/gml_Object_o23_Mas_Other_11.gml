trigSoundStageInit = true;
tableSpread = 25;
var _currHole = stageSequence[global.g23_currStage];
var _currY = holeSub[_currHole] * 224;
var _currSpawn = collision_rectangle(0, _currY, 1536, _currY + 160, o23_PSpawn, 0, 0);
var _currGoal = collision_rectangle(0, _currY, 1536, _currY + 160, o23_Goal, 0, 0);
xSpawn = _currSpawn.x + 8;
ySpawn = _currSpawn.y + 12;
subRoomWidth = holeLength[_currHole] * 384;

for (var i = 0; i < global.numPlayers; i++)
{
    player[i] = instance_create(xSpawn, ySpawn, o23_Ball);
    
    with (player[i])
    {
        num = i;
        subRoomWidth = other.subRoomWidth;
        currGoal = _currGoal;
        event_user(EVENT_SHOT_SETUP);
        lastDist = goalDist;
        
        if (i == 1)
            depth = -40;
    }
}

set_view(subRoomWidth - 384, _currY);
var _yview = camera_get_view_y(view_get_camera(0));

with (o23__enemyA)
{
    if (y >= _yview && y < (_yview + 224))
        active = true;
}

with (o23__enemyB)
{
    if (y >= _yview && y < (_yview + 224))
        active = true;
}

for (var i = 0; i < subRoomWidth; i += 16)
    instance_create(i, _currY - 16, o23_B);

for (var i = _currY; i < (_currY + 224); i += 16)
{
    instance_create(-16, i, o23_B);
    instance_create(subRoomWidth, i, o23_B);
}

instance_create(x, y, o23_DM);
scr23_SetDM(DM_STAGE_INTRO, false, -1, holeName[_currHole]);
