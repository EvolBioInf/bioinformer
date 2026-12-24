all: dist/bioinformer.zip

dist/bioinformer.zip: lib/gnujaxp.jar lib/jcommon-1.0.0-rc1.jar lib/jfreechart-1.0.0-rc1.jar lib/junit.jar lib/licence-LGPL.txt lib/maths.jar lib/sequencetools.jar lib/servlet.jar src/haubold/*/*.java src/haubold/*/*/*.java src/haubold/*/*/*/*.java res
	ant
	mkdir -p bioinformer
	mv dist/bioinformer.jar bioinformer
	cp -r lib bioinformer
	zip -r bioinformer.zip bioinformer
	mv bioinformer.zip dist
lib/gnujaxp.jar:
	wget evolbio.files.academiccloud.de/s/wEpbNPd3m75DjkD/download -O lib/gnujaxp.jar
lib/jcommon-1.0.0-rc1.jar:
	wget evolbio.files.academiccloud.de/s/nfC3WGtSpbJwTLk/download -O lib/jcommon-1.0.0-rc1.jar
lib/jfreechart-1.0.0-rc1.jar:
	wget evolbio.files.academiccloud.de/s/sZPiSJoKDiMjLgy/download -O lib/jfreechart-1.0.0-rc1.jar
lib/junit.jar:
	wget evolbio.files.academiccloud.de/s/bKNXL4q5oLgLHXM/download -O lib/junit.jar
lib/maths.jar:
	wget evolbio.files.academiccloud.de/s/ixB7nWNYBrgokZG/download -O lib/maths.jar
lib/sequencetools.jar:
	wget evolbio.files.academiccloud.de/s/Ax82z9gkgQYboro/download -O lib/sequencetools.jar
lib/servlet.jar:
	wget evolbio.files.academiccloud.de/s/CMd9sGHaowp9AoC/download -O lib/servlet.jar
publish: dist/bioinformer.zip
	if [ -d ~/WinHome/Nextcloud/ ]; then \
                cp dist/bioinformer.zip ~/WinHome/Nextcloud/jars/bioinformer/; \
	fi
clean:
	rm -f lib/*.jar dist/bioinformer.zip bioinformer
	ant clean
