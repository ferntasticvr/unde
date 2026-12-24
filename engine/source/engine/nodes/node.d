module engine.nodes.node;

class Node {
    Node parent;
    Node[] children;
    private bool active; /// Has ready() been ran on this Node?

    void ready() {}
    void tick(float delta) {}
    void render() {}

    void adopt(Node child) {
        child.parent = this;
        children ~= child;
    }

    final void tickRecurse(float delta) {
        if (!active) {
            ready();
            active = true;
        }

        tick(delta);
        foreach(child;children) child.tickRecurse(delta);
    }

    final void renderRecurse() {
        render();
        foreach (child;children) child.renderRecurse();
    }
}