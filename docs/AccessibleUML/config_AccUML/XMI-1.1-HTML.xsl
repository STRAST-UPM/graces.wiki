<?xml version="1.0"?>
<xsl:stylesheet
      xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
      version="1.0">
      <xsl:output method = "html"/>
   <xsl:template match="/">
   		<html>
   			<head><title>XMI as HTML</title></head>
   			<body>
   				<xsl:apply-templates/>
   			</body>
   		</html>
   	</xsl:template>
   	<xsl:template match="*"/>
   	<xsl:template match="XMI.content/UML:Diagram">
   		<h1>Diagram: <xsl:value-of select="@name"/></h1>
   	</xsl:template>
</xsl:stylesheet>