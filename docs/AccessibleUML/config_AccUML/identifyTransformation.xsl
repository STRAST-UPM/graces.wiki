<?xml version="1.0" encoding="UTF-8"?>
<!-- This transformation is intended to output the input XMI diagram in a formatted format that retains all the content but is prettily formatted with newlines and tabs. Unfortunately the tabs don't appear to work. -->
<xsl:stylesheet
      xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
      xmlns:UML="org.omg.xmi.namespace.UML"
      version="1.0">
	<xsl:output method="xml" omit-xml-declaration = "no" indent="yes" encoding="UTF-8"/>
	<xsl:template match="@*|node()">
  		<xsl:copy>
    		<xsl:apply-templates select="@*|node()"/>
  		</xsl:copy>
	</xsl:template>
</xsl:stylesheet>