# -*- coding: utf-8 -*-
"""Ricostruisce la mappa del lotto (utente, 2026-12-27). Si lancia sempre da APRI_LTT_HTML.bat, anche dal gestore.
Legge gli oggetti di tutti i .mdb (LEGGI_OGGETTI.ps1) e scrive:
  HTML\\MAPPA_OGGETTI.md   mappa completa, una griglia per proprietario
  README_LTT.MD            la griglia riassuntiva, solo fra i segni MAPPA_OGGETTI INIZIO e FINE
  HTML\\LTT.html           la pagina: istruzioni (dai testi dell'help del gestore) e mappa, dai .md, con il modello delle mappe di RUST_PROJECT (regole 2.8 e 3.8 del master)
Uscita 0 = OK, 2 = errore (la pagina di prima resta)."""
import ast, collections, datetime, html, json, os, re, subprocess, sys, tempfile, unicodedata
from pathlib import Path

QUI = Path(__file__).resolve().parent
RADICE = QUI.parent
MASTER = Path(r'C:\CASA\RUST_PROJECT\01_MAPPE')
MD_MAPPA, PAGINA, README = QUI / 'MAPPA_OGGETTI.md', QUI / 'LTT.html', RADICE / 'README_LTT.MD'
INIZIO, FINE = '<!-- MAPPA_OGGETTI INIZIO: generata, non modificare a mano -->', '<!-- MAPPA_OGGETTI FINE -->'
COLORI = {'AMB': '#2F80ED', 'TERN': '#27AE60', 'QUAT': '#F2994A', 'CINQ': '#9B51E0', 'DATI': '#8D6E63', 'SCHED': '#EB5757', 'GESTIONI': '#CE422B', 'UTILTT': '#37474f', 'TMP': '#828282', 'UFF': '#0b7285'}
COLORE_ISTR = {'in-generale': '#37474f', 'archivi-lotto': '#2F80ED', 'controllo-ufficiale': '#27AE60', 'altre-voci': '#828282'}
SCOPO = {
    'GESTIONI_SORG_(IN_MIGLIORAMENTO)_LEGGERA': 'gestore principale: maschere, menu, controlli', 'AMB_ARCHIVI': 'ambi: archivio',
    'AMB_ARCHIVI_NON_ESTRATTI': 'ambi: non estratti', 'AMB_CODICI': 'ambi: codici per estrazione e ruota (ID_AMB)', 'AMB_FLAG': 'ambi: scelte e giocate',
    'TERN_ARCHIVI': 'terni: archivio', 'TERN_ARCHIVIO_NON_ESTRATTI': 'terni: non estratti', 'TERN_CODICI': 'terni: codici (ID_TERN)', 'TERN_LE_BASI': 'terni: basi',
    'TERN_BASI_ESTRATTE': 'terni: basi estratte (di appoggio)', 'TERN_SCHEDINE_INTEGRALI': 'terni: schedine integrali (di appoggio)', 'QUAT_ARCHIVI': 'quaterne: archivio',
    'QUAT_ARCHIVI_NON_ESTRATTI': 'quaterne: non estratte', 'QUAT_CODICI': 'quaterne: codici (ID_QUAT)', 'QUAT_LE_BASI': 'quaterne: basi', 'QUAT_Basi_1e2e3': 'quaterne: basi 1, 2 e 3 (di appoggio)',
    'CINQ': 'cinquine: archivio', 'CINQ_LE_BASI': 'cinquine: basi', 'DATI': 'estrazioni dal 1939 e definizioni', 'SCHED': 'schedine giocate',
    'SCHED_CARICA_DATI': 'maschere per caricare le schedine', 'TMP': 'tabelle temporanee', 'UTILTT': 'menu, parametri e oggetti di servizio',
    '08_UFF_DATI': 'archivio ufficiale (in costruzione)', '08_UFF_GE_NUOVO': 'gestore dell\'archivio ufficiale (in costruzione)'}
GRUPPI = [('TABELLA', 'TABELLE'), ('COLLEGATA', 'LINK'), ('ROTTA', 'LINK ROTTI'), ('QUERY', 'QUERY'), ('MASCHERA', 'FORM'), ('REPORT', 'REPORT'), ('MODULO', 'MODULI'), ('MACRO', 'MACRO')]


def ruolo(nome):
    """Che cosa è l'oggetto, dal suo nome: serve a riconoscere gli oggetti di servizio."""
    n = nome.upper()
    if re.search(r'_{6,}|-{8,}|={8,}', n): return 'separatore'
    if 'TMP' in n: return 'temporaneo'
    if n.startswith('DF_') or 'DF_' in n[:8]: return 'definizione'
    if re.match(r'(UTIL|GEST_|GESTTB|HELP|AAA_HELP|MSSYS|MODELLO|MOD0|MD_|MODULO|MACRO|CLASSE|CERCA_|GLOBAL|SEZ|AAGEST|A0|OGGETTI|PARAM|MENU|LTT_TB01_WEB)', n): return 'servizio'
    return 'lotto'


def leggi(p):
    b = Path(p).read_bytes()
    for enc in ('utf-8-sig', 'cp1252'):
        try: return b.decode(enc).replace('\r\n', '\n')
        except UnicodeDecodeError: pass
    return b.decode('utf-8', 'replace').replace('\r\n', '\n')


def scrivi_testo(p, t):
    """Scrive senza cambiare BOM e fine riga del file; se non cambia niente non lo tocca."""
    p = Path(p); vecchio = p.read_bytes() if p.exists() else b''
    if b'\r\n' in vecchio: t = t.replace('\n', '\r\n')
    b = (b'\xef\xbb\xbf' if vecchio.startswith(b'\xef\xbb\xbf') else b'') + t.encode('utf-8')
    if b != vecchio: p.write_bytes(b)


def cella(s): return str(s).replace('|', '/').replace('`', "'")


def oggetti():
    fd, tmp = tempfile.mkstemp(suffix='.txt'); os.close(fd)
    try:
        subprocess.run(['powershell', '-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', str(QUI / 'LEGGI_OGGETTI.ps1'), '-Uscita', tmp], check=True, timeout=300)
        righe = [(r.split('\t') + [''] * 6)[:6] for r in leggi(tmp).split('\n') if r.strip()]
    finally:
        os.remove(tmp)
    db = collections.OrderedDict()
    for f, tipo, nome, det, orig, mb in righe:
        x = db.setdefault(f, {'data': '', 'mb': 0, 'og': collections.defaultdict(list), 'err': ''})
        if tipo == 'DB': x['data'], x['mb'] = det, float(mb.replace(',', '.'))
        elif tipo == 'ERRORE': x['err'] = nome
        else: x['og'][tipo].append((nome, det, orig))
    if not db: raise SystemExit('nessun database letto')
    return db


def corto(p):
    r = str(RADICE) + '\\'
    return p[len(r):] if p.lower().startswith(r.lower()) else p


def codice(f): return Path(f.replace('\\', '/')).stem


def costruisci_md(db):
    """La mappa completa in .md: riassunto, link fra i database, una sezione ## per proprietario con le sue griglie ###."""
    verso = {f: collections.Counter(corto(o) for _n, _d, o in x['og']['COLLEGATA'] + x['og']['ROTTA']) for f, x in db.items()}
    per_nome = {f.lower(): f for f in db}; usato = collections.defaultdict(set)
    for f, c in verso.items():
        for o in c:
            if o.lower() in per_nome: usato[per_nome[o.lower()]].add(f)
    tab = ['| N. | Proprietario | A che cosa serve | MB | Tabelle | Link | Rotti | Query | Form | Report | Moduli | Macro |', '|' + '---|' * 12]
    for i, (f, x) in enumerate(db.items(), 1):
        n = [len(x['og'][k]) for k, _ in GRUPPI]
        tab.append('| %d | `%s` | %s | %s | %s |' % (i, f, SCOPO.get(codice(f), ''), str(x['mb']).replace('.', ','), ' | '.join(map(str, n))))
    link = ['| Proprietario | Prende le tabelle da | Lo usano |', '|---|---|---|']
    for f in db:
        link.append('| `%s` | %s | %s |' % (f, ', '.join('`%s` (%d)' % (cella(o), k) for o, k in sorted(verso[f].items())) or '-', ', '.join('`%s`' % u for u in sorted(usato[f])) or '-'))
    serv = ['| Proprietario | Tipo | Oggetti di servizio |', '|---|---|---|']
    for f, x in db.items():
        for k, nome in GRUPPI:
            if k in ('COLLEGATA', 'ROTTA', 'QUERY'): continue
            s = [o[0] for o in x['og'][k] if ruolo(o[0]) in ('servizio', 'definizione')]
            if s: serv.append('| `%s` | %s | %s |' % (f, nome, ', '.join('`%s`' % cella(z) for z in s)))
    intro = '\n'.join(tab)
    m = ['# MAPPA DEGLI OGGETTI DEL LOTTO', '', 'Generata il %s da `HTML\\GENERA_LTT_HTML.py`: non si modifica a mano. Un proprietario = un `.mdb`.' % datetime.datetime.now().strftime('%d/%m/%Y %H:%M'), '',
         '## RIEPILOGO', intro, '', '## LINK FRA I DATABASE', 'Fra parentesi il numero di tabelle collegate.', '', '\n'.join(link), '', '## OGGETTI DI SERVIZIO', 'Menu, parametri, definizioni, moduli e maschere comuni.', '', '\n'.join(serv), '']
    for f, x in db.items():
        m += ['## ' + f, '%s. %s MB, modificato il %s.%s' % (SCOPO.get(codice(f), 'database').capitalize(), str(x['mb']).replace('.', ','), x['data'], ' **Non letto tutto:** ' + x['err'] if x['err'] else ''), '']
        for k, nome in GRUPPI:
            v = x['og'][k]
            if not v: continue
            m += ['### %s (%d)' % (nome, len(v))]
            if k in ('COLLEGATA', 'ROTTA'):
                m += ['| N. | Tabella | Database di origine | Tabella di origine | Tipo |', '|---|---|---|---|---|'] + ['| %d | `%s` | `%s` | `%s` | %s |' % (i, cella(a), cella(corto(o)), cella(d), ruolo(a)) for i, (a, d, o) in enumerate(sorted(v, key=lambda z: (z[2].lower(), z[0].lower())), 1)]
            else:
                m += ['| N. | Nome | %s | Tipo |' % ('Righe' if k == 'TABELLA' else 'Note'), '|---|---|---|---|'] + ['| %d | `%s` | %s | %s |' % (i, cella(a), '{:,}'.format(int(d)).replace(',', '.') if k == 'TABELLA' and d.lstrip('-').isdigit() else '', ruolo(a)) for i, (a, d, _o) in enumerate(sorted(v, key=lambda z: z[0].lower()), 1)]
            m += ['']
    return '\n'.join(m), intro + '\n\n**Link fra i database**\n\n' + '\n'.join(link)


def strumenti():
    """Prende dal generatore del master solo le funzioni che trasformano il .md in HTML, e il modello della pagina."""
    f = MASTER / 'genera_mappe.py'; albero = ast.parse(f.read_text(encoding='utf-8'))
    ns = {'re': re, 'html': html, 'unicodedata': unicodedata}
    albero.body = [n for n in albero.body if isinstance(n, ast.FunctionDef) and n.name in ('slug', 'inline', 'md')]
    exec(compile(albero, str(f), 'exec'), ns)
    modello = (MASTER / 'modello_mappa.html').read_text(encoding='utf-8')
    if '__DATI__' not in modello or 'md' not in ns: raise SystemExit('modello o funzioni del master non trovati')
    return ns['md'], modello


def slug(x):
    x = unicodedata.normalize('NFKD', x).encode('ascii', 'ignore').decode().lower()
    return re.sub(r'[^a-z0-9]+', '-', x).strip('-') or 'aiuto'


def istruzioni():
    """Le istruzioni, dagli stessi testi dell'help del gestore (ACCESS_SRC: help_generale.json e aiuto.json), che restano l'unica fonte.
    Restituisce i nodi (id, titolo, descrizione, html, figli): ISTRUZIONI > servizio > gruppo (pagine, caselle, pulsanti) > voce."""
    voci = json.loads(leggi(RADICE / 'ACCESS_SRC' / 'help_generale.json'))
    guida = json.loads(leggi(RADICE / 'ACCESS_SRC' / 'aiuto.json'))
    k = max(i for i, v in enumerate(voci) if v[0] == 'CONTROLLO UFFICIALE') + 1
    voci[k:k] = [['CONTROLLO UFFICIALE', '6 Guida passo passo', a, 'NO', b, 4, -1, '', ''] for a, b in guida]
    albero = collections.OrderedDict()
    for v in voci: albero.setdefault(v[0], collections.OrderedDict()).setdefault(v[1], []).append(v)
    usati, dove, fila = set(), {}, []
    for v in voci:
        base = i = 'ISTR/%s/%s/%s' % (slug(v[0]), slug(v[1]), slug(v[2])); n = 2
        while i in usati: i = '%s-%d' % (base, n); n += 1
        usati.add(i); dove[id(v)] = i; fila.append(v)
    ids = lambda *x: 'ISTR' + ''.join('/' + slug(y) for y in x)
    bottone = lambda i, testo: '<a class="btn" style="display:inline-block;margin:3px;text-decoration:none;color:inherit" href="#%s">%s</a>' % (i, html.escape(testo))
    senza = lambda g: re.sub(r'^\d+ ', '', g)

    def testo(v):
        """Il testo della voce; i nomi di altre voci dello stesso servizio (e i servizi) diventano collegamenti."""
        x = html.escape(v[4], quote=False); nomi = {}
        for w in voci:
            if w is not v and w[0] == v[0] and len(w[2]) > 5 and w[2] != v[2]: nomi.setdefault(html.escape(w[2], quote=False), dove[id(w)])
        for a in albero:
            if a != v[0]: nomi[a] = ids(a)
        if nomi: x = re.sub('|'.join(r'(?<![\w])%s(?![\w])' % re.escape(n) for n in sorted(nomi, key=len, reverse=True)), lambda m: '<a href="#%s">%s</a>' % (nomi[m.group(0)], m.group(0)), x)
        return ''.join('<p>%s</p>' % q.replace('\n', '<br>') for q in x.split('\n\n'))

    cambia = lambda v: '<b style="color:#CE422B">%s</b>' % html.escape(v[3]) if v[3].upper().startswith('S') else html.escape(v[3])
    out, servizi = [], []
    for a, gruppi in albero.items():
        gid = []
        for g, vv in gruppi.items():
            figli = []
            for v in vv:
                i = dove[id(v)]; figli.append(i); q = next(z for z, w in enumerate(fila) if w is v)
                pagina = next((w for w in voci if w[0] == a and w[1].endswith('Pagine') and w[5] == v[5] and v[5] >= 0), None)
                h = '<table><tbody><tr><th>Servizio</th><td><a href="#%s">%s</a></td></tr><tr><th>Tipo</th><td><a href="#%s">%s</a></td></tr>' % (ids(a), html.escape(a), ids(a, g), html.escape(senza(g)))
                if pagina is not None and pagina is not v: h += '<tr><th>Pagina del gestore</th><td><a href="#%s">%s</a></td></tr>' % (dove[id(pagina)], html.escape(pagina[2]))
                h += '<tr><th>Cambia i dati?</th><td>%s</td></tr></tbody></table>%s<hr><p>' % (cambia(v), testo(v))
                if q: h += bottone(dove[id(fila[q - 1])], '\u25c0 ' + fila[q - 1][2])
                h += bottone(ids(a, g), '\u25b2 ' + senza(g))
                if q + 1 < len(fila): h += bottone(dove[id(fila[q + 1])], fila[q + 1][2] + ' \u25b6')
                out.append((i, v[2], 'cambia i dati' if v[3].upper().startswith('S') else '', h + '</p>', [], v[4]))
            righe = ''.join('<tr><td>%s</td><td>%s</td><td>%s</td></tr>' % (bottone(dove[id(v)], v[2]), cambia(v), html.escape(v[4].split('\n')[0])) for v in vv)
            out.append((ids(a, g), senza(g), '%d voci' % len(vv), '<table><thead><tr><th>Voce</th><th>Cambia i dati?</th><th>In breve</th></tr></thead><tbody>%s</tbody></table>' % righe, figli, ''))
            gid.append(ids(a, g))
        h = ''.join('<h2>%s</h2><p>%s</p>' % ('<a href="#%s">%s</a>' % (ids(a, g), html.escape(senza(g))), ''.join(bottone(dove[id(v)], v[2]) for v in vv)) for g, vv in gruppi.items())
        out.append((ids(a), a, '%d istruzioni' % sum(map(len, gruppi.values())), '<p>Come nel gestore: premi una pagina, una casella o un pulsante per leggere che cosa fa.</p>' + h, gid, ''))
        servizi.append(ids(a))
    righe = ''.join('<tr><td>%s</td><td>%s</td></tr>' % (bottone(ids(a), a), ' &middot; '.join('<a href="#%s">%s</a>' % (ids(a, g), html.escape(senza(g))) for g in gr)) for a, gr in albero.items())
    out.append(('ISTR', 'ISTRUZIONI', 'servizi, pagine e pulsanti del gestore', '<p>Le istruzioni del gestore, divise per servizio (casella ATTIVITA), pagina e pulsante. Sono gli stessi testi del pulsante <b>?</b> del gestore.</p><table><thead><tr><th>Servizio</th><th>Che cosa contiene</th></tr></thead><tbody>%s</tbody></table>' % righe, servizi, ''))
    return out


