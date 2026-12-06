var _dest = false;
var _d = 100;
var _e = -4;
var _stop = false;
var _skipQueen = false;

if (o35_Game.isPowerful)
    attackPow = floor(attackPow * 1.5);

with (o35_eBroodQueenArm)
{
    if (place_meeting(x, y, other.id) && hp > 0)
    {
        _skipQueen = true;
        _stop = true;
    }
}

with (o35__Enemy)
{
    if (place_meeting(x, y, other.id) && hp > 0)
    {
        if (object_index == o35_eBroodQueen && _skipQueen)
        {
        }
        else if (inForeground || other.canPierce)
        {
            var hprev = hp;
            var _bonus = 0;
            
            if (armored)
            {
                if (other.bonusVsArmor > 0)
                    other.attackPow += other.bonusVsArmor;
                else if (other.bonusVsArmor < 0)
                    other.attackPow = max(other.attackPow - other.bonusVsArmor, 1);
            }
            else if (other.bonusVsArmor < 0)
            {
                other.attackPow += abs(other.bonusVsArmor);
            }
            else if (other.bonusVsArmor > 0)
            {
                other.attackPow = max(other.attackPow - other.bonusVsArmor, 1);
            }
            
            if (other.ignoreDef)
                scr35_EnemyHit(id, other.id, other.attackPow);
            else
                scr35_EnemyHit(id, other.id, max(other.attackPow - scrIRandomRange(ceil(defense * 0.25), defense), 1));
            
            if (hp < hprev)
            {
                o35_Game.mp = min(o35_Game.mp + 1, o35_Game.mpMax);
                o35_Game.isPowerful = max(o35_Game.isPowerful - 1, 0);
                
                if (other.isCritical && !(other.critVsArmor == -1 && armored) && !(other.critVsArmor == 1 && !armored))
                {
                    if (hp > 0)
                    {
                        with (o35_Game)
                            scrSfx(soundEnemyDamageCrit, 51);
                    }
                    
                    with (scrTextPopup(x, y, scrString("strike_crit"), 60))
                        depth = -1000;
                    
                    other.isCritical = false;
                    
                    if (other.canStun)
                    {
                        if (hp > 0)
                        {
                            with (o35_Game)
                                scrSfx(soundEnemyDamageStun, 51);
                        }
                        
                        state = UnknownEnum.Value_5;
                        stunCount = stunCountLong * 3;
                        animCount = stunCountLong * 3;
                        
                        with (scrTextPopup(x, y, scrString("strike_stun"), 60))
                        {
                            depth = -1000;
                            y += 10;
                        }
                        
                        other.canStun = false;
                    }
                    
                    o35_Player.critChance = 0;
                }
                else
                {
                    o35_Player.critChance += other.critIncrement;
                }
            }
            
            _dest = true;
            
            if (_stop)
                break;
        }
    }
}

if (_dest)
    instance_destroy();

enum UnknownEnum
{
    Value_5 = 5
}
