# DEV'S PERSPECTIVE

- PlantUML is basically a java program (Open Source) that functions as a interpreter of an ad hoc lenguage and translate it to graphical representations with java functions. 

- It's possible to use it directly in a web page with some HTML sentences, thanks to it [being integrated with JQuery](http://plantuml.com/jquery). This integration consist just in a generation of a URL to plantuml.com site with the description of the topology in a web query.

- It's possible to integrate this tool in a web page made with JavaEE, as the war file is available in the [main page](http://plantuml.com/download).

- The source code of the project is [available in the main page](http://plantuml.com/download), too, as it's a Open Source project.

- [PlantUML can be integrated with Eclipse](http://plantuml.com/eclipse), so the classes and its method could be exported to a diagram that represents what is coded.

- The interpretation of the self-made lenguage to java and graphical diagram is "on the fly", if the program is open and the directory of the files are selected. The diagrams are generated in png format, and if there's errors, it will generate a png file with text giving information about it.
---

# USER'S PERSPECTIVE

- The description of the tool in its web page help us to understand its scope. As it says:

> Be carefull, because it does not prevent you from drawing inconsistent diagram (like having two classes inheriting from each other, for example). So **it's more a drawing tool than a modeling tool**."

This means that **it isn't restricted by programmatic rules** that don't allow to do incongruent actions.

- To use this tools the user needs to write .txt files with the description of the graphical topology. This implies that the user have to use text editors. The user needs to learn a new lenguage, but this is a requisite that we expect other tools will have it too.

- Also, it is needed to install additional software (Graphviz) to represent something more than sequential diagrams.

- The tools don't locate automatically the elements of the diagram. The relative position to other elements have to be specified. If the user doesn't code that, the program will usually generate a diagram that is either too wide or too large.

- PlantUML has support (actually it's in alpha version) to export to XMI. However, it only allows to export to a basic XMI without relationship, or to more complex ones that work with StarUML and ArgoUML and have relationships, but it isn't sure that this files work with other programs. This feature is only available for Class Diagrams.

- This tools allow the user to make Sequence diagrams, Use case diagrams, Activity diagrams, Class diagrams, Deployment diagrams, Component diagrams, States diagrams and Object diagrams.

- It's possible to define all the models (components, classes...) first, assign an alias to every one of them, and then define their relationships, so the code can be pretty clean and organized.

- The syntax of the .txt is heavily based on symbols as ASCII like arrows, colon or brackets. This makes the syntaxis pretty difficult to understand with a voice assistant if the user is blind. It is heavily based on alias as well, but this thing can be a adventage if the user is used to searching words, so he can jump between the declaration of the components and their relationship with other components.
