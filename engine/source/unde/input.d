module unde.input;

import raylib;

public alias Key = KeyboardKey;
public alias Mouse = MouseButton;

struct Input {
    static bool isDown(Key key) { return IsKeyDown(key); }
    static bool isDown(Mouse button) { return IsMouseButtonDown(button); }

    static bool isPressed(Key key) { return IsKeyPressed(key); }
    static bool isPressed(Mouse button) { return IsMouseButtonPressed(button); } 
}