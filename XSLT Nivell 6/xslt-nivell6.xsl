<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

  <xsl:output method="html" encoding="UTF-8"/>

  <!-- Plantilla principal -->
  <xsl:template match="/">
    <html>
      <head><title>Biblioteca</title></head>
      <body>
        <h1>Biblioteca</h1>

        <!-- Secció llibres -->
        <h2>Llibres</h2>
        <ul>
          <xsl:apply-templates select="/biblioteca/llibre"/>
        </ul>

        <!-- Secció revistes -->
        <h2>Revistes</h2>
        <ul>
          <xsl:apply-templates select="/biblioteca/revista"/>
        </ul>
      </body>
    </html>
  </xsl:template>

  <!-- Plantilla per a llibre -->
  <xsl:template match="llibre">
    <li><xsl:value-of select="titol"/></li>
  </xsl:template>

  <!-- Plantilla per a revista -->
  <xsl:template match="revista">
    <li><xsl:value-of select="titol"/></li>
  </xsl:template>

</xsl:stylesheet>
