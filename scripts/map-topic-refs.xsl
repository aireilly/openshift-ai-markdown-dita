<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="xml" encoding="UTF-8"
              doctype-public="-//OASIS//DTD DITA Map//EN" doctype-system="map.dtd"/>

  <xsl:template match="@*|node()">
    <xsl:copy>
      <xsl:apply-templates select="@*|node()"/>
    </xsl:copy>
  </xsl:template>

  <xsl:template match="*[@href][@format='md' or @format='markdown'][not(@scope='external' or @scope='peer')]">
    <xsl:variable name="path" select="substring-before(concat(@href, '#'), '#')"/>
    <xsl:choose>
      <xsl:when test="substring($path, string-length($path) - 2) = '.md'">
        <xsl:copy>
          <xsl:attribute name="href">
            <xsl:value-of select="concat(substring($path, 1, string-length($path) - 3), '.dita', substring(@href, string-length($path) + 1))"/>
          </xsl:attribute>
          <xsl:apply-templates select="@*[name() != 'href' and name() != 'format']|node()"/>
        </xsl:copy>
      </xsl:when>
      <xsl:otherwise>
        <xsl:copy>
          <xsl:apply-templates select="@*|node()"/>
        </xsl:copy>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>
</xsl:stylesheet>
