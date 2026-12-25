module unde.input;

import raylib;

public alias Key = KeyboardKey;
public alias Mouse = MouseButton;

struct Input {
    // actions
                   // maybe stupid to have an array for each but Whatever
    private static Key[][string] keyActions; /// Actions that resolve to keys / key arrays
    private static Mouse[][string] mouseActions; /// Actions that resolve to mouse buttons / mouse arrays

    static void addAction(Args...)(string name, Args inputs) {
        foreach (input; inputs)
            bindToAction(name,input);
    }

    private static void bindToAction(string name, Key[] keys...) { keyActions[name] ~= keys; }
    private static void bindToAction(string name, Mouse[] buttons...) { mouseActions[name] ~= buttons; }

    static void removeAction(string name) { keyActions.remove(name); mouseActions.remove(name); }

    static bool isDown(string name) {
        foreach (key; keyActions.get(name,null))
            if (isDown(key)) return true;
        foreach (btn; mouseActions.get(name, null))
            if (isDown(btn)) return true;
        return false;
    }

    static bool isPressed(string name) {
        foreach (key; keyActions.get(name,null))
            if (isPressed(key)) return true;
        foreach (btn; mouseActions.get(name, null))
            if (isPressed(btn)) return true;
        return false;
    }

    // generic key stuff

    static bool isDown(Key key) { return IsKeyDown(key); }
    static bool isDown(Mouse button) { return IsMouseButtonDown(button); }

    static bool isPressed(Key key) { return IsKeyPressed(key); }
    static bool isPressed(Mouse button) { return IsMouseButtonPressed(button); } 

    
    static Vector2 mousePos() { return GetMousePosition(); }
}