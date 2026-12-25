# Unde

A very small (~350 semis), "hackable" 2D game engine, built with `raylib-d` (D bindings for `raylib`).

![Screenshot of the default Unde template](_docs/screenshot.png)

Unde provides a Godot-like node based architecture, with basic physics and collision detection.
Unde is designed to be quick to get started with, and easy to understand.

## Features

- Nodes.
- Callbacks - `ready`, `tick` and `render`. `ready` is called once when the node is loaded, `tick` every frame, and `render` to draw the node.
- Physics - *very* basic gravity & velocity. 
- Collision detection - simple inbuilt static and dynamic bodies (circles & rectangles). Dynamic bodies cannot collide with other dynamic bodies yet.
- Input - very simple keyboard/mouse handling, and actions.
- Rendering - supports loading images (`Sprite2D`), and basic colored rectangles & circles.
- Small codebase - trying to be easy to understand and hack to do what you want to do.

## Usage of AI

Unde was made with minimal AI usage, but there was a small bit:
- Used Brave's "quick answer" (unknown model) feature to find SAT as a method of detecting collisions
- Used Claude (Sonnet 5.6, "Medium") to fix a stubborn D error regarding module importing that I was too oblivious to solve

## Getting started

1. Clone the repo by running `git clone https://git.hackclub.app/ferntastic/unde.git`
2. Change directory to the root of the repo - `cd unde`
3. Install raylib by running `dub run raylib-d:install`
4. Run the game from the root of the project - `dub run --root=game`

### Minimal template

If you'd like to start from scratch, instead of with the demo provided, you can simply replace
`game/source/app.d` with `game/source/minimal.d` and follow the instructions inside of it.

## Example

Here's a very small example of a red spinning square. You can find a bigger project/example in
`game/source/app.d`.

```d
import unde;

class SpinningSquare : ColorRect {
    this(Vector2 size, Color color) { super(size,color); }
    override void tick(float delta) { this.rot += 45 * delta; }
}

void main() {
	GameConfig conf = { width:1280, height:720 };
	auto root = new Node;

    auto spinner = new SpinningSquare(Vector2(128,128), Colors.RED);
    spinner.pos = Vector2(640,360);

    root.adopt(spinner);
	run(root,conf);
}
```

## Dependencies

- [D programming language](https://dlang.org)
- [Dub](https://dub.pm)
- [raylib-d](https://code.dlang.org/packages/raylib-d)

## Thanks to:

- Wikipedia
- [Ken - "How does the SAT collision detection algorithm work"](https://gamedev.stackexchange.com/a/43874)
- - Amazing answer that helped me figure out how SAT works