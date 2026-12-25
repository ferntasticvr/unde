module unde.app;

import raylib;
import unde.nodes.node;
import unde.config;
import std.string;
import unde.physics;

void run(Node root, GameConfig c = GameConfig.init) {
    InitWindow(c.width,c.height,c.windowTitle.toStringz);
    scope(exit) CloseWindow();
    SetTargetFPS(c.fps);

    while(!WindowShouldClose()) {
        physicsStep(root, GetFrameTime(), c.gravity);
        root.tickRecurse(GetFrameTime());
        
        BeginDrawing();
        ClearBackground(Colors.BLACK);
        root.renderRecurse();
        EndDrawing();
    }
}