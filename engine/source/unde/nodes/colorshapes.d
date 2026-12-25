module unde.nodes.colorshapes;
 import raylib : Color, Vector2, DrawRectanglePro, Rectangle, DrawCircleV;
 import unde.nodes.node2d;

class ColorRect : Node2D {
    Vector2 size;
    Color color;

    this(Vector2 size, Color color) { this.size = size; this.color = color; }

    override void render() {
        auto p = globalPos;
        auto s = globalScale;
        float w = size.x * s.x, h = size.y * s.y;

        DrawRectanglePro(Rectangle(p.x,p.y,w,h), Vector2(w/2,h/2), globalRot, color);
    }
}

class ColorCircle : Node2D {
    float radius;
    Color color;

    this(float radius, Color color) { this.radius = radius; this.color = color; }

    override void render() {
        DrawCircleV(globalPos, radius * globalScale.x, color);
    }
}