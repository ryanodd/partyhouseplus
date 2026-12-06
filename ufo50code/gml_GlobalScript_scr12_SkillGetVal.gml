function scr12_SkillGetVal(arg0, arg1, arg2)
{
    var _playerUsingSkill = arg0;
    var _targetOfSkill = arg1;
    var _skill = arg2;
    
    if (_skill == "HEAL")
    {
        var _skillVal = rand(20, 30);
        _skillVal += ceil(_skillVal * 0.5 * _playerUsingSkill.perkSPIRIT);
        _skillVal = min(_skillVal, _targetOfSkill.hpMax - _targetOfSkill.hp);
        return _skillVal;
    }
    
    if (_skill == "HEAL2")
    {
        var _skillVal = rand(60, 80);
        _skillVal += ceil(_skillVal * 0.5 * _playerUsingSkill.perkSPIRIT);
        _skillVal = min(_skillVal, _targetOfSkill.hpMax - _targetOfSkill.hp);
        return _skillVal;
    }
    
    if (_skill == "REVIVE")
    {
        var _skillVal = max(10, rand(10, 20) * _playerUsingSkill.perkSPIRIT);
        return _skillVal;
    }
    
    return 0;
}
