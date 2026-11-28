
[gd_scene load_steps=1 format=3]

[node name="MobileHUD" type="CanvasLayer"]

[node name="Controls" type="Control" parent="."]
layout_mode = 3
anchors_preset = 15
anchor_right = 1.0
anchor_bottom = 1.0
grow_horizontal = 2
grow_vertical = 2

[node name="MovePad" type="TouchScreenButton" parent="Controls"]
position = Vector2(120, 560)
action = "move_left"

[node name="JumpButton" type="TouchScreenButton" parent="Controls"]
position = Vector2(1120, 560)
action = "jump"
