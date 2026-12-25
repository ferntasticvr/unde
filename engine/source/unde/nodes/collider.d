module unde.nodes.collider;
 import unde.nodes.node2d;
 import raylib : Vector2, Rectangle, CheckCollisionPointCircle, CheckCollisionPointRec;
 import std.math : sin, cos, PI;

class Collider : Node2D {
    bool contains(Vector2 point) { return false; }
}

class CircleCollider : Collider {
    float radius;
    this(float radius) { this.radius = radius; }

    override bool contains(Vector2 point) {
        return CheckCollisionPointCircle(point, this.globalPos, this.radius);
    }
}

class RectCollider : Collider {
    Vector2 size;
    this(Vector2 size) { this.size = size; }

    Rectangle rect() {
        auto p = globalPos;
        auto s = globalScale;
        float w = size.x * s.x, h = size.y * s.y;

        return Rectangle(p.x - w/2, p.y - h/2, w, h);
    }

    /// Rotate point around rect's center by the opposite of its rot
    Vector2 unrotate(Vector2 point) {
        auto center = globalPos;
        float r = -globalRot * PI / 180;
        float x = point.x - center.x, y = point.y - center.y;

        // Thanks Wikipedia
        // https://en.wikipedia.org/wiki/2D_rotation
        return Vector2(center.x + x * cos(r) - y * sin(r),
                       center.y + x * sin(r) + y * cos(r));
    }

    override bool contains(Vector2 point) {
        return CheckCollisionPointRec(unrotate(point), rect);
    }
}