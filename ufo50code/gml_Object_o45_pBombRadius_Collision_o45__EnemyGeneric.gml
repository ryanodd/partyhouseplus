with (other.id)
{
    if (hp > 0 && invincibility == 0 && other.alarm[0] == 55 && object_index != o45_eShootable)
    {
        if (object_index != o45_ePsycow)
            hp -= 20;
        else
            hp -= 5;
        
        worth += 10;
        
        if (blink == 0)
        {
            blink = 10;
            alarm[11] = 1;
        }
        
        if (hp <= 0 && instance_exists(o45__pEngle))
        {
            if (o45__pEngle.comboCount > 0)
                o45__pEngle.combo = min(o45__pEngle.combo + 1, 5);
            
            o45__pEngle.comboCount = max(120 - (10 * (o45__pEngle.combo - 2)), 80);
        }
    }
}
