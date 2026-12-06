if (gotHit)
{
    gotHit = false;
    var orb = instance_create(x, y + 8, o03_FuelOrb);
    orb.direction = 270;
    orb.speed = 6;
    orb.state = 1;
    orb.pointsWorth = 0;
}
