instance_create(x, y - 24 - 16, o09_iWoodPiece);
instance_create(x - 16, (y - 24) + 16, o09_iWoodPiece);
instance_create(x + 16, (y - 24) + 16, o09_iWoodPiece);
obj = instance_create(x, y - 24 - 16, o09_iWoodPiece);
obj.sprite_index = s09_iCrateTop;
obj = instance_create(x, y, o09_iWoodPiece);
obj.sprite_index = s09_iCrateBot;
instance_destroy();
