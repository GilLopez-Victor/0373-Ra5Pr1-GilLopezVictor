<?xml version="1.0" encoding="UTF-8"?>

<!-- Exercicis 3, 4 i 5 en aquest fitxer. -->

<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

  <xsl:output method="html" encoding="UTF-8"/>

  <xsl:template match="/">
    <html>
      <head>
        <title>Biblioteca</title>
        <style>
          .disponible { background-color: #d4edda; }
          .prestat    { background-color: #f8d7da; }
        </style>
      </head>
      <body>

        <!-- 3. Classe CSS diferent segons l'estat -->
        <table>
          <tr><th>Títol</th><th>Autor</th><th>Estat</th></tr>
          <xsl:for-each select="/biblioteca/llibre">
            <tr>
              <xsl:attribute name="class"><xsl:value-of select="@estat"/></xsl:attribute>
              <td><xsl:value-of select="titol"/></td>
              <td><xsl:value-of select="autor"/></td>
              <td><xsl:value-of select="@estat"/></td>
            </tr>
          </xsl:for-each>
        </table>

        <!-- 4. Nombre total de llibres -->
        <p>Total de llibres: <xsl:value-of select="count(/biblioteca/llibre)"/></p>

        <!-- 5. Preu mitjà -->
        <p>Preu mitjà: <xsl:value-of select="format-number(sum(/biblioteca/llibre/preu) div count(/biblioteca/llibre), '0.00')"/> €</p>

      </body>
    </html>
  </xsl:template>

</xsl:stylesheet>
