Archimate is an enterprise architecture modeling language that support the description, analysis and visualization of architecture on bussiness domains. Its main difference with UML is his scope: While UML's scope is on systems (hardware or software) modelling, Archimate's scope is on enterprises modelling. The latter includes IT systems.

The objective of this language is to define relationships between elements of different domains.

It's defined in multiple layers, and has a service-oriented look on architectural models. The different layers are:

- Business layer: This layer offer products and servicees to external customers, which are realized by business processes performed by business actors"

- Application layer: This layer is about software applications that provide services to the components of the business layer.

- Technology layer: This layer represent hardware and communications infrastructure. Provice infrastructural services to run applications from the application layer.

The file format to exchange model is based on and XML/XSD file. Its structure is similar to the one observed in the program Archi: The different elements are organized in a tree hierarchy (like folder and archives) and are defined in a similar way in the XML file. As an example:

```XML
<?xml version="1.0" encoding="UTF-8"?>
<archimate:model xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:archimate="http://www.archimatetool.com/archimate" name="(new model)" id="349eb92c-c834-4097-ad22-8c6aaa8edc49" version="4.0.0">
  <folder name="Strategy" id="6339e0a0-aa32-4532-9595-3db795eba660" type="strategy"/>
  <folder name="Business" id="53945bee-68ae-4558-934c-6b6cf94d9fef" type="business"/>
  <folder name="Application" id="e5237b66-f8ef-43f1-a107-c27f342ab1e9" type="application">
    <element xsi:type="archimate:DataObject" name="Data Object" id="1f9a5223-006e-4dd5-a7d7-56cebd2aba9d"/>
    <element xsi:type="archimate:ApplicationComponent" name="Application Component" id="dab0782b-7aa7-4684-97cf-d4a2b0434e4c"/>
    <element xsi:type="archimate:DataObject" name="Data Object" id="b073d97c-8d52-4d17-96f2-9373a3f71ed2"/>
  </folder>
  <folder name="Technology &amp; Physical" id="c29be636-31db-494e-bb6a-81ec2df5bb91" type="technology">
    <element xsi:type="archimate:Node" name="Node" id="33b1ffb3-b972-45a8-b047-a5ef10cd64b7"/>
    <element xsi:type="archimate:Device" name="Device" id="8fa20259-d286-4e16-8ab1-a89e165df52f"/>
  </folder>
  <folder name="Motivation" id="30a97f2b-3e29-4195-84ef-daf7d7d9fc5f" type="motivation"/>
  <folder name="Implementation &amp; Migration" id="205800af-f0c3-43c5-a28e-d0b8f19e97b0" type="implementation_migration"/>
  <folder name="Other" id="12c8435e-2d96-4409-a1b5-cd2dfd2bf991" type="other"/>
  <folder name="Relations" id="8fc8785f-6e1d-4f4a-b3d6-4058a4e85670" type="relations">
    <element xsi:type="archimate:RealizationRelationship" id="840e4783-f2af-4107-adcd-9c4bb529268d" source="33b1ffb3-b972-45a8-b047-a5ef10cd64b7" target="dab0782b-7aa7-4684-97cf-d4a2b0434e4c"/>
    <element xsi:type="archimate:TriggeringRelationship" id="00c57fd6-5b9c-4b23-87d3-becaa9c2d208" source="33b1ffb3-b972-45a8-b047-a5ef10cd64b7" target="8fa20259-d286-4e16-8ab1-a89e165df52f"/>
    <element xsi:type="archimate:TriggeringRelationship" id="3839b2cd-7459-4731-97fd-e50852ef6480" source="dab0782b-7aa7-4684-97cf-d4a2b0434e4c" target="8fa20259-d286-4e16-8ab1-a89e165df52f"/>
  </folder>
  <folder name="Views" id="10df8b9e-ff55-489b-aeff-3bbed1548537" type="diagrams">
    <element xsi:type="archimate:ArchimateDiagramModel" name="Default View" id="be56dc5a-aed7-4950-bf41-6cf4b659d90c">
      <child xsi:type="archimate:DiagramObject" id="05ea236a-dde8-4aaf-9292-bb8078a6e46f" archimateElement="33b1ffb3-b972-45a8-b047-a5ef10cd64b7">
        <bounds x="312" y="240" width="140" height="55"/>
        <sourceConnection xsi:type="archimate:Connection" id="aa6f97a4-7cd2-4b15-ba17-bc633f72d3af" source="05ea236a-dde8-4aaf-9292-bb8078a6e46f" target="3406d35e-2627-420a-854d-902094f48f35" archimateRelationship="840e4783-f2af-4107-adcd-9c4bb529268d"/>
        <sourceConnection xsi:type="archimate:Connection" id="0f89198e-2805-40a8-aff3-e035224df445" source="05ea236a-dde8-4aaf-9292-bb8078a6e46f" target="e47fdc7f-ecfa-404a-9904-4252fd084d91" archimateRelationship="00c57fd6-5b9c-4b23-87d3-becaa9c2d208"/>
      </child>
      <child xsi:type="archimate:DiagramObject" id="3406d35e-2627-420a-854d-902094f48f35" targetConnections="aa6f97a4-7cd2-4b15-ba17-bc633f72d3af" archimateElement="dab0782b-7aa7-4684-97cf-d4a2b0434e4c">
        <bounds x="680" y="341" width="120" height="55"/>
        <sourceConnection xsi:type="archimate:Connection" id="e04d26b8-1026-4f96-a43b-c3f511b03a25" source="3406d35e-2627-420a-854d-902094f48f35" target="e47fdc7f-ecfa-404a-9904-4252fd084d91" archimateRelationship="3839b2cd-7459-4731-97fd-e50852ef6480"/>
      </child>
      <child xsi:type="archimate:DiagramObject" id="e47fdc7f-ecfa-404a-9904-4252fd084d91" targetConnections="0f89198e-2805-40a8-aff3-e035224df445 e04d26b8-1026-4f96-a43b-c3f511b03a25" archimateElement="8fa20259-d286-4e16-8ab1-a89e165df52f">
        <bounds x="627" y="170" width="120" height="55"/>
      </child>
    </element>
  </folder>
</archimate:model>
```