module engine.nodes.node2d;
 import std.math : cos, sin, PI;
 import raylib : Vector2;
 import engine.nodes.node;

class Node2D : Node {
    Vector2 pos = Vector2(0,0);
    Vector2 scale = Vector2(1,1);
    float rot = 0; /// Degrees

    Node2D parentNode2D() {
        for (auto p = parent; p !is null; p = p.parent) {
            if (auto n = cast(Node2D) p) return n; // jank but this just checks if the parent is a node2d and returns if so
        }
        return null;
    }

    float globalRot() {
        auto p = parentNode2D;
        return p ? p.globalRot + rot : rot;
    }

    Vector2 globalScale() {
        auto p = parentNode2D;
        if (!p) return scale;
        auto s = p.globalScale;
        return Vector2(s.x * scale.x, s.y * scale.y);
    }

    Vector2 globalPos() {
        auto p = parentNode2D;
        if (!p) return pos;

        auto s = p.globalScale;
        float x = pos.x * s.x, y = pos.y * s.y;
        float r = p.globalRot * PI / 180;
        auto base = p.globalPos;

        // Thanks Wikipedia
        // https://en.wikipedia.org/wiki/2D_rotation
        return Vector2(base.x + x * cos(r) - y * sin(r),
                       base.y + x * sin(r) + y * cos(r));
    }
}