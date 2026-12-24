import std.stdio;
import engine;

void main() {
	auto root = new Node;
	auto coolSprite = new Sprite2D("game/assets/fern.png");

	root.adopt(coolSprite);

	run(root);
}