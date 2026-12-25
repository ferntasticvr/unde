module unde.config;
 import unde : Color, Colors;

struct GameConfig {
    int width = 800;
    int height = 600;
    string windowTitle = "game";

    int fps = 60;
    
    float gravity = 980;

    Color bgColor = Colors.BLACK;
}