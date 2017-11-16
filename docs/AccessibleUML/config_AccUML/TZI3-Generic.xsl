<?xml version="1.0" encoding="UTF-8"?>
<!-- This stylesheet converts TeDUB application XML files without nodes into forms with the diagram represented -->
<!-- Jan 2004 -->
<xsl:stylesheet
      xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
      
      version="1.0">
	<xsl:output method="xml" omit-xml-declaration = "no"/>
	
	<xsl:template match="diagram">
		<diagram>
			<xsl:attribute name="type"><xsl:value-of select="@type"/></xsl:attribute>
			<xsl:attribute name="languageVersion"><xsl:value-of select="@languageVersion"/></xsl:attribute>
			<node>
				<xsl:attribute name="type"><xsl:value-of select="@type"/></xsl:attribute>
   				<xsl:attribute name="name">Diagram</xsl:attribute>
   				<xsl:attribute name="id">salkfjjdhfgjdsfgkldjfhvkjdfhd</xsl:attribute>
   				<xsl:attribute name="number">0</xsl:attribute>
   				<note/>
   				<xsl:apply-templates/>
			</node>
		</diagram>
	</xsl:template>
	<!-- Identity match for anything not yet found -->	
	<xsl:template match="@*|node()">
  		<xsl:copy>
	    	<xsl:apply-templates select="@*|node()"/>
  		</xsl:copy>
	</xsl:template>
   	
</xsl:stylesheet>