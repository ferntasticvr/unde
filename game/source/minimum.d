// Here's the bare minimum to get up and running with Unde.
// You will want to copy this and replace app.d (the demo)!

import unde;

// Rename this to "main()" instead of "minimum()" (this just avoids naming conflicts)
void minimum() {
	GameConfig conf = { width:1280, height:720, windowTitle:"Unde Template" }; // You can also omit this and not pass
																			   // a config to run() to use the default.
	auto root = new Node;
	run(root,conf);
}
