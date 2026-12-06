if (type == TYPE_CENTERED)
{
    xFirstItem = 176 - (24 * (itemTot - 1));
    xFirstItem = max(xFirstItem, 104);
}
else if (type == TYPE_SIDE)
{
    xFirstItem = 136 - (24 * (itemTot - 1));
    xFirstItem = max(xFirstItem, 88);
}
