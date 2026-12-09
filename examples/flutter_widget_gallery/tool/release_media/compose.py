"""Compose a looping widget banner from the Flutter capture_test.dart renders.

From the gallery, set WIDGET_CAPTURE_DIR and run flutter test on the capture
file. Run this script with the capture directory and package media directory
as arguments. Requires Pillow.
"""
from math import cos, pi
from pathlib import Path
import sys

from PIL import Image, ImageDraw, ImageFont

captures, destination = map(Path, sys.argv[1:])
destination.mkdir(parents=True, exist_ok=True)
fonts = destination.parent / "assets/fonts"
height, left, width, gutter = 480, 368, 368, 6
columns = (
    (["studio", "library", "dropdown", "calendar", "table"], "#f6f6f7"),
    (["mixer", "preferences", "dialog", "popup", "submenu", "feedback"], "#151917"),
)
# Type remains anchored and readable while the two specimen lanes advance.
canvas = Image.new("RGB", (left + 2 * width + gutter, height), "#182019")
draw = ImageDraw.Draw(canvas)
def label(x, y, value, size, weight, color):
    font = ImageFont.truetype(str(fonts / f"{weight}.ttf"), size)
    draw.text((x, y), value, font=font, fill=color, anchor="lt")

pale, lime, muted = "#f2f5eb", "#cef391", "#bdc9ba"
label(29, 31, "MATERIAL WIDGET GALLERY", 13, 600, muted)
draw.line((29, 63, left - 30, 63), fill="#475446")
label(24, 93, "Soft UI", 71, 500, pale)
label(24, 175, "for Flutter", 61, 500, lime)
label(29, 286, "Familiar widgets.", 18, 400, pale)
label(29, 316, "One shared finish.", 18, 400, pale)
label(29, 406, "Light + dark", 15, 500, muted)
label(207, 406, "Soft Surface", 15, 500, muted)
draw.line((29, 390, left - 30, 390), fill="#475446")

lanes, stops = [], []
for names, background in columns:
    tiles = []
    for name in names:
        with Image.open(captures / f"{name}.png") as image:
            tile = image.convert("RGB").resize(
                (width, round(image.height * width / image.width)), Image.Resampling.LANCZOS)
            tiles.append(tile)
    starts = [0]
    for tile in tiles:
        starts.append(starts[-1] + tile.height)
    lane = Image.new("RGB", (width, starts[-1]), background)
    for top, tile in zip(starts, tiles):
        lane.paste(tile, (0, top))
    lanes.append(lane)
    stops.append(starts)

def render(offsets):
    frame = canvas.copy()
    for i, (lane, offset) in enumerate(zip(lanes, offsets)):
        y = round(offset) % lane.height
        crop = lane.crop((0, y, width, min(lane.height, y + height)))
        x = left + i * (width + gutter)
        frame.paste(crop, (x, 0))
        if crop.height < height:
            frame.paste(lane.crop((0, 0, width, height - crop.height)), (x, crop.height))
    return frame

first = render([0, 0])
# Pair the open calendar and confirmation dialog in the still alternative.
render([stops[0][3], stops[1][2]]).save(destination / "soft-surface.png", optimize=True)
# Sample every scene to preserve infrequent accent colors throughout playback.
atlas = Image.new("RGB", (width, sum(im.height for im in lanes) + height))
atlas.paste(first.resize((width, height)), (0, 0))
bottom = height
for lane in lanes:
    atlas.paste(lane, (0, bottom))
    bottom += lane.height
palette = atlas.quantize(colors=160)
frames, durations = [], []
def append(offsets, delay):
    frames.append(render(offsets).quantize(palette=palette, dither=Image.Dither.NONE))
    durations.append(delay)

offsets = [0, 0]
append(offsets, 1500)
for section in range(max(len(s) - 1 for s in stops)):
    for lane_index, positions in enumerate(stops):
        if section + 1 >= len(positions):
            continue
        start, end = positions[section:section + 2]
        steps = max(10, round((end - start) / 24))
        for step in range(1, steps + 1):
            progress = (1 - cos(pi * step / steps)) / 2
            offsets[lane_index] = start + (end - start) * progress
            append(offsets, 50 if step < steps else 1100)
assert first.tobytes() == render(offsets).tobytes()
frames[0].save(destination / "theme-preview.gif", save_all=True,
               append_images=frames[1:], duration=durations, loop=0, optimize=True)