def costruisci_html(testo_md):
    md, modello = strumenti()
    nodi, indice = [], []

    def nodo(i, t, d, c, s, docs=(), figli=()):
        nodi.append({'id': i, 't': t, 'd': d, 'c': c, 'tipo': 'livello', 'f': list(figli), 'docs': [[a, md(b)] for a, b in docs], 'stato': '', 'crate': '', 'p': str(RADICE), 's': md(s)})
        voce(i, '', t, d, 60, s if len(s) < 4000 else '')
        for a, b in docs: voce(i, a, t + ' > ' + a, d, 20, b)

    def voce(i, tab, l, n, w, altro=''):
        parole = re.findall(r'[a-z0-9àèéìòù]+', (l + ' ' + n + ' ' + altro).lower())
        indice.append({'id': i, 'tab': tab, 'l': l, 'n': n, 'p': ' '.join(dict.fromkeys(parole)), 'w': w})

    def sezioni(t, segno):
        p = re.split(r'(?m)^%s ' % segno, t); return p[0], [(x.split('\n', 1) + [''])[:2] for x in p[1:]]

    _, sez = sezioni(testo_md, '##'); fissi = dict((a, b) for a, b in sez[:3]); rami = collections.OrderedDict()
    for tit, corpo in sez[3:]: rami.setdefault(tit.split('\\')[0], []).append((tit, corpo))
    nodo('MAPPA', 'MAPPA OGGETTI', 'riepilogo, link fra i database, oggetti di servizio', '#CE422B', fissi['RIEPILOGO'], [('LINK', fissi['LINK FRA I DATABASE']), ('SERVIZIO', fissi['OGGETTI DI SERVIZIO'])])
    for i, t, d, h, figli, altro in istruzioni():
        c = COLORE_ISTR.get(i.split('/')[1] if '/' in i else '', '#CE422B')
        nodi.append({'id': i, 't': t, 'd': d, 'c': c, 'tipo': 'livello', 'f': figli, 'docs': [], 'stato': '', 'crate': '', 'p': str(RADICE), 's': h})
        voce(i, '', 'ISTRUZIONI > ' + t, d, 70, altro)
    menu = ['ISTR', 'MAPPA']
    for ramo, dbs in rami.items():
        figli = []
        for tit, corpo in dbs:
            testa, parti = sezioni(corpo, '###'); i = re.sub(r'[()]', '', tit.replace('\\', '/')); figli.append(i)
            nodo(i, tit.split('\\')[-1], SCOPO.get(codice(tit), ''), COLORI.get(ramo, '#828282'), testa + '\n' + '\n'.join('- ' + a for a, _ in parti), [(a.split(' (')[0], b) for a, b in parti])
        nodo(ramo, ramo, '%d database' % len(dbs), COLORI.get(ramo, '#828282'), '| Database | A che cosa serve |\n|---|---|\n' + '\n'.join('| [%s](#%s) | %s |' % (t.split('\\')[-1], f, SCOPO.get(codice(t), '')) for (t, _), f in zip(dbs, figli)), (), figli)
        menu.append(ramo)
    servizi = []
    for i, t, d, f in (('_s_readme', 'README', 'come funziona il lotto, menu e GitHub', README), ('_s_todo', 'TODO', 'che cosa resta da fare', RADICE / 'TODO_LTT.md'), ('_s_done', 'DONE', 'che cosa è fatto', RADICE / 'DONE_LTT.md'), ('_s_uff', 'ARCHIVIO UFFICIALE', 'da dove vengono le estrazioni', RADICE / 'UFF' / 'README_UFF.MD')):
        if f.exists(): x = re.sub(r'<!--.*?-->', '', leggi(f)); servizi.append({'id': i, 't': t, 'd': d, 'pagina': md(x)}); voce(i, '', 'SERVIZI > ' + t, d, 40, ' '.join(re.findall(r'(?m)^#+ .*$', x)))
    home = '<p><a class="btn" style="text-decoration:none" href="#ISTR">ISTRUZIONI: servizi, pagine e pulsanti</a> <a class="btn" style="text-decoration:none" href="#MAPPA">MAPPA DEGLI OGGETTI</a></p><p>Mappa del <b>vecchio lotto</b> (<code>%s</code>). A sinistra i proprietari, divisi per cartella; in fondo i <b>SERVIZI</b>. In alto a sinistra si cerca anche per nome di tabella o di maschera.</p>' % html.escape(str(RADICE)) + md(fissi['RIEPILOGO'])
    dati = {'titolo': 'LTT - VECCHIO LOTTO', 'generato': datetime.datetime.now().strftime('%Y-%m-%d %H:%M'), 'nodi': nodi, 'menu': menu + ['_servizi'], 'servizi': servizi, 'home': home, 'indice': indice, 'regole': {}}
    js = json.dumps(dati, ensure_ascii=False).replace('</', '<\\/')
    # i collegamenti interni [nome](#voce): il master li mostra come testo, qui diventano veri
    js = re.sub(r'<span class=\\"rif\\" title=\\"(#[^"\\]+)\\">([^<]*)<\\/span>', r'<a href=\\"\1\\">\2<\\/a>', js)
    modello = modello.replace('MASTER PLAN</a>', 'LTT</a>').replace('Cerca: 01, regole, claude...', 'Cerca: pulsante, tabella...')
    tmp = PAGINA.with_suffix('.tmp'); tmp.write_text(modello.replace('__DATI__', js), encoding='utf-8'); os.replace(tmp, PAGINA)
    return len(nodi)


def main():
    db = oggetti(); testo, breve = costruisci_md(db); scrivi_testo(MD_MAPPA, testo)
    r = leggi(README); blocco = '%s\n%s\n%s' % (INIZIO, breve, FINE)
    if INIZIO in r and FINE in r:
        a, resto = r.split(INIZIO, 1); r = a + blocco + resto.split(FINE, 1)[1]; scrivi_testo(README, r)
    else: print('AVVISO: segni MAPPA_OGGETTI non trovati nel README: griglia non aggiornata')
    n = costruisci_html(testo)
    print('LTT.html ricostruita: %d database, %d pagine, link rotti %d' % (len(db), n, sum(len(x['og']['ROTTA']) for x in db.values())))


if __name__ == '__main__':
    try: main()
    except (Exception, SystemExit) as e:
        print('ERRORE: %s' % e); sys.exit(2)
