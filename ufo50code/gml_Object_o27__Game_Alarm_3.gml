instance_create(endCreateX, endCreateY, o27__Follower);
endCreateX += 16;

if (endCreateX > 272)
{
    endCreateX = 96;
    endCreateY += 16;
}

if (endCreateY <= 208)
{
    alarm[3] = 5;
}
else
{
    state = 200;
    substate = 0;
}
