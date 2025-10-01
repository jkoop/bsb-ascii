(see `Makefile` for the list of transformations)

## Usage

1. Add to your project as a git sub-module or something
1. Run `make` to fetch and re-encode the Bible

The resulting file is `bsb-ascii.txt`. Everything in the file is normal [7-bit ASCII][ascii]. Only LF is used for line separators. There is one trailing new line.

[ascii]: https://datatracker.ietf.org/doc/html/rfc20
