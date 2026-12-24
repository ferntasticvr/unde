module engine.nodes.node2d;
 import raylib : Vector2;
 import engine.nodes.node;

class Node2D : Node {
    Vector2 pos = Vector2(0,0);

    Vector2 globalPos() {
        for (auto p = parent; p !is null; p = p.parent)
            if (auto n = cast(Node2D) p) { // jank but this just checks if the parent is a node2d
                auto parentGlobalPosition = n.globalPos; // technically not the parent if the parent doesnt inherit from
                                                         // a node2d but shut up it's fine it works it's not bad :)))))
                                                         // ALSO, n.globalPos recursion as it calls globalPos on the other one :)
                return Vector2(parentGlobalPosition.x + pos.x, parentGlobalPosition.y + pos.y);
            }
        return pos;
    }
}