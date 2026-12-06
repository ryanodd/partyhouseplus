if (!hit)
{
    hit = true;
    
    if (place_meeting(x, y, oEnemy))
    {
        var ccount = instance_number(oEnemy);
        var ccollision;
        
        for (var i = 0; i < ccount; i++)
            ccollision[i] = instance_find(oEnemy, i);
        
        for (var i = 0; i < ccount; i++)
        {
            if (place_meeting(x, y, ccollision[i]))
            {
                with (ccollision[i])
                    scrUFOeDamageB(1, 0);
            }
        }
    }
}
