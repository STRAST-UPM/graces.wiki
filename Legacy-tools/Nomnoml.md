# DEV'S PERSPECTIVE

- Nomnold is a Open Source Project, so its code is uploaded in [Github](https://github.com/skanaar/nomnoml) and available for developers.

- It's coded with Javascript and implemented through Nodejs, so it's possible to introduce the app in a web page. Cloning the project and making an App.js with ExpressJs (adding the app directory with the statics method of Express) gets the work easily done. The cloned project has already the index.html file.
	- Note: If the work is done in local, the shareable link will have localhost as the domain, but the user can copy and paste the rest of the URL to share it.

```javascript

var express = require("express");
var app     = express();
var path    = require("path");

app.use(express.static('lib'))
app.use(express.static(__dirname))


app.get('/',function(req,res){
  res.sendFile(path.join(__dirname+'/Index.html'));
  //__dirname : It will resolve to your project folder.
});

app.listen(8000);

console.log("Running at Port 8000");

```

- It have dependencies: Lodash and Dagre.
	- Lodash is a general purpose library to make coding easier. As it says in its web page: >Lodash makes JavaScript easier by taking the hassle out of working with arrays, numbers, objects, strings, etc.
	- Dagre is a Javascript library to make graphs on client-side fast and with only basic information.

- It works on the client-side in real time, making the diagrams "on the fly" as the user writes.

---

# USER'S PERSPECTIVE

- This is a drawing tool more than a modeling tool, so, as the case of PlantUML, it isn't limited by programmatic rules.

- It allows to make class diagrams, activity diagrams, case diagrams, state diagrams, component diagrams, deployment diagrams, object diagrams and components diagrams. Sequence diagrams are not available.

- Its syntax is pretty similar to the graphical representation, without being an ASCII drawing. It's pretty simple as well, and intuitive, but heavily based on symbols, so the voice assisted users can have a hard time understanding the diagrams.

- The way to apply styles, colors and another visual options to the diagram is pretty similar to CSS style files. It's extra intuitive as well, as it have a language reference in the editor of the web page.

- All the elements of the diagram, absolutely all, are placed in the same way, being a classifier the only difference. This makes something simple like attaching notes to nodes easier than with PlantUML. The user can define new classifiers and apply them some new style options.

- The simplistic approach have some drawbacks. For example, the user cannot link an actor outside a frame with a User Case inside the frame.

- It's possible to either get a shareable link that includes all the information of the diagram (so it's a quite long URL) or to get a snapshot of the diagram in PNG format.

- It's possible to define the classes first, with all the attributes and methods, and then use them writing only the name of the class. This is useful to write a clean and organized code, altough it doesn't let the user to define alias for the classes.

- **This tool doesn't allow neither import nor export XMI files**.

---

# EXAMPLE

```
[Pirate|eyeCount: Int; prueba: String|raid();pillage()|
  [beard]--[parrot]
  [beard]-:>[foul mouth]
]

[<abstract>Marauder]<:--[Pirate]
[Pirate]0..5 - 0..7[mischief]
[<instance>jollyness]<-[Pirate]
[jollyness]->[rum]
[jollyness]->[singing]
[Pirate]+-> *[rum|tastiness: Int|swig()]
[Pirate]->[singing]
[singing]<->[rum]


[Car| valves: Valve\[\] ]
#font: Times
#title: prueba
#.blob: visual=ellipse
#.box: 
[<box> GreenBox]
[<blob> HideousBlob]


[<actor>Sailor] - [<usecase>shiver me;timbers]
[<actor>Sailor2] - [<usecase>shiver me;timbers]
[<frame> 
[<actor>Sailor2] - [<usecase>shiver me;timbers]
]
```

[Shareable link of example](http://www.nomnoml.com.s3-website-eu-west-1.amazonaws.com/#view/[Pirate|eyeCount%3A%20Int%3B%20prueba%3A%20String|raid()%3Bpillage()|%20%20[beard]--[parrot]%20%20[beard]-%3A>[foul%20mouth]][<abstract>Marauder]<%3A--[Pirate][Pirate]0..5%20-%200..7[mischief][<instance>jollyness]<-[Pirate][jollyness]->[rum][jollyness]->[singing][Pirate]%2B->%20*[rum|tastiness%3A%20Int|swig()][Pirate]->[singing][singing]<->[rum][Car|%20valves%3A%20Valve\[\]%20]%23font%3A%20Times%23title%3A%20prueba%23.blob%3A%20visual%3Dellipse%23.box%3A%20[<box>%20GreenBox][<blob>%20HideousBlob][<actor>Sailor]%20-%20[<usecase>shiver%20me%3Btimbers])
