# DEV'S PERSPECTIVE

- The tool is programmed in Java and is packaged in a .jar file.

---
# USER'S PERSPECTIVE

- In this moment this tools is not available. However, it's possible to use web.archive.org to search for past snapshots. 

- By that way, it's possible to reach the [CCmI repository](https://code.soundsoftware.ac.uk/projects/ccmieditor/files), so the program is still possible to try out.

- To make and edit the diagram, the user has to use a graphical interface with auditive guides. The scope of the tools isn't to make editing and visualicing easy to the blind user, but to use haptics devices to "sense" the diagram.

- To run the tool properly is needed the jdk version 8, not 9 (the currently version is 9). To install it use `sudo apt-get install openjdk-8-jdk`. If you have other versions of the jdk installed and don't want to modify enviroment variables, do a `sudo apt-get remove openjdk-* default-jdk --auto-remove` to uninstall the current installed versions (it may uninstall Eclipse too, for some reason, install it again afterwards).

- The auditive guides are based on tree levels of the elements of the diagram. The level of an item is the number of ancestor that the item has. At level 0 there's the diagram, at level 1 the type of nodes, at level 2 the nodes grouped by type, the level 3 and 4 are the properties of the node and the edge types...

- Through web.archive.org and making some google searchs, is possible to find some papers about [Collaborative Cross-Modal Interfaces](http://www.eecs.qmul.ac.uk/~nickbk/papers/DF10_Bryan-Kinns.pdf) and [Cross-Modal interactions between blind and sighted people](http://www.eecs.qmul.ac.uk/~nickbk/papers/ICAD2012paper.pdf).

- This tool, as the papers told it, is a "all in one" solution to let the sighted people to make a diagram with the tool and let the blind people understand and make their own diagrams with audio cues that guide them in a positional way through the diagram. 

- This tool is made to be used with an haptic device called PHANTOM omni haptic device that let the user "feel" pressure in a stylus or "magnetic" like forces. The use of the tool without it seems incomplete.

---