<?xml version="1.0" encoding="UTF-8"?>
<!--
    Transformación XSLT para generar la página de Limpieza y hogar.
    Toma los productos del fichero XML cuya categoría es "limpieza".
-->
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <xsl:template match="/">
        <html lang="es">
            <head>
                <meta charset="UTF-8"/>
                <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
                <meta name="author" content="Seyedvahid Alhoseinifakhraei"/>
                <meta name="description" content="TRABAJO FINAL."/>
                <title>Limpieza y hogar - Verde que te quiero verde</title>
                <link rel="stylesheet" href="css/estilos.css"/>
            </head>

            <body>
                <header>
                    <img src="img/Logo.png" alt="Logotipo Verde que te quiero verde" class="logo"/>
                    <h1>Página web de la tienda de productos ecológicos</h1>
                    <h2>Productos &gt; Limpieza y hogar</h2>
                </header>

                <nav>
                    <ul>
                        <li><a href="index.html">Home</a></li>
                        <li>
                            <a href="#">Productos</a>
                            <ul class="submenu">
                                <li><a href="alimentacion.html">Alimentación</a></li>
                                <li><a href="cosmetica.html">Cosmética</a></li>
                                <li><a href="herbolario.html">Herbolario</a></li>
                                <li><a href="limpieza.html">Limpieza y hogar</a></li>
                            </ul>
                        </li>
                        <li><a href="promociones.html">Promociones</a></li>
                        <li><a href="contactanos.html">Contáctanos</a></li>
                        <li><a href="quienes-somos.html">Quiénes somos</a></li>
                        <li><a href="horario.html">Horario</a></li>
                    </ul>
                </nav>

                <main>
                    <section>
                        <h2>Productos de Limpieza y hogar</h2>
                        <div class="productos">
                            <xsl:for-each select="tienda/productos/producto[@categoria='limpieza']">
                                <article class="producto">
                                    <img>
                                        <xsl:attribute name="src"><xsl:value-of select="imagen"/></xsl:attribute>
                                        <xsl:attribute name="alt"><xsl:value-of select="alt"/></xsl:attribute>
                                    </img>
                                    <h3><xsl:value-of select="nombre"/></h3>
                                    <p><xsl:value-of select="descripcion"/></p>
                                    <p>
                                        <span class="etiqueta">Referencia: <xsl:value-of select="@referencia"/></span>
                                    </p>
                                    <p class="precio"><xsl:value-of select="format-number(precio, '0.00')"/> €</p>
                                </article>
                            </xsl:for-each>
                        </div>
                    </section>
                </main>

                <footer>
                    <p>&#169; 2026 Verde que te quiero verde. Todos los derechos reservados.</p>
                    <p>Diseño y desarrollo web realizado por la empresa WEBGOLD.</p>
                </footer>
            </body>
        </html>
    </xsl:template>
</xsl:stylesheet>
