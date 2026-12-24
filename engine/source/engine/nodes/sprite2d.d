module engine.nodes.sprite2d;
 import engine.nodes.node2d;
 import raylib;
 import std.string;

class Sprite2D : Node2D {
    // TODO: Scaling, etc
    private string texPath;
    private Texture2D tex;

    this(string texPath) { this.texPath = texPath; }

    override void ready() { tex = LoadTexture(texPath.toStringz); }

    override void render() {
        auto pos = globalPos;
        auto s = globalScale;
        float w = tex.width * s.x, h = tex.height * s.y;

        DrawTexturePro(tex,
            Rectangle(0,0,tex.width,tex.height),
            Rectangle(pos.x,pos.y,w,h),
            Vector2(w/2,h/2), // center
            globalRot, Colors.WHITE);
    }
}