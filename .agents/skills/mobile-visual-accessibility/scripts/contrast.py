"""Report WCAG contrast for two opaque six-digit sRGB colors."""
import argparse
import re


def luminance(value):
    if not re.fullmatch(r"#?[\da-fA-F]{6}", value, flags=re.ASCII):
        raise argparse.ArgumentTypeError("expected six hex digits, optionally prefixed by #")
    rgb = bytes.fromhex(value.lstrip("#"))
    channels = []
    for byte in rgb:
        channel = byte / 255
        linear = channel / 12.92 if channel <= 0.04045 else ((channel + 0.055) / 1.055) ** 2.4
        channels.append(linear)
    return sum(weight * channel for weight, channel in zip((0.2126, 0.7152, 0.0722), channels))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("foreground", type=luminance)
    parser.add_argument("background", type=luminance)
    args = parser.parse_args()
    dark, light = sorted((args.foreground, args.background))
    ratio = (light + 0.05) / (dark + 0.05)
    print(f"Contrast {ratio:.4f}:1")
    for threshold in (4.5, 3.0):
        print(f"{threshold:g}:1 threshold {'met' if ratio >= threshold else 'missed'}")
