if (image_index == 2)
    x += (4 * face);
else
    x += (3 * face);

var enemy = instance_place(x, y, oEnemy);
var crumble = instance_place(x, y, oUFOCrumble);

if (enemy)
{
    with (enemy)
        scrUFOeDamageB(other.damage, 0);
    
    instance_destroy();
}
else if (crumble)
{
    with (crumble)
        scrUFOeDamageB(other.damage, 0);
    
    instance_destroy();
}
else if (place_meeting(x, y, oBlockPar))
{
    if (bomb)
    {
        var b = instance_create(x, y, o38_PBomb);
        b.dir = (90 - (90 * face)) + bombdir;
        b.face = sign(bombdir);
        
        with (b)
        {
            var safety = 0;
            
            while (place_meeting(x, y, oBlockPar))
            {
                x -= other.face;
                
                if (safety++ >= 10)
                    break;
            }
            
            safety = 0;
            
            while (!place_meeting(x + other.face, y, oBlockPar))
            {
                x += other.face;
                
                if (safety++ >= 10)
                    break;
            }
        }
        
        bomb = false;
    }
    
    if (!phantom)
        instance_destroy();
}
else if (t++ == 16)
{
    instance_destroy();
}
