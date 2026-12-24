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
        DrawTextureV(tex, globalPos, Colors.WHITE);
    }
}