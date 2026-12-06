with (other.id)
{
    if (hp > 0 && invincibility == 0)
    {
        hp -= other.damage;
        
        if (hp <= 0 && object_index != o45_eShootable)
        {
            var _type = object_index;
            
            with (o45__Game)
            {
                if (_type == o45_eCommando)
                    scrSfx(soundCommandoDie, 80, false, false);
                else if (_type == o45_eManiyak)
                    scrSfx(soundManiyakDie, 80, false, false);
                else if (_type == o45_ePsycow)
                    scrSfx(soundPsycowDie, 80, false, false);
                else
                    scrSfx(soundEnemyDie, 55, false, false);
            }
            
            if (o45__pEngle.comboCount > 0 && o45__pEngle.combo < 5)
                o45__pEngle.combo = min(o45__pEngle.combo + 1, 5);
            
            o45__pEngle.comboCount = max(120 - (10 * (o45__pEngle.combo - 2)), 80);
        }
        else if (o45__pEngle.combo > 1 && object_index != o45_eShootable)
        {
            o45__pEngle.comboCount = min(o45__pEngle.comboCount + 10, max(120 - (10 * (o45__pEngle.combo - 2)), 80));
        }
        
        if (blink == 0)
        {
            blink = 10;
            alarm[11] = 1;
        }
    }
}
