module unde.nodes.node;
 import std.algorithm.mutation;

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

    void orphan(Node child) {
        if (child.parent !is this) return;

        children = children.remove!(n => n is child);
        child.parent = null;
    }

    void reparent(Node parent) {
        if (this.parent !is null) {
            this.parent.children = this.parent.children.remove!(n => n is this);
        }

        this.parent = parent;
        parent.children ~= this;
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