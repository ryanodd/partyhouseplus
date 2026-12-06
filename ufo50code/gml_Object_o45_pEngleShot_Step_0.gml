move_towards_point(targetX, targetY, 8);

if (distance_to_point(targetX, targetY) <= 4)
{
    with (instance_create(targetX, targetY, o45_pEngleHit))
        damage = max(o45__pEngle.combo, 1);
    
    instance_create(targetX, targetY, oFX_WhiteBall);
    instance_destroy();
}
