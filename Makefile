.PHONY: clean
c925-focus: c925-focus.m
	xcrun clang -fobjc-arc -Wall -Wextra -framework Foundation -framework AVFoundation "$<" -o "$@"

clean:
	rm -f c925-focus
