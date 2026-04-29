<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

  <xsl:output method="html" encoding="UTF-8"/>

  <xsl:template match="/">
    <html>
      <head><title>Biblioteca</title></head>
      <body>

        <!-- 1. Només llibres disponibles -->
        <ul>
          <xsl:for-each select="/biblioteca/llibre[@estat='disponible']">
            <li><xsl:value-of select="titol"/></li>
          </xsl:for-each>
        </ul>

        <!-- 2. Només llibres amb preu > 12 -->
        <ul>
          <xsl:for-each select="/biblioteca/llibre[preu > 12]">
            <li><xsl:value-of select="titol"/></li>
          </xsl:for-each>
        </ul>

        <!-- 3. Text "Llibre antic" quan any < 1980 -->
        <ul>
          <xsl:for-each select="/biblioteca/llibre">
            <li>
              <xsl:value-of select="titol"/>
              <xsl:if test="any &lt; 1980"> — Llibre antic</xsl:if>
            </li>
          </xsl:for-each>
        </ul>

        <!-- 4. "En préstec" o "Disponible" -->
        <ul>
          <xsl:for-each select="/biblioteca/llibre">
            <li>
              <xsl:value-of select="titol"/>
              <xsl:text> — </xsl:text>
              <xsl:choose>
                <xsl:when test="@estat='prestat'">En préstec</xsl:when>
                <xsl:otherwise>Disponible</xsl:otherwise>
              </xsl:choose>
            </li>
          </xsl:for-each>
        </ul>

        <!-- 5. Gènere fantasia o distopia -->
        <ul>
          <xsl:for-each select="/biblioteca/llibre[genere='fantasia' or genere='distopia']">
            <li><xsl:value-of select="titol"/></li>
          </xsl:for-each>
        </ul>

      </body>
    </html>
  </xsl:template>

</xsl:stylesheet>
