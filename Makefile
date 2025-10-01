all: bsb-ascii.txt

bsb-ascii.txt:
	wget -c https://bereanbible.com/bsb.txt || \
	wget -c https://web.archive.org/web/20250613053736if_/https://bereanbible.com/bsb.txt
	sha256sum -c sha256-before	# check downloaded file
	tail -c +4 bsb.txt > bsb.tmp	# remove byte order mark
	sed -Ei 's/“|”/"/g' bsb.tmp	# curly quotes
	sed -Ei 's/‘|’/'\''/g' bsb.tmp	# more quotes and apostrophes
	sed -i 's/—/--/g' bsb.tmp	# em dash
	sed -i 's/…/.../g' bsb.tmp	# ellipses
	sha256sum -c sha256-after	# check resulting file
	mv bsb.tmp bsb-ascii.txt
