
TODO: http://redpanda.nl/BEP_P.J.Barendrecht.pdf https://help.eclipse.org/neon/topic/org.eclipse.m2m.qvt.oml.doc/references/M2M-QVTO.pdf http://software.imdea.org/OCL2014/papers/ocl2014_Kraas

QVT stands for "Query, View, Transformation", and a it's a set of languages made to describe transformation from one model to another. Is defined as a three-part structure: The first is named Query, because they can be applied to source model. The second is View, and it's a description of how the target model should look like. The third is transformation, and it's where the results of the queries are projected on the view of the target model.

QVT consists of three diferentes domain-specific languages. Two of them are declarative (Relations and Core), with a description of what to investigate and the implementation being left to and interpreter, and the other one is imperative (Operational Mappings), which is a implementation of transformation instructions.

In this set of languages, the Operational Mappings represent the most abstract layer. It can be programmed and then it will be transformed to Relations language and then to the Core language, or directly to the Core language. Also, It is possible to code complex algorithms in any supported programming language thanks to Blackbox implementation.

There are two implementations of QVTo (Operational Mappings for QVT): Eclipse M2M and SmartQVT.

There are [papers with information about the language and complete description](http://redpanda.nl/BEP_P.J.Barendrecht.pdf) of how to code with it, and some other [documents about QVTo](https://help.eclipse.org/neon/topic/org.eclipse.m2m.qvt.oml.doc/references/M2M-QVTO.pdf) and [transformation of a model to a simpler one](http://software.imdea.org/OCL2014/papers/ocl2014_Kraas).

