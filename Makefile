build:
	cc -o sar sar.c -Wall -Wextra

install:
	mv sar /usr/local/bin/
