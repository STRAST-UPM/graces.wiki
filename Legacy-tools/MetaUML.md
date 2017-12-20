# DEV'S PERSPECTIVE

- It's a Open Source project, and his code can be found [here](https://github.com/ogheorghies/MetaUML)

- It's a library of *MetaPost*, and thus is written in TeX language.
	- Metapost implements a draw-picture language for creating vector graphic files. These pictures can be saved standalone or be included in TeX documents.

- It can be installed through MikTex Package Manager, although in their [wiki page](https://github.com/ogheorghies/MetaUML/wiki/FAQ) in github the developers state this:

> MetaUML is bundled with TeX distributions such as TeX Live, so no additional setup steps are usually required.

- There's a [online live version](https://metauml.denksoft.com/javascripts/app.js) of this tool to try it. 
	- Uses Javascript to send the code information to a server, where the code it's interpretated. Then, the image is returned and incrusted in the html.

- This tool hasn't been updated for 2 years, so it's probably abandoned.
---

# USER'S PERSPECTIVE

- This tool can be used to create Component diagrams, package diagrams, use case diagrams, activity diagrams and state diagrams.

- This tool is based on LaTeX, and it need the MikTex Package Manager to be installed. 

- For convenience, it's better to set the environment variable "PATH" to the path of the different executables to work with LaTeX files. These executables are in the miktex directory. In my case, the path is "C:\Program Files\MiKTeX 2.9\miktex\bin\x64".

- The syntax is like traditional programming language. The user select the figure that he wants to draw, like a class, and put the alias after a period. Then, he can define the public name of the class, attributes and methods between parentheses. For example:

```tex
input metauml;
beginfig(1);
Class.A("A")()();
Class.B("B")()();
B.e = A.w + (-20, 0);
drawObjects(A, B);
link(inheritance)(B.e -- A.w);
endfig;
end
```

- To generate the pdf with the diagram, the user have to call the command "mptopdf" from the cmd, so, as stated before, it's convenient to add the path to mptopdf.exe in the environment variables.

- A big drawback in this tool is that the user has to define the position of the elements, either in absolute way or relative way respect to other elements. If he don't do it, the elements will be one at the top of the other.

- When defining links the user have to define the borders of the classes where the arrow starts and ends.

- The necessity to define so many positional characteristics of the elements make this tools not very accessible. A blind person would have to write where will put the elements and the arrows, when it's not important for the diagram itself (if it had an automatic positioning).

- The user can import or make the diagrams directly on a LaTeX file.


