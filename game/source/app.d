import std.stdio;
import unde;

import raylib : Color; // TODO: Remove the stuff that uses this and replace it with unde stuff

// Testing / a template, so delete this and make your own
// but keep the root node and run() :D

class InputDetector : Node {
	private Collider target;
	this(Collider target) { this.target = target; }

	override void tick(float delta) {
		if (Input.isPressed("interact")) {
			writeln(target.contains(Input.mousePos) ? "colliding" : "aw man");
		}
	}
}

class SpinningColorRect : ColorRect {
	this(Vector2 size, Color color) { super(size,color); }
	override void tick(float delta) { rot += 45 * delta; }
}

class SpinningColorCircle : ColorCircle {
	this(float radius, Color color) { super(radius,color); }
	override void tick(float delta) { rot += 45 * delta; }
}

void main() {
	auto root = new Node;
	
	auto big = new SpinningColorCircle(128,Color(100,255,100));
	auto bigCol = new RectCollider(Vector2(1280,960));
	big.pos = Vector2(400,300);
	big.scale = Vector2(0.1,0.1);

	auto small = new SpinningColorRect(Vector2(512,512),Color(50,255,50));
	small.pos = Vector2(1000,0);
	small.scale = Vector2(0.5,0.5);

	Input.addAction("interact", Key.KEY_E, Key.KEY_SPACE, Mouse.MOUSE_BUTTON_LEFT);

	auto inputDetector = new InputDetector(bigCol);

	big.adopt(bigCol);
	big.adopt(small);
	root.adopt(big);

	root.adopt(inputDetector);

	run(root);
}