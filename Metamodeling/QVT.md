**QVT (Query/View/Transformation)** is a set of languages that describe transformation between two models. Such transformations may consist in e.g. converting between models defined according to different metamodels (e.g. from an object-oriented model to a data-base model), simplifying a model to remove unnecessary information for some aim, decorating a model with ancillary information (e.g. localized descriptions, etc.) A QVT transformation is defined following a three-part structure: 1) a Query that can be applied to the source model, 2) a View that describes how the target model should look like, and 3) the Transformation where the results of the queries are projected on the view of the target model.

QVT consists indeed of three different domain-specific languages: a declarative Relations Language that allows defining bidirectional transforms and consistency checks, an imperative **Operational Mappings language (QVTo) **whose implementations allows executing transformation instructions, and a declarative Relations language that lies under the other two, plus a Black-Box hooking mechanisms to plug non-QVT, external transformations defined in other programming languages to implement complex transformation algorithms. Within QVT, constraints are defined using OCL. Among these, the Operational Mappings (QVTo) represent the most abstract layer: QVT transformations can be programmed in QVTo, which are then transformed to the Relations language and then to the Core language, or directly to the Core language. Two of the implementations of QVTo are Eclipse M2M and SmartQVT. The Eclipse QVTo implementation can be installed as a plugin, and it includes useful examples within. 

Also, It is possible to code complex algorithms in any supported programming language thanks to Blackbox implementation.

There are two implementations of QVTo (Operational Mappings for QVT): Eclipse M2M and SmartQVT.

There are [papers with information about the language and complete description](http://redpanda.nl/BEP_P.J.Barendrecht.pdf) of how to code with it, and some other [documents about QVTo](https://help.eclipse.org/neon/topic/org.eclipse.m2m.qvt.oml.doc/references/M2M-QVTO.pdf) and [transformation of a model to a simpler one](http://software.imdea.org/OCL2014/papers/ocl2014_Kraas).

Other alternatives exist to define and apply model transformations, e.g. jQVT or ATL

#QVTo

QVTo is an implementation of the QVT language in eclipse. It can be installed as a plugin, including useful examples with it. 

The flow of programming with QVTO In Eclipse usually starts with a modeltype definition. This defines what meta-models are going to be used. These meta-models can be located locally, and thus the definition will be like this:

```QVTo
modeltype MM1 uses "platform:/resource/MM1ToMM2/transforms/MM1.ecore"

```

Or can it can be also registered in Eclipse, in which case it will need to be defined with a URI, like this:

```QVTo
modeltype UML uses 'http://www.eclipse.org/uml2/5.0.0/UML';

```

In these cases, either MM1 or UML are alias to reference the metamodel. These alias are usually used in all the program.

After the modeltype definition, it is necessary to define the transformation, with the following syntax:

```QVTo
transformation UML1toUML2(in uml1: UML1, out UML2);

```

The alias uml1 it's not stricly necessary, but can be pretty helpful to use it on the main function, which is the function that really does the transformation and it's defined like this:

```QVTo
main() {
	uml1.rootObjects()[UML1::Model]->map model2Model();
	//uml1.rootObjects()[UML1::Class]->map class2class();
	uml1.objectsOfType(UML1::Class) -> map class2class();
}

```

The function `rootObjects()` returns a set of the root objects. This is usually only the model, the first element in the hierarchy. It's a good way to start if the developer is planning to transform a known model with a lot of nested elements, because you can map the elements that depends of other elements, like in the example of the QVTo plugin, SimpleUMLtoRDB. In our case, we need to transform all the elements of a kind, so the function `objectsOfType(T:Type)` is better to us.

## Mapping functions

The elements are mapped into mapping functions that associate the source model elements with the target model elements. These functions are defined like this:

```QVTo
mapping UML1::Class::class2class(): UML2::Class {
	name := self.name;
	
	var relationships3 := self.getRelationships();
	relationships3 -> forEach(r3){
		//log(r3.toString());
	};
}
```

UML1::Class is the type of element (Class of the metamodel UML1) of the input and UML2::Class represents the output of the function. 

The code inside the function applies to every element of the source model and the related element of the target model, being the `self` the reference to the source object and being the reference to the target object implicit. 

The mapping function can be applied with pre-conditions, where the mapping will only occur if the condition is conformed. Is defined like this:

```QVTo
mapping UML1::Class::class2class(): UML2::Class 

when{self.name.startsWith("C")} 
{
	name := self.name;
	
	var relationships3 := self.getRelationships();
	relationships3 -> forEach(r3){
		//log(r3.toString());
	};
}
```

## Query functions

Query functions can be used as classic functions: It's called with an input and it returns an output, not doing any mapping, but doing an operation with the input. This is an example:

```QVTo
query UML1::Element::countRelationships() : Integer {
		var i : Integer := 0;
		self.getRelationships() -> forEach(relationship){
			i := i+1;
		};
		return i;
	}
```

This query function return the number of relationships that an element has.

# See also
http://redpanda.nl/BEP_P.J.Barendrecht.pdf
https://help.eclipse.org/neon/topic/org.eclipse.m2m.qvt.oml.doc/references/M2M-QVTO.pdf http://software.imdea.org/OCL2014/papers/ocl2014_Kraas