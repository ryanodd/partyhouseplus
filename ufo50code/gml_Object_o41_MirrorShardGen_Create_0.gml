with (o41_Game)
    scrSfx(soundMirrorShatterA, 50);

scrFFrame(1);
var shard = instance_create(x - 8, y, o41_MirrorShard);
scrJPlat_Accelerate(shard, -3, -3, 1, 0);
shard = instance_create(x, y, o41_MirrorShard);
scrJPlat_Accelerate(shard, 3, -3, 1, 0);
shard = instance_create(x - 8, y - 8, o41_MirrorShard);
scrJPlat_Accelerate(shard, -2, -4, 1, 0);
shard = instance_create(x, y - 8, o41_MirrorShard);
scrJPlat_Accelerate(shard, 2, -4, 1, 0);
shard = instance_create(x - 8, y, o41_MirrorShard);
scrJPlat_Accelerate(shard, -6, -6, 1, 0);
shard = instance_create(x, y, o41_MirrorShard);
scrJPlat_Accelerate(shard, 6, -6, 1, 0);
shard = instance_create(x - 8, y - 8, o41_MirrorShard);
scrJPlat_Accelerate(shard, -4, -8, 1, 0);
shard = instance_create(x, y - 8, o41_MirrorShard);
scrJPlat_Accelerate(shard, 4, -8, 1, 0);
instance_destroy();
