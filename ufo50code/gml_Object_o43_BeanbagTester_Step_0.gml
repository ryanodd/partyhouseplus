event_inherited();
var athlete = instance_place(x, y, o43_Athlete);

if (verify(athlete))
{
    if (athlete.team != throwerTeam && athlete.id != justHitID)
    {
        hits++;
        justHitID = athlete.id;
    }
    else if (athlete.team == throwerTeam && athlete.id != thrower)
    {
        hits = -5;
    }
}

if (justBounced)
    justHitID = -4;

lifeTimer++;

if (lifeTimer >= 35)
    instance_destroy();

if (abs(deltaX) <= 1 && abs(deltaY) <= 1)
    instance_destroy();
