timer += 0.5;

if (timer >= 32)
{
    var p = fightID;
    
    with (o42_Game)
    {
        maxHP[p] = hpAmount;
        var charIndex = char[p];
        fighter[p] = instance_create(other.x, other.y, charObj[charIndex]);
        
        if (verify(fighter[p]))
        {
            if ((p == 0 || numPlayers == 2) && !global.attractMode)
                fighter[p].controller = p + 1;
            else
                fighter[p].controller = 0;
            
            fighter[p].fightID = p;
            fighter[p].d = fighter[p].MEDIUM;
            fighter[p].hp = maxHP[p];
            fighter[p].rings = 0;
            fighter[p].faceDirection = other.image_xscale;
            
            if (alt[p])
                fighter[p].sprite_index = charSpriteAlt[char[p]];
            
            fighter[p].invincible = 48;
        }
    }
    
    instance_destroy();
}
