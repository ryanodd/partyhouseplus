if (tWiggle-- <= 0)
{
    instance_create(x, y, o06_Bush);
    instance_destroy(self, false);
}
