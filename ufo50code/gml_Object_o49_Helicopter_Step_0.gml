event_inherited();

if (instance_place(x, y, o49__Wall))
    instance_destroy();

if (invincibleTimer)
{
    invincibleTimer--;
    isFlickering = true;
}
else
{
    isFlickering = false;
}

if (!invincibleTimer && !dashTimer && collision_rectangle(bbox_left + 2, bbox_top + 2, bbox_right - 2, bbox_bottom - 2, o49__Enemy, 0, 0))
    die = true;

var spike = collision_rectangle(bbox_left + 2, bbox_top + 2, bbox_right - 2, bbox_bottom - 2, o49_Spike, 0, 0);

if (!invincibleTimer && !dashTimer && verify(spike))
{
    if (verify(spike.owner))
    {
        if (spike.owner.myColor != myColor)
            die = true;
    }
}

if (die)
{
    var deathAnimation = instance_create(x, y, o49_EnemyDeath);
    
    if (verify(deathAnimation))
    {
        deathAnimation.sprite_index = sprite_index;
        deathAnimation.image_angle = image_angle;
        deathAnimation.depth = 100;
        deathAnimation.myColor = myColor;
    }
    
    instance_destroy();
}
