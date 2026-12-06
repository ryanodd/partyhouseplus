with (o10_BigBlock)
{
    if (id > other.id)
        blockId = min(blockId + 1, other.blockId + 1);
}
