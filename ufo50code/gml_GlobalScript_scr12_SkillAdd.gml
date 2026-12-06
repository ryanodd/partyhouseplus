function scr12_SkillAdd()
{
    if (!instance_exists(o12__Game))
        return false;
    
    var _skill = argument[0];
    var _player = o12__Game.party[argument[1]];
    var _playSound = false;
    
    if (!instance_exists(_player))
        return false;
    
    if (argument_count > 2)
        _playSound = argument[2];
    
    for (var i = 0; i < 10; i++)
    {
        if (_player.skills[i] == _skill)
            return false;
    }
    
    for (var i = 0; i < 10; i++)
    {
        if (_player.skills[i] == "")
        {
            if (_playSound)
            {
                with (o12__Game)
                    scrSfx(soundLearnSkill, 60);
            }
            
            _player.skills[i] = _skill;
            return true;
        }
    }
    
    return false;
}
