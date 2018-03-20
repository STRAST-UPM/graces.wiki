# Acceleo

Acceleo is a implementation of the MOF Model to Text transformation standard. It is, basically, an Eclipse's plugin that work with its own language based on templates with Acceleo code inserted. To insert the logical code it uses tag similar to XML.

Here's some example code to see the general structure along with some Acceleo expression:

```Acceleo

[template public main(aModel : Model)]

[comment @main /]
[file (aModel.name.concat('.html'), false, 'UTF-8')]
<html>
<head>
<title class="model" id="[aModel.name/]">[loc('modelHeader', Sequence{aModel.name})/]</title>
</head>
<body>

<h1 class="model" id="[aModel.name/]">[loc('modelHeader', Sequence{aModel.name})/]</h1>

[...]
<ul>
[for (aClass: Class | aModel.ownedMember -> filter(uml::Class) -> asOrderedSet() -> sortedBy(name))]
<li><a href="#[aClass.namespace.name/].[aClass.name/]">[aClass.name/]</a></li>
[/for]
</ul>

[...]

[for (aClass: Class | aModel.ownedMember -> filter(uml::Class) -> asOrderedSet() -> sortedBy(name)) separator('\n')]
[generateClass(aClass)/]
[/for]

[...]]

</html>
</body>
[/file]
[/template]

```

This template transform the model to a HTML representation, as it suggested by the HTML tags in the template. We can see the definition of a main template that make calls to another ones, so a modularity based project can be made. In the main model it is not needed to select the type of element (in this case, Model), as it select all the elements of the specified type in the file and apply the code to them.

## Installing

For Acceleo to work, is necessary to do some steps before trying to run the generator:

- In the Manifest file (in META-INF), check in the runtime tab:
-- In Exported packages the main package where is the generator is added.
-- In the classpath the bin folder has to be added, because is where the .class file is generated.
-- In the dependencies tab, is necessary to add the uml2 package (org.eclipse.uml2.uml).

- In the generate file, a @main annotation has to be added in the next way:

```Acceleo
...
[template public generate(aClass : Class)]
 [comment @main /]
 [file (aClass.name.concat('.java'), false)]
...
```
