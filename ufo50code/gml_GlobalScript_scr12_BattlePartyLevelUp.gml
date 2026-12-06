function scr12_BattlePartyLevelUp(arg0, arg1)
{
    var _p = party[arg0];
    var _inBattle = arg1;
    _p.level += 1;
    str1 = "";
    str2 = "";
    m = ceil(_p.vit / 4);
    
    if (_p.type == 1 || _p.type == 6)
    {
        if (_p.level < 11)
            m += rand(8, 12);
        else if (_p.level < 21 && (_p.level % 2) == 0)
            m += rand(8, 12);
        else if (_p.level < 31 && (_p.level % 4) == 0)
            m += rand(8, 12);
        else if ((_p.level % 6) == 0)
            m += rand(8, 12);
    }
    else if (_p.type == 2)
    {
        if (_p.level < 5 && (_p.level % 2) == 0)
            m += rand(8, 12);
        else if (_p.level < 11 && (_p.level % 4) == 0)
            m += rand(8, 12);
        else if (_p.level < 21 && (_p.level % 6) == 0)
            m += rand(8, 12);
        else if ((_p.level % 8) == 0)
            m += rand(8, 12);
    }
    else if (_p.type == 8)
    {
        if (_p.level < 5 && (_p.level % 2) == 0)
            m += rand(4, 6);
        else if (_p.level < 11 && (_p.level % 4) == 0)
            m += rand(4, 6);
        else if (_p.level < 21 && (_p.level % 6) == 0)
            m += rand(4, 6);
        else if ((_p.level % 8) == 0)
            m += rand(4, 6);
    }
    else if (_p.level < 11 && (_p.level % 2) == 0)
    {
        m += rand(8, 12);
    }
    else if (_p.level < 21 && (_p.level % 4) == 0)
    {
        m += rand(8, 12);
    }
    else if (_p.level < 31 && (_p.level % 6) == 0)
    {
        m += rand(8, 12);
    }
    else if ((_p.level % 8) == 0)
    {
        m += rand(8, 12);
    }
    
    if ((_p.hpMax + m) > 999)
        m = 999 - _p.hpMax;
    
    var _exclamationPointPlusSpace = "! ";
    
    if (global.language == global.LANG_JAPANESE)
        _exclamationPointPlusSpace = "！ ";
    
    str1 += (scrString("battle_hp_up") + string(m) + _exclamationPointPlusSpace);
    _p.hpMax += m;
    _p.hp += m;
    
    if (_p.wis > 0)
    {
        _p.spMax += ceil(_p.wis / 4);
        _p.sp += ceil(_p.wis / 4);
        var _exclamationPoint = "!";
        
        if (global.language == global.LANG_JAPANESE)
            _exclamationPoint = "！";
        
        str1 += (scrString("battle_sp_up") + string(ceil(_p.wis / 4)) + _exclamationPoint);
    }
    
    if ((_p.growthATK == 0 && (_p.level % 4) == 0) || (_p.growthATK == 1 && (_p.level % 2) == 0) || _p.growthATK == 2)
    {
        if (_p.atkMax < 999)
        {
            _p.atkMax += 1;
            _p.atk = _p.atkMax;
            str2 += (scrString("battle_atk_up") + " ");
        }
    }
    
    if ((_p.growthDEF == 0 && (_p.level % 4) == 0) || (_p.growthDEF == 1 && (_p.level % 2) == 0) || _p.growthDEF == 2)
    {
        if (_p.defMax < 999)
        {
            _p.defMax += 1;
            _p.def = _p.defMax;
            str2 += (scrString("battle_def_up") + " ");
        }
    }
    
    if ((_p.growthSPD == 0 && (_p.level % 4) == 0) || (_p.growthSPD == 1 && (_p.level % 2) == 0) || _p.growthSPD == 2)
    {
        _p.spdMax += 1;
        _p.spd = _p.spdMax;
        str2 += (scrString("battle_spd_up") + " ");
    }
    
    if ((_p.growthEVD == 0 && (_p.level % 4) == 0) || (_p.growthEVD == 1 && (_p.level % 2) == 0) || _p.growthEVD == 2)
    {
        if (_p.evdMax < 60)
        {
            _p.evdMax += 1;
            _p.evd = _p.evdMax;
            str2 += scrString("battle_evd_up");
        }
    }
    
    if ((_p.growthVIT == 0 && (_p.level % 4) == 0) || (_p.growthVIT == 1 && (_p.level % 2) == 0) || _p.growthVIT == 2)
        _p.vit += 4;
    
    if ((_p.growthWIS == 0 && (_p.level % 4) == 0) || (_p.growthWIS == 1 && (_p.level % 2) == 0) || _p.growthWIS == 2)
        _p.wis += 2;
    
    if ((_p.growthRES == 0 && (_p.level % 4) == 0) || (_p.growthRES == 1 && (_p.level % 2) == 0) || _p.growthRES == 2)
        _p.res += 2;
    
    if (_inBattle)
        scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, str1, str2, "");
}
