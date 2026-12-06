var player = instance_position(x + 16, y + 32, o07_Player);

if (instance_exists(player) && doSave)
{
    event_user(0);
}
else if (!place_meeting(x, y, o07_Player))
{
    sprite_index = s07_SaveStationOff;
    doSave = true;
}
