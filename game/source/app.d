import std.stdio;
import engine;
import raylib : Vector2;

// Testing / a template, so delete this and make your own
// but keep the root node and run() :D

class SpinningSprite2D : Sprite2D {
	this(string path) { super(path); }
	override void tick(float delta) { rot += 45 * delta; }
}

void main() {
	auto root = new Node;
	
	auto big = new SpinningSprite2D("game/assets/fern.png");
	big.pos = Vector2(400,300);
	big.scale = Vector2(0.1,0.1);

	auto small = new SpinningSprite2D("game/assets/fern.png");
	small.pos = Vector2(2000,0);
	small.scale = Vector2(0.5,0.5);

	big.adopt(small);
	root.adopt(big);

	run(root);
}