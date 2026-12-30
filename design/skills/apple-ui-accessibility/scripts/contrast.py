"""Compare two opaque sRGB hex colors. Python 3.8+."""
import argparse
import re


def luminance(color):
    if not re.fullmatch(r"#?[0-9a-fA-F]{6}", color):
        raise argparse.ArgumentTypeError("Expected six hex digits with optional #")
    rgb = bytes.fromhex(color.lstrip("#"))
    total = 0
    for channel, weight in zip(rgb, (0.2126, 0.7152, 0.0722)):
        c = channel / 255
        linear = c / 12.92 if c <= 0.04045 else ((c + 0.055) / 1.055) ** 2.4
        total += linear * weight
    return total


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("foreground", type=luminance)
    parser.add_argument("background", type=luminance)
    parser.add_argument("--minimum", type=float, default=4.5)
    args = parser.parse_args()
    if not 1 <= args.minimum <= 21:
        parser.error("minimum must be between 1 and 21")
    dark, light = sorted((args.foreground, args.background))
    ratio = (light + 0.05) / (dark + 0.05)
    passed = ratio >= args.minimum
    print(f"{ratio:.6f}:1  required {args.minimum:g}:1  {'PASS' if passed else 'FAIL'}")
    return 0 if passed else 1


if __name__ == "__main__":
    raise SystemExit(main())
