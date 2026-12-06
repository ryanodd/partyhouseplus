event_inherited();
hp = 60;
shootType = 7;
treasure = 2;

for (i = 0; i < 4; i++)
{
    obj = instance_create(x, y, o37_eBossMechBaby);
    obj.angle = degtorad(90 * i);
}
