module engine.app;

import raylib;
import engine.nodes.node;

void run(Node root) { // TODO: Provide a config in some way shape or form so that like window size can be changed etc
    InitWindow(800,600,"game");
    scope(exit) CloseWindow();
    SetTargetFPS(60);

    while(!WindowShouldClose()) {
        root.tickRecurse(GetFrameTime());
        
        BeginDrawing();
        ClearBackground(Colors.BLACK);
        root.renderRecurse();
        EndDrawing();
    }
}