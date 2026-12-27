# [`bioinformer`](https://evolbio.files.academiccloud.de/s/XZKkwyRoXyFQm3g): Software for Teaching Bioinformatics
## Author: [Bernhard Haubold](https://www.evolbio.mpg.de/mitarbeiter/12020)
## Get Program
The file
[`bioinformer.zip`](https://evolbio.files.academiccloud.de/s/XFdNPDmizNBGdZT)
unzips into the directory `bioformer`, which contains the program
`bioinformer.jar`. Start it by double-clicking. Alternatively, go to the
Unix command line of your system, change into the newly created directory
`bioinformer`, and start `bioinformer`. 
```
java -jar bioinformer.jar &
```
## Build from Source
Execute
```
make
```
to build `dist/bioinformer.zip`. Change into the directory `dist` and unzip `bioinformer.zip`.
```
cd dist
unzip bioinformer.zip
```
Again, change into the newly created directory `bioinformer` and start
the program.
```
cd bioinformer
java -jar bioinformer.jar &
```
