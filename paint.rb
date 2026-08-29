require 'gosu'
require 'fiddle'

lib = Fiddle.dlopen(File.expand_path("paint.dll", __dir__));

$set_pixels = Fiddle::Function.new(
    lib['set_pixels'],
    [
        Fiddle::TYPE_VOIDP,
        Fiddle::TYPE_VOIDP,
        Fiddle::TYPE_INT
    ],
    Fiddle::TYPE_VOID
);

$create_canvas = Fiddle::Function.new(
    lib['create_canvas'],
    [
        Fiddle::TYPE_INT,
        Fiddle::TYPE_INT
    ],
    Fiddle::TYPE_VOIDP
);

$destroy_canvas = Fiddle::Function.new(
    lib['destroy_canvas'],
    [Fiddle::TYPE_VOIDP],
    Fiddle::TYPE_VOID
);

class GameWindow < Gosu::Window
    def initialize
        @mouse_down = false;
        @size = [1000, 1000];

        super(@size[0], @size[1], fullscreen: false);

        @pixel_count = @size[0] * @size[1];

        @canvas = $create_canvas.call(
            @size[0],
            @size[1]
        );

        @canvas_ptr = Fiddle::Pointer.new(@canvas);
    end

    def button_down(id)
        @mouse_down = true if id == Gosu::MS_LEFT;
    end

    def button_up(id)
        @mouse_down = false if id == Gosu::MS_LEFT;
    end

    def update
        return unless @mouse_down;

        indices = [];

        (-4..4).each do |dy|
            (-4..4).each do |dx|
                x = mouse_x.to_i + dx;
                y = mouse_y.to_i + dy;

                next if x < 0 || x >= @size[0];
                next if y < 0 || y >= @size[1];

                indices << y * @size[0] + x;
            end
        end

        buffer = indices.pack("i*");

        $set_pixels.call(
            @canvas,
            buffer,
            indices.length
        );
    end

    def draw
        blob = @canvas_ptr[
            0,
            @pixel_count * Fiddle::SIZEOF_INT
        ];

        image = Gosu::Image.from_blob(
            @size[0],
            @size[1],
            blob
        );

        image.draw(0, 0, 0);
    end

    def close
        $destroy_canvas.call(@canvas);
        super;
    end

end

window = GameWindow.new;
window.show;
