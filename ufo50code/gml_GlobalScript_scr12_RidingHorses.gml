function scr12_RidingHorses(arg0)
{
    if (!instance_exists(o12__Game))
        return false;
    
    var _playerTemp = o12__Game.party[0];
    
    if (!instance_exists(_playerTemp))
        return false;
    
    if (arg0)
        return _playerTemp.type > 8;
    
    return _playerTemp.type > 8 || o12__Game.rideHorse == o12__Game.HORSE_RENTED_RIDING;
}
