<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="2.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:tei="http://www.tei-c.org/ns/1.0"
    exclude-result-prefixes="tei">

    <xsl:output method="html" html-version="5.0" encoding="UTF-8" indent="yes"/>

    <xsl:template match="/">
        <html lang="fr">
            <head>
                <meta charset="UTF-8"/>
                <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
                <title>
                    <xsl:value-of select="//tei:titleStmt/tei:title"/>
                </title>
                <style>
                    :root {
                        --primary: #8b2635;
                        --secondary: #2a5d67;
                        --bg: #f8f7f4;
                        --card: #ffffff;
                        --text: #222222;
                        --muted: #555555;
                        --border: #dddddd;
                    }
                    * { box-sizing: border-box; }
                    html { scroll-behavior: smooth; }
                    body {
                        font-family: "Georgia", "Times New Roman", serif;
                        line-height: 1.65;
                        color: var(--text);
                        background-color: var(--bg);
                        margin: 0;
                        padding: 2rem;
                    }
                    header, footer, .index-section {
                        max-width: 1360px;
                        margin: 0 auto 1.5rem auto;
                    }
                    header {
                        border-bottom: 2px solid var(--primary);
                        padding-bottom: 1.2rem;
                    }
                    h1 {
                        font-size: 1.55rem;
                        color: var(--primary);
                        margin: 0 0 0.5rem 0;
                    }
                    .meta-source {
                        font-size: 0.95rem;
                        color: var(--text);
                        margin-bottom: 0.6rem;
                    }
                    .meta-projet {
                        background: #f0eee9;
                        border-left: 3px solid var(--secondary);
                        padding: 0.75rem 1rem;
                        font-size: 0.88rem;
                        color: #333;
                        margin-top: 0.8rem;
                    }
                    .toolbar {
                        max-width: 1360px;
                        margin: 0 auto 1.5rem auto;
                        background: var(--card);
                        padding: 0.8rem 1.2rem;
                        border: 1px solid var(--border);
                        display: flex;
                        flex-wrap: wrap;
                        gap: 1rem;
                        align-items: center;
                        justify-content: space-between;
                        font-family: system-ui, -apple-system, sans-serif;
                        font-size: 0.88rem;
                    }
                    .toolbar-group {
                        display: flex;
                        gap: 0.6rem;
                        align-items: center;
                        flex-wrap: wrap;
                    }
                    button, .nav-link {
                        background: #f0eee9;
                        border: 1px solid #ccc;
                        padding: 0.4rem 0.8rem;
                        border-radius: 4px;
                        cursor: pointer;
                        font-size: 0.85rem;
                        text-decoration: none;
                        color: var(--text);
                        transition: all 0.15s ease;
                    }
                    button:hover, .nav-link:hover { background: #e4e0d8; }
                    button.active {
                        background: var(--primary);
                        color: #fff;
                        border-color: var(--primary);
                    }
                    .legend {
                        display: flex;
                        gap: 1rem;
                        align-items: center;
                    }
                    .legend span { display: inline-flex; align-items: center; gap: 0.3rem; }
                    .dot-pers { width: 10px; height: 10px; background: #1a1a1a; border-radius: 50%; display: inline-block; }
                    .dot-place { width: 10px; height: 10px; background: var(--secondary); border-radius: 50%; display: inline-block; }
                    .dot-peste { width: 10px; height: 10px; background: var(--primary); border-radius: 50%; display: inline-block; }

                    .container {
                        display: grid;
                        grid-template-columns: 1fr 1fr;
                        gap: 2rem;
                        max-width: 1360px;
                        margin: 0 auto 2.5rem auto;
                    }
                    .container.single-diplo { grid-template-columns: 1fr; max-width: 850px; }
                    .container.single-diplo .modernisee { display: none; }
                    .container.single-mod { grid-template-columns: 1fr; max-width: 850px; }
                    .container.single-mod .diplomatique { display: none; }

                    .colonne {
                        background: var(--card);
                        padding: 2rem;
                        border: 1px solid var(--border);
                        box-shadow: 0 2px 8px rgba(0,0,0,0.04);
                    }
                    .colonne h2, .index-col h2 {
                        font-size: 1.15rem;
                        text-transform: uppercase;
                        letter-spacing: 0.05em;
                        border-bottom: 1px solid #ccc;
                        padding-bottom: 0.5rem;
                        margin-top: 0;
                        color: #333;
                    }
                    .folio-header {
                        display: flex;
                        justify-content: space-between;
                        align-items: center;
                        background: #f0eee9;
                        padding: 0.6rem 1rem;
                        margin-bottom: 1.5rem;
                        font-size: 0.85rem;
                        border-left: 3px solid var(--primary);
                    }
                    .acte {
                        margin-bottom: 1.4rem;
                        padding-bottom: 1.1rem;
                        border-bottom: 1px dashed #e0e0e0;
                        scroll-margin-top: 1.5rem;
                    }
                    .acte:target, .index-item:target {
                        background-color: #fff8e6;
                        padding: 0.6rem;
                        border-radius: 4px;
                    }
                    .acte.hidden { display: none !important; }

                    .diplomatique .acte {
                        display: grid;
                        grid-template-columns: 3fr 1.1fr;
                        gap: 1rem;
                    }
                    .marge {
                        font-size: 0.85rem;
                        color: var(--muted);
                        border-left: 2px solid #ccc;
                        padding-left: 0.75rem;
                    }
                    .abbr {
                        border-bottom: 1px dotted var(--primary);
                        cursor: help;
                        background-color: #fdf6f6;
                    }

                    .modernisee .acte-titre {
                        font-weight: bold;
                        font-size: 0.9rem;
                        color: var(--primary);
                        margin-bottom: 0.35rem;
                        font-family: system-ui, -apple-system, sans-serif;
                    }
                    .badge-peste {
                        display: inline-block;
                        background: var(--primary);
                        color: #fff;
                        font-size: 0.72rem;
                        padding: 0.12rem 0.45rem;
                        border-radius: 3px;
                        margin-left: 0.5rem;
                        vertical-align: middle;
                    }
                    .badge-lieu {
                        display: inline-block;
                        background: #eef4f5;
                        color: var(--secondary);
                        border: 1px solid #c5dce0;
                        font-size: 0.72rem;
                        padding: 0.1rem 0.4rem;
                        border-radius: 3px;
                        margin-left: 0.4rem;
                        vertical-align: middle;
                    }
                    a.persName { font-weight: 600; color: #111; text-decoration: none; border-bottom: 1px dotted #666; }
                    a.persName:hover { background: #f0eee9; }
                    a.placeName { font-style: italic; color: var(--secondary); text-decoration: none; border-bottom: 1px dotted var(--secondary); }
                    a.placeName:hover { background: #eef4f5; }
                    .signed { font-style: italic; }

                    /* Section des Index */
                    .index-section {
                        display: grid;
                        grid-template-columns: 1fr 1fr;
                        gap: 2rem;
                    }
                    .index-col {
                        background: var(--card);
                        padding: 2rem;
                        border: 1px solid var(--border);
                        box-shadow: 0 2px 8px rgba(0,0,0,0.04);
                    }
                    .index-list {
                        list-style: none;
                        padding: 0;
                        margin: 0;
                    }
                    .index-item {
                        padding: 0.7rem 0;
                        border-bottom: 1px dashed #e5e5e5;
                        scroll-margin-top: 1.5rem;
                    }
                    .index-head {
                        font-weight: bold;
                        color: #111;
                    }
                    .index-col.lieux .index-head {
                        color: var(--secondary);
                    }
                    .index-note {
                        font-size: 0.88rem;
                        color: var(--muted);
                        margin: 0.2rem 0 0.35rem 0;
                    }
                    .occ-links {
                        font-family: system-ui, -apple-system, sans-serif;
                        font-size: 0.8rem;
                    }
                    .occ-links a {
                        display: inline-block;
                        background: #f0eee9;
                        color: var(--primary);
                        padding: 0.1rem 0.45rem;
                        border-radius: 3px;
                        text-decoration: none;
                        margin-right: 0.3rem;
                        border: 1px solid #dcd8ce;
                    }
                    .occ-links a:hover {
                        background: var(--primary);
                        color: #fff;
                    }

                    footer {
                        margin-top: 2rem;
                        padding-top: 1rem;
                        border-top: 1px solid #ccc;
                        font-size: 0.85rem;
                        color: var(--muted);
                    }
                    @media (max-width: 960px) {
                        .container, .index-section { grid-template-columns: 1fr; }
                    }
                </style>
            </head>
            <body>
                <header>
                    <h1><xsl:value-of select="//tei:titleStmt/tei:title"/></h1>
                    <div class="meta-source">
                        <strong>Source archivistique :</strong>
                        <xsl:value-of select="//tei:msIdentifier/tei:repository"/> —
                        <xsl:value-of select="//tei:msIdentifier/tei:collection"/>,
                        cote <strong><xsl:value-of select="//tei:msIdentifier/tei:idno"/></strong>
                        (<xsl:value-of select="//tei:extent/tei:measure"/> ;
                        <strong>Folio <xsl:value-of select="//tei:pb/@n"/></strong>).
                    </div>
                    <div class="meta-projet">
                        <strong>Contexte scientifique :</strong>
                        <xsl:value-of select="normalize-space(//tei:projectDesc/tei:p)"/>
                    </div>
                </header>

                <div class="toolbar">
                    <div class="toolbar-group">
                        <strong>Affichage :</strong>
                        <button id="btn-both" class="active" onclick="setView('both')">Vue parallèle (2 états)</button>
                        <button id="btn-diplo" onclick="setView('single-diplo')">Semi-diplomatique seule</button>
                        <button id="btn-mod" onclick="setView('single-mod')">Critique modernisée seule</button>
                    </div>
                    <div class="toolbar-group">
                        <strong>Filtre (<code>@ana</code>) :</strong>
                        <button id="btn-all" class="active" onclick="filterActes('all')">
                            Tous (<xsl:value-of select="count(//tei:div[@type='acte'])"/>)
                        </button>
                        <button id="btn-peste" onclick="filterActes('peste')">
                            Peste (<xsl:value-of select="count(//tei:div[@type='acte'][contains(@ana, '#deces_peste')])"/>)
                        </button>
                        <a href="#index-personnes" class="nav-link">↓ Index Personnes (<xsl:value-of select="count(//tei:standOff/tei:listPerson/tei:person)"/>)</a>
                        <a href="#index-lieux" class="nav-link">↓ Index Lieux (<xsl:value-of select="count(//tei:standOff/tei:listPlace/tei:place)"/>)</a>
                    </div>
                </div>

                <main id="main-grid" class="container">
                    <!-- COLONNE 1 : ÉDITION SEMI-DIPLOMATIQUE -->
                    <section class="colonne diplomatique">
                        <h2>1. Édition semi-diplomatique (fol. <xsl:value-of select="//tei:pb/@n"/>)</h2>
                        <div class="folio-header">
                            <span><xsl:apply-templates select="//tei:fw[@place='top-left']" mode="diplomatique"/></span>
                            <span><strong>[<xsl:value-of select="//tei:stamp/text()[1]"/>]</strong></span>
                            <span><xsl:apply-templates select="//tei:fw[@place='top-right']" mode="diplomatique"/></span>
                        </div>
                        <xsl:apply-templates select="//tei:div[@type='acte']" mode="diplomatique"/>
                    </section>

                    <!-- COLONNE 2 : ÉDITION CRITIQUE MODERNISÉE -->
                    <section class="colonne modernisee">
                        <h2>2. Édition critique modernisée (fol. <xsl:value-of select="//tei:pb/@n"/>)</h2>
                        <div class="folio-header">
                            <span>En-tête : <em>Tempus pestilentie</em> (« Temps de peste »)</span>
                            <span>Papier timbré : Généralité d'Aix</span>
                        </div>
                        <xsl:apply-templates select="//tei:div[@type='acte']" mode="modernisee"/>
                    </section>
                </main>

                <!-- SECTION DES INDEX PROSOPOGRAPHIQUE ET TOPONYMIQUE -->
                <section class="index-section">
                    <!-- Index des personnes -->
                    <div id="index-personnes" class="index-col personnes">
                        <h2>Index des personnes (<code>&lt;listPerson&gt;</code>)</h2>
                        <ul class="index-list">
                            <xsl:for-each select="//tei:standOff/tei:listPerson/tei:person">
                                <xsl:variable name="pid" select="concat('#', @xml:id)"/>
                                <li id="{@xml:id}" class="index-item">
                                    <div class="index-head">
                                        <xsl:value-of select="tei:persName"/>
                                    </div>
                                    <div class="index-note">
                                        <xsl:value-of select="tei:death | tei:note"/>
                                    </div>
                                    <div class="occ-links">
                                        <strong>Occurrences : </strong>
                                        <xsl:for-each select="//tei:div[@type='acte'][.//tei:persName[@ref=$pid]]">
                                            <a href="#mod_{@xml:id}">
                                                Acte <xsl:number count="tei:div[@type='acte']" format="1"/>
                                            </a>
                                        </xsl:for-each>
                                    </div>
                                </li>
                            </xsl:for-each>
                        </ul>
                    </div>

                    <!-- Index des lieux -->
                    <div id="index-lieux" class="index-col lieux">
                        <h2>Index des lieux (<code>&lt;listPlace&gt;</code>)</h2>
                        <ul class="index-list">
                            <xsl:for-each select="//tei:standOff/tei:listPlace/tei:place">
                                <xsl:variable name="lid" select="concat('#', @xml:id)"/>
                                <li id="{@xml:id}" class="index-item">
                                    <div class="index-head">
                                        <xsl:value-of select="tei:placeName"/>
                                    </div>
                                    <div class="index-note">
                                        <xsl:value-of select="tei:desc"/>
                                    </div>
                                    <div class="occ-links">
                                        <strong>Occurrences : </strong>
                                        <xsl:for-each select="//tei:div[@type='acte'][.//tei:placeName[@ref=$lid]]">
                                            <a href="#mod_{@xml:id}">
                                                Acte <xsl:number count="tei:div[@type='acte']" format="1"/>
                                            </a>
                                        </xsl:for-each>
                                    </div>
                                </li>
                            </xsl:for-each>
                        </ul>
                    </div>
                </section>

                <footer>
                    <p>
                        <strong>Responsabilité éditoriale :</strong>
                        <xsl:for-each select="//tei:titleStmt/tei:respStmt">
                            <xsl:value-of select="tei:resp"/> : <em><xsl:value-of select="tei:name | tei:persName"/></em>.
                            <xsl:text> </xsl:text>
                        </xsl:for-each>
                    </p>
                    <p>
                        <strong>Droits et reproduction :</strong>
                        <xsl:value-of select="normalize-space(//tei:publicationStmt/tei:availability/tei:p)"/>
                    </p>
                </footer>

                <script>
                    function setView(mode) {
                        const grid = document.getElementById('main-grid');
                        grid.className = 'container';
                        if (mode !== 'both') grid.classList.add(mode);
                        document.getElementById('btn-both').classList.toggle('active', mode === 'both');
                        document.getElementById('btn-diplo').classList.toggle('active', mode === 'single-diplo');
                        document.getElementById('btn-mod').classList.toggle('active', mode === 'single-mod');
                    }
                    function filterActes(filter) {
                        const actes = document.querySelectorAll('.acte');
                        actes.forEach(acte => {
                            if (filter === 'all') {
                                acte.classList.remove('hidden');
                            } else {
                                acte.classList.toggle('hidden', acte.dataset.ana !== filter);
                            }
                        });
                        document.getElementById('btn-all').classList.toggle('active', filter === 'all');
                        document.getElementById('btn-peste').classList.toggle('active', filter === 'peste');
                    }
                </script>
            </body>
        </html>
    </xsl:template>

    <!-- MODE 1 : ÉDITION SEMI-DIPLOMATIQUE -->
    <xsl:template match="tei:div[@type='acte']" mode="diplomatique">
        <article class="acte">
            <xsl:attribute name="data-ana">
                <xsl:choose>
                    <xsl:when test="contains(@ana, '#deces_peste')">peste</xsl:when>
                    <xsl:otherwise>ordinaire</xsl:otherwise>
                </xsl:choose>
            </xsl:attribute>
            <div class="corps">
                <xsl:apply-templates select="tei:p" mode="diplomatique"/>
            </div>
            <aside class="marge">
                <xsl:apply-templates select="tei:note[@type='marginal']" mode="diplomatique"/>
            </aside>
        </article>
    </xsl:template>

    <xsl:template match="tei:lb" mode="diplomatique">
        <xsl:if test="position() &gt; 1">
            <xsl:text> /</xsl:text><br/>
        </xsl:if>
    </xsl:template>

    <xsl:template match="tei:choice" mode="diplomatique">
        <xsl:apply-templates select="tei:orig | tei:abbr" mode="diplomatique"/>
    </xsl:template>

    <xsl:template match="tei:abbr" mode="diplomatique">
        <span class="abbr" title="Développement : {../tei:expan}">
            <xsl:apply-templates mode="diplomatique"/>
        </span>
    </xsl:template>

    <xsl:template match="tei:signed" mode="diplomatique">
        <span class="signed"><xsl:apply-templates mode="diplomatique"/></span>
    </xsl:template>

    <!-- MODE 2 : ÉDITION CRITIQUE MODERNISÉE -->
    <xsl:template match="tei:div[@type='acte']" mode="modernisee">
        <article id="mod_{@xml:id}" class="acte">
            <xsl:attribute name="data-ana">
                <xsl:choose>
                    <xsl:when test="contains(@ana, '#deces_peste')">peste</xsl:when>
                    <xsl:otherwise>ordinaire</xsl:otherwise>
                </xsl:choose>
            </xsl:attribute>
            <div class="acte-titre">
                Acte n° <xsl:number count="tei:div[@type='acte']" format="1"/> —
                <xsl:value-of select="tei:p/tei:date/@when"/>
                <xsl:if test="contains(@ana, '#deces_peste')">
                    <span class="badge-peste">Mal contagieux (Peste)</span>
                </xsl:if>
                <xsl:choose>
                    <xsl:when test="contains(@ana, '#inhumation_cimetiere')">
                        <span class="badge-lieu">Cimetière paroissial</span>
                    </xsl:when>
                    <xsl:when test="contains(@ana, '#inhumation_urgence')">
                        <span class="badge-lieu">Inhumation rurale</span>
                    </xsl:when>
                </xsl:choose>
            </div>
            <div class="corps">
                <xsl:apply-templates select="tei:p" mode="modernisee"/>
            </div>
        </article>
    </xsl:template>

    <xsl:template match="tei:lb" mode="modernisee">
        <xsl:choose>
            <xsl:when test="@break='no'"/>
            <xsl:otherwise><xsl:text> </xsl:text></xsl:otherwise>
        </xsl:choose>
    </xsl:template>

    <xsl:template match="tei:choice" mode="modernisee">
        <xsl:apply-templates select="tei:reg | tei:expan" mode="modernisee"/>
    </xsl:template>

    <xsl:template match="tei:persName" mode="modernisee">
        <a href="{@ref}" class="persName" title="Voir la fiche dans l'index des personnes">
            <xsl:apply-templates mode="modernisee"/>
        </a>
    </xsl:template>

    <xsl:template match="tei:placeName" mode="modernisee">
        <a href="{@ref}" class="placeName" title="Voir la fiche dans l'index des lieux">
            <xsl:apply-templates mode="modernisee"/>
        </a>
    </xsl:template>

    <xsl:template match="tei:signed" mode="modernisee">
        <span class="signed"><xsl:apply-templates mode="modernisee"/></span>
    </xsl:template>

</xsl:stylesheet>