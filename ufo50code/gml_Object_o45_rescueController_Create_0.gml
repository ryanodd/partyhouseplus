depth = 500;
MAP_WIDTH = 8;
MAP_HEIGHT = 10;
TILE_SIZE = 16;
TILE_XOFFSET = 4.5;
TILE_YOFFSET = 0;
MAP = ds_grid_create(MAP_WIDTH, MAP_HEIGHT);
astar = -1;
turn_delay = 0;
turn_count = 0;
to_rescue = 0;
SPRITE_RESCUE_OCTAVIO = 0;
SPRITE_RESCUE_ENGLE = 6;
SPRITE_RESCUE_GUIN = 3;
SPRITE_RESCUE_HUXLEY = 9;
SPRITE_RESCUE_GRUNT = 12;
SPRITE_RESCUE_GRUNT_SHOOT = 21;
SPRITE_RESCUE_SNIPER = 16;
SPRITE_RESCUE_SNIPER_HIDE = 18;
SPRITE_RESCUE_JETPACKER = 23;
SPRITE_RESCUE_MINIGUNNER = 25;
SPRITE_RESCUE_GRENADIER = 13;
SPRITE_RESCUE_GRENADE = 30;
SPRITE_RESCUE_ZZZ = 31;
SPRITE_RESCUE_CARD = 27;
SPRITE_RESCUE_SLAIN = 28;
spawn_list = ds_list_create();
ds_list_add(spawn_list, UnknownEnum.Value_3, UnknownEnum.Value_3, UnknownEnum.Value_5, UnknownEnum.Value_7);

if (o45__Game.missionStatus.octavio.captured)
    ds_list_add(spawn_list, UnknownEnum.Value_9);

if (o45__Game.missionStatus.engle.captured)
    ds_list_add(spawn_list, UnknownEnum.Value_10);

if (o45__Game.missionStatus.guin.captured)
    ds_list_add(spawn_list, UnknownEnum.Value_6);

if (o45__Game.missionStatus.huxley.captured)
    ds_list_add(spawn_list, UnknownEnum.Value_4);

scrShuffle(spawn_list);

if (o45__Game.deaths > 2)
    ds_list_add(spawn_list, UnknownEnum.Value_6);

if (o45__Game.deaths > 4)
    ds_list_add(spawn_list, UnknownEnum.Value_4);

endMissionCount = 0;

enum UnknownEnum
{
    Value_3 = 3,
    Value_4,
    Value_5,
    Value_6,
    Value_7,
    Value_9 = 9,
    Value_10
}
