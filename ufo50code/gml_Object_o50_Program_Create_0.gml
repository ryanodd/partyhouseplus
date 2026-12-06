if (!verify(o50_Game))
{
    instance_destroy();
    exit;
}

NUM_ACTIONS = o50_Game.NUM_ACTIONS_PER_GOD;

for (var i = 0; i < NUM_ACTIONS; i++)
    actions[i] = instance_create(-32, -32, o50_Action);
