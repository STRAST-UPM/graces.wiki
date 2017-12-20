# DEV'S PERSPECTIVE

- TextUML is an Open-Source IDE that let the user create diagrams with textual notation. The code is available in [Github](https://github.com/abstratt/textuml)

- Has been necessary to add the Path to dot.exe of the Graphivz plugin to the environment PATH variable.
	- Additionally, to see the diagrams it's necessary to add the image viewer to the window view.

- This tool is written in Java.
---

# USER'S PERSPECTIVE

- To install it the user can use the package manager of Eclipse

- It's syntax is pretty similar to strong typed language. You have to define variables in a type-name way. For example:

```java
package shopping_cart; 

import mdd_types;
import inventory;

abstract class Cart
  operation createItem(product : Product, quantity : Integer) : CartItem;
  operation removeItem(item : CartItem);
  operation checkout();
end; 

class CartItem
end;

association CartItemProduct
  role item : CartItem[*];
  navigable role product : Product[1]; 
end;

aggregation CartHasItems
  navigable role item : CartItem[*];
  navigable role cart : Cart[1];      
end;

end.
```

- There's two ways for using this tools: 
	- Using Cloudfier. Cloudfier is a web application for development and deployment of business apps. Unfortunely, I couldn't get the UML diagram.
	- Using Eclipse. TextUML can be installed in Eclipse as a plugin. The user define then .tuml files and the image is loaded in the ImageViewer, a window view of Eclipse.

- TextUML allow the user to define behaviour in a action language for UML. This let the user to generate program code through UML coding, if the behaviour is defined correctly.

- It doesn't have compatibility with XMI files. TextUML uses tuml files to define the models and relationships, and works directly with them to generate the graphical representation.

- As is stated in the [web page](http://abstratt.github.io/textuml/docs/faq.html), it allows to make class diagrams and activity diagrams.

---
