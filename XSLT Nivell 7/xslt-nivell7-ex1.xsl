<?xml version="1.0" encoding="UTF-8"?>

<!-- Exercici 1: llibre→obra, titol→nom, autor→escriptor -->

<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

  <xsl:output method="xml" encoding="UTF-8" indent="yes"/>

  <xsl:template match="/biblioteca">
    <biblioteca>
      <xsl:apply-templates/>
    </biblioteca>
  </xsl:template>

  <xsl:template match="llibre">
    <obra>
      <xsl:copy-of select="@*"/>
      <xsl:apply-templates/>
    </obra>
  </xsl:template>

  <xsl:template match="titol">
    <nom><xsl:value-of select="."/></nom>
  </xsl:template>

  <xsl:template match="autor">
    <escriptor><xsl:value-of select="."/></escriptor>
  </xsl:template>

  <xsl:template match="*">
    <xsl:copy>
      <xsl:copy-of select="@*"/>
      <xsl:apply-templates/>
    </xsl:copy>
  </xsl:template>

</xsl:stylesheet>
