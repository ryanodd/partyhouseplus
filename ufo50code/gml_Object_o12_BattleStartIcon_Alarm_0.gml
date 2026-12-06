oGame.fadeOut = true;

with (o12__Game)
{
    state = GAMESTATE_BATTLE;
    substate = -1;
    enemyGenChance = 0;
    battlesFought += 1;
    battleStartX = party[0].x;
    battleStartY = party[0].y;
    
    if (battleType != 0)
        battleCanRun = false;
    
    scr12_BGM();
}

var _currPlayer = o12__Game.party[0];

with (o12_mapEnemy)
    instance_destroy();

with (o12_battleBG)
    instance_destroy();

with (oTextBox)
    instance_destroy();

var _battle = instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), o12_battleBG);

if (room == rm12_CowboysMap)
{
    var _tileCheck = scr12_TileCheck(_currPlayer.x + 8, _currPlayer.y + 8);
    
    if (_tileCheck == "BRUSH" || _tileCheck == "BRUSH_BIG")
        _battle.n = 11;
    else if (_tileCheck == "SWAMP" || _tileCheck == "SWAMP_BIG")
        _battle.n = 12;
    else if (_tileCheck == "GRAY" || _tileCheck == "GRAY_BIG")
        _battle.n = 16;
}

instance_destroy();
