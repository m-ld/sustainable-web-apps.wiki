<map version="freeplane 1.8.0">
<!--To view this file, download free mind mapping software Freeplane from http://freeplane.sourceforge.net -->
<node TEXT="security" LOCALIZED_STYLE_REF="AutomaticLayout.level.root" FOLDED="false" ID="ID_151534771" CREATED="1696921807971" MODIFIED="1700689153601" LINK="sustainable-web-apps.mm">
<edge STYLE="bezier" COLOR="#ff00ff" WIDTH="thin" DASH="SOLID"/>
<hook NAME="MapStyle">
    <properties edgeColorConfiguration="#808080ff,#ff0000ff,#0000ffff,#00ff00ff,#ff00ffff,#00ffffff,#7c0000ff,#00007cff,#007c00ff,#7c007cff,#007c7cff,#7c7c00ff" show_note_icons="true" fit_to_viewport="false"/>

<map_styles>
<stylenode LOCALIZED_TEXT="styles.root_node" STYLE="oval" UNIFORM_SHAPE="true" VGAP_QUANTITY="24.0 pt">
<font SIZE="24"/>
<stylenode LOCALIZED_TEXT="styles.predefined" POSITION="right" STYLE="bubble">
<stylenode LOCALIZED_TEXT="default" ICON_SIZE="12.0 pt" COLOR="#000000" STYLE="fork">
<font NAME="SansSerif" SIZE="10" BOLD="false" ITALIC="false"/>
</stylenode>
<stylenode LOCALIZED_TEXT="defaultstyle.details"/>
<stylenode LOCALIZED_TEXT="defaultstyle.attributes">
<font SIZE="9"/>
</stylenode>
<stylenode LOCALIZED_TEXT="defaultstyle.note" COLOR="#000000" BACKGROUND_COLOR="#ffffff" TEXT_ALIGN="LEFT"/>
<stylenode LOCALIZED_TEXT="defaultstyle.floating">
<edge STYLE="hide_edge"/>
<cloud COLOR="#f0f0f0" SHAPE="ROUND_RECT"/>
</stylenode>
</stylenode>
<stylenode LOCALIZED_TEXT="styles.user-defined" POSITION="right" STYLE="bubble">
<stylenode LOCALIZED_TEXT="styles.topic" COLOR="#18898b" STYLE="fork">
<font NAME="Liberation Sans" SIZE="10" BOLD="true"/>
</stylenode>
<stylenode LOCALIZED_TEXT="styles.subtopic" COLOR="#cc3300" STYLE="fork">
<font NAME="Liberation Sans" SIZE="10" BOLD="true"/>
</stylenode>
<stylenode LOCALIZED_TEXT="styles.subsubtopic" COLOR="#669900">
<font NAME="Liberation Sans" SIZE="10" BOLD="true"/>
</stylenode>
<stylenode LOCALIZED_TEXT="styles.important">
<icon BUILTIN="yes"/>
</stylenode>
</stylenode>
<stylenode LOCALIZED_TEXT="styles.AutomaticLayout" POSITION="right" STYLE="bubble">
<stylenode LOCALIZED_TEXT="AutomaticLayout.level.root" COLOR="#000000" STYLE="oval" SHAPE_HORIZONTAL_MARGIN="10.0 pt" SHAPE_VERTICAL_MARGIN="10.0 pt">
<font SIZE="18"/>
</stylenode>
<stylenode LOCALIZED_TEXT="AutomaticLayout.level,1" COLOR="#0033ff">
<font SIZE="16"/>
</stylenode>
<stylenode LOCALIZED_TEXT="AutomaticLayout.level,2" COLOR="#00b439">
<font SIZE="14"/>
</stylenode>
<stylenode LOCALIZED_TEXT="AutomaticLayout.level,3" COLOR="#990000">
<font SIZE="12"/>
</stylenode>
<stylenode LOCALIZED_TEXT="AutomaticLayout.level,4" COLOR="#111111">
<font SIZE="10"/>
</stylenode>
<stylenode LOCALIZED_TEXT="AutomaticLayout.level,5"/>
<stylenode LOCALIZED_TEXT="AutomaticLayout.level,6"/>
<stylenode LOCALIZED_TEXT="AutomaticLayout.level,7"/>
<stylenode LOCALIZED_TEXT="AutomaticLayout.level,8"/>
<stylenode LOCALIZED_TEXT="AutomaticLayout.level,9"/>
<stylenode LOCALIZED_TEXT="AutomaticLayout.level,10"/>
<stylenode LOCALIZED_TEXT="AutomaticLayout.level,11"/>
</stylenode>
</stylenode>
</map_styles>
</hook>
<hook NAME="AutomaticEdgeColor" COUNTER="17" RULE="ON_BRANCH_CREATION"/>
<node TEXT="variables" POSITION="right" ID="ID_1640041999" CREATED="1696923665369" MODIFIED="1697012013459">
<node TEXT="how users ID&apos;d = &apos;uid&apos;" ID="ID_881101147" CREATED="1696926638402" MODIFIED="1696926659779"/>
<node TEXT="who is domain owner? = &apos;own&apos;" ID="ID_1878861978" CREATED="1696924751319" MODIFIED="1696928366028"/>
<node TEXT="where is domain ACL? = &apos;acl&apos;" ID="ID_972907653" CREATED="1696924773335" MODIFIED="1696928375478"/>
<node TEXT="how is the ACL bound to the domain? = &apos;bind&apos;" ID="ID_35486986" CREATED="1696928203302" MODIFIED="1696928358929">
<node TEXT="e.g. Ably" ID="ID_579552479" CREATED="1696924112207" MODIFIED="1696927252846"/>
</node>
<node TEXT="signatures = &apos;sig&apos;" ID="ID_1921124465" CREATED="1696924830114" MODIFIED="1697012030851">
<node TEXT="transport security" ID="ID_224960076" CREATED="1696924940241" MODIFIED="1696926846331"/>
</node>
<node TEXT="log target = &apos;log&apos;" ID="ID_1136477166" CREATED="1700417738583" MODIFIED="1700417751238"/>
</node>
<node TEXT="gateway" POSITION="right" ID="ID_855231653" CREATED="1696925458399" MODIFIED="1696926691190">
<node TEXT="opinionated" ID="ID_633479113" CREATED="1696926829038" MODIFIED="1696926832088"/>
<node TEXT="named domain" ID="ID_949925337" CREATED="1696929754962" MODIFIED="1696929758474">
<node TEXT="bind =" ID="ID_195125747" CREATED="1696930171068" MODIFIED="1696930173073">
<node TEXT="gw-acc" ID="ID_262138893" CREATED="1696926714431" MODIFIED="1696930176403">
<node TEXT="JWT signed by account" ID="ID_1665884669" CREATED="1696924056012" MODIFIED="1696924097482"/>
<node TEXT="requires secret" ID="ID_134174292" CREATED="1696924133425" MODIFIED="1696924138264"/>
<node TEXT="so, requires service" ID="ID_1442049338" CREATED="1696924141064" MODIFIED="1696924926168">
<icon BUILTIN="messagebox_warning"/>
</node>
</node>
<node TEXT="domain secret" ID="ID_132294556" CREATED="1696930176829" MODIFIED="1696930187235">
<icon BUILTIN="button_cancel"/>
<node TEXT="not supported" ID="ID_1382767335" CREATED="1696930188292" MODIFIED="1696930197091"/>
</node>
</node>
</node>
<node TEXT="uuid domain" ID="ID_1597437077" CREATED="1696929766257" MODIFIED="1696929769476">
<node TEXT="bind = domain secret (encryption)" ID="ID_1101027759" CREATED="1696930102825" MODIFIED="1696930132853"/>
</node>
<node TEXT="no acl" ID="ID_1131887847" CREATED="1696926808618" MODIFIED="1696926810510"/>
<node TEXT="sig =" ID="ID_580554656" CREATED="1696926886965" MODIFIED="1696926889790">
<node TEXT="gw-sig" ID="ID_1969254472" CREATED="1696926735604" MODIFIED="1696926902896"/>
<node TEXT="client-only" ID="ID_279036776" CREATED="1696926735604" MODIFIED="1696926909411">
<node TEXT="no sigs via REST" ID="ID_1282601601" CREATED="1696926917678" MODIFIED="1696926936175"/>
</node>
</node>
<node TEXT="log =" ID="ID_996551146" CREATED="1700417767160" MODIFIED="1700417776006">
<node TEXT="console logs" ID="ID_1594294059" CREATED="1700417776379" MODIFIED="1700475537836">
<icon BUILTIN="button_ok"/>
<node TEXT="not visible to tenants" ID="ID_1766641774" CREATED="1700417788232" MODIFIED="1700475533265">
<icon BUILTIN="messagebox_warning"/>
</node>
</node>
<node TEXT="audit logger" ID="ID_463419024" CREATED="1700417800135" MODIFIED="1700417820597">
<node TEXT="per timeld" ID="ID_1431161199" CREATED="1700417821071" MODIFIED="1700417823326"/>
<node TEXT="deprecated concept, use clone API" ID="ID_785561446" CREATED="1700417823637" MODIFIED="1700470610168">
<icon BUILTIN="negative"/>
</node>
</node>
<node TEXT="clone API webhook" ID="ID_1908551888" CREATED="1700417830691" MODIFIED="1700472504819">
<node TEXT="not yet implemented" ID="ID_1674178124" CREATED="1700472505087" MODIFIED="1700472511624">
<icon BUILTIN="negative"/>
</node>
</node>
<node TEXT="client-side follow" ID="ID_1934045220" CREATED="1700475468575" MODIFIED="1700475478564">
<node TEXT="no sigs" ID="ID_1700511014" CREATED="1700475488398" MODIFIED="1700475503249">
<icon BUILTIN="negative"/>
</node>
</node>
</node>
</node>
<node TEXT="impl" POSITION="right" ID="ID_1583075132" CREATED="1696923352185" MODIFIED="1696948384407">
<node TEXT="with GW" ID="ID_1421508050" CREATED="1696925858199" MODIFIED="1700472593143">
<icon BUILTIN="button_ok"/>
<richcontent TYPE="DETAILS">

<html>
  <head>
    
  </head>
  <body>
    <p>
      private acc
    </p>
    <p>
      + backend
    </p>
  </body>
</html>
</richcontent>
<node TEXT="uid / own =" ID="ID_112003453" CREATED="1696925912009" MODIFIED="1696928515645">
<node TEXT="SASL" ID="ID_1526639698" CREATED="1696926136732" MODIFIED="1696926138218">
<node TEXT="not used for HTTP" ID="ID_229746627" CREATED="1697022700213" MODIFIED="1697703761380" LINK="https://datatracker.ietf.org/doc/html/draft-vanrein-httpauth-sasl">
<icon BUILTIN="negative"/>
</node>
</node>
<node TEXT="OPAQUE" ID="ID_1004923549" CREATED="1696926203378" MODIFIED="1696934759412" LINK="https://www.ctrlc.hu/~stef/blog/posts/Why_and_how_to_use_OPAQUE_for_user_authentication.html">
<node TEXT="acl = backend" ID="ID_22785020" CREATED="1697022454386" MODIFIED="1697022459688"/>
<node TEXT="opaque" ID="ID_465521208" CREATED="1697022714220" MODIFIED="1697022720307">
<icon BUILTIN="negative"/>
</node>
</node>
<node TEXT="WebId" ID="ID_1136837942" CREATED="1696926138578" MODIFIED="1696926140169">
<node TEXT="acl = profile" ID="ID_1814912177" CREATED="1696926488448" MODIFIED="1697022359971"/>
<node TEXT="unfamiliar" ID="ID_1826582051" CREATED="1697022733549" MODIFIED="1697022736834">
<icon BUILTIN="negative"/>
</node>
<node TEXT="expecting WebId sigs" ID="ID_1986868191" CREATED="1696926550628" MODIFIED="1696935932787">
<icon BUILTIN="negative"/>
</node>
</node>
<node TEXT="Matrix" ID="ID_1706239308" CREATED="1697123036488" MODIFIED="1697123041978" LINK="https://matrix.org/docs/matrix-concepts/end-to-end-encryption/">
<node TEXT="also for remotes" ID="ID_447204143" CREATED="1697123046040" MODIFIED="1697123052026"/>
<node TEXT="sig = ?" ID="ID_490477133" CREATED="1697708544404" MODIFIED="1697708547150"/>
</node>
<node TEXT="gw" ID="ID_785237274" CREATED="1697189894036" MODIFIED="1697189904815">
<node TEXT="end-users don&apos;t have gw accounts" ID="ID_1300941576" CREATED="1697190714079" MODIFIED="1697199261196">
<icon BUILTIN="very_negative"/>
</node>
<node TEXT="acl = add ACL to gw" ID="ID_1091568439" CREATED="1697189916615" MODIFIED="1697189929599"/>
<node TEXT="sig = gw-sig" ID="ID_1427536684" CREATED="1697190095826" MODIFIED="1697190101373"/>
</node>
<node TEXT="mutual TLS" ID="ID_950862790" CREATED="1697112260881" MODIFIED="1697190066274">
<node TEXT="X.509: setup heavy" ID="ID_345481701" CREATED="1697113945529" MODIFIED="1697199490590">
<icon BUILTIN="negative"/>
</node>
<node TEXT="no key access for sig" ID="ID_640630051" CREATED="1697708672768" MODIFIED="1697708696045">
<icon BUILTIN="very_negative"/>
</node>
</node>
<node TEXT="custom Basic" ID="ID_1001595661" CREATED="1697203152153" MODIFIED="1697708716416">
<node TEXT="Vercel fn" ID="ID_1739679942" CREATED="1697297114940" MODIFIED="1697297124946" LINK="https://github.com/vercel/examples/tree/main/edge-middleware/basic-auth-password"/>
<node TEXT="not an IDP" ID="ID_1303840644" CREATED="1697708619262" MODIFIED="1697708647140">
<icon BUILTIN="very_negative"/>
</node>
</node>
<node TEXT="WebAuthn" ID="ID_600905369" CREATED="1697704178190" MODIFIED="1697704218770" LINK="https://developer.mozilla.org/en-US/docs/Web/API/Web_Authentication_API">
<node TEXT="standard &amp; some support" ID="ID_1199852745" CREATED="1697704224733" MODIFIED="1697704247571" LINK="https://blog.apnic.net/2022/12/23/is-webauthn-worth-the-investment/">
<icon BUILTIN="positive"/>
<node TEXT="lib" ID="ID_376285162" CREATED="1697707417594" MODIFIED="1697707420306" LINK="https://simplewebauthn.dev/"/>
</node>
<node TEXT="sig = intrinsic PK" ID="ID_127778842" CREATED="1697704259237" MODIFIED="1697708568413">
<node TEXT="possible but awkward" ID="ID_1297169158" CREATED="1697124030912" MODIFIED="1697708577908" LINK="https://security.stackexchange.com/a/238456">
<icon BUILTIN="negative"/>
</node>
</node>
<node TEXT="FOS IDP" ID="ID_207101190" CREATED="1697705356268" MODIFIED="1697706461675">
<node TEXT="Open Identity" ID="ID_76916849" CREATED="1697705363479" MODIFIED="1697705394826" LINK="https://www.openidentityplatform.org/blog/How-to-Setup-WebAuthn-Authentication-in-OpenAM"/>
<node TEXT="Keycloak" ID="ID_1774417708" CREATED="1697705468095" MODIFIED="1697705473901" LINK="https://www.keycloak.org/docs/latest/server_admin/#webauthn_server_administration_guide"/>
<node TEXT="ORY" ID="ID_604848647" CREATED="1697705819070" MODIFIED="1697705823221" LINK="https://www.ory.sh/docs/kratos/passwordless/webauthn"/>
</node>
</node>
<node TEXT="OIDC" ID="ID_1489583374" CREATED="1696926133852" MODIFIED="1699959290767">
<icon BUILTIN="button_ok"/>
<node TEXT="familiar" ID="ID_487078348" CREATED="1697022469912" MODIFIED="1697022474998">
<icon BUILTIN="positive"/>
</node>
<node TEXT="via passport.js" ID="ID_1211376894" CREATED="1696926214190" MODIFIED="1696934279612" LINK="https://www.passportjs.org/packages/">
<node TEXT="session in backend" ID="ID_1101748906" CREATED="1697022198322" MODIFIED="1697022437144"/>
<node TEXT="verbose" ID="ID_926013051" CREATED="1697709556460" MODIFIED="1697709643534" LINK="https://github.com/cfsghost/passport-github/blob/master/examples/login/app.js">
<icon BUILTIN="negative"/>
</node>
<node TEXT="stateful" ID="ID_222663504" CREATED="1697709644547" MODIFIED="1697709647945">
<icon BUILTIN="negative"/>
</node>
</node>
<node TEXT="via federation" ID="ID_1348924923" CREATED="1700667493475" MODIFIED="1700667523394">
<icon BUILTIN="button_ok"/>
<node TEXT="e.g. KeyCloak" ID="ID_744226322" CREATED="1700667510570" MODIFIED="1700667519455"/>
</node>
<node TEXT="acl = backend" ID="ID_425334354" CREATED="1696925160912" MODIFIED="1697022393433"/>
<node TEXT="sig =" ID="ID_1121267336" CREATED="1697190013389" MODIFIED="1697190045680">
<node TEXT="DPoP" ID="ID_846600055" CREATED="1697111049995" MODIFIED="1697190055141" LINK="https://darutk.medium.com/illustrated-dpop-oauth-access-token-security-enhancement-801680d761ff">
<node TEXT="not very supported" ID="ID_1360968752" CREATED="1697112027450" MODIFIED="1697120748264">
<icon BUILTIN="negative"/>
<node TEXT="google" ID="ID_729558550" CREATED="1697120748971" MODIFIED="1697120755991">
<icon BUILTIN="button_cancel"/>
</node>
<node TEXT="gitlab" ID="ID_403144564" CREATED="1697120756770" MODIFIED="1697120761032">
<icon BUILTIN="button_cancel"/>
</node>
</node>
<node TEXT="key is per-token" ID="ID_273220535" CREATED="1697120777974" MODIFIED="1697120802692">
<icon BUILTIN="negative"/>
<node TEXT="not for long-lived sigs" ID="ID_182163712" CREATED="1697120797629" MODIFIED="1697120807182"/>
</node>
</node>
<node TEXT="encrypted private key" ID="ID_492826935" CREATED="1697550412302" MODIFIED="1697550423678">
<node TEXT="by key from server" ID="ID_521727806" CREATED="1697550423879" MODIFIED="1697550430957"/>
<node TEXT="making up protocols..." ID="ID_1596899643" CREATED="1697727874628" MODIFIED="1697727886047">
<icon BUILTIN="very_negative"/>
</node>
</node>
<node TEXT="keystore-idb" ID="ID_1878470932" CREATED="1697198215902" MODIFIED="1699959297596" LINK="https://github.com/fission-codes/keystore-idb">
<icon BUILTIN="button_ok"/>
<node TEXT="per-browser key" ID="ID_821931052" CREATED="1697198232474" MODIFIED="1697198882357"/>
<node TEXT="backend stores pKey" ID="ID_32358461" CREATED="1697198822256" MODIFIED="1697199011859">
<node TEXT="on login" ID="ID_1966646334" CREATED="1697198891918" MODIFIED="1697198897938"/>
<node TEXT="verify end-point" ID="ID_1352897069" CREATED="1697199026696" MODIFIED="1697199726160">
<font STRIKETHROUGH="true"/>
</node>
<node TEXT="logs end-point" ID="ID_704171562" CREATED="1697199593281" MODIFIED="1697199599459"/>
</node>
</node>
</node>
</node>
<node TEXT="ODD" ID="ID_1494059987" CREATED="1697727888927" MODIFIED="1697791226094" LINK="https://odd.dev/">
<arrowlink SHAPE="EDGE_LIKE" COLOR="#000000" WIDTH="1" TRANSPARENCY="200" FONT_SIZE="9" FONT_FAMILY="SansSerif" DESTINATION="ID_1878470932" STARTARROW="NONE" ENDARROW="NONE"/>
<node TEXT="WebCrypto authentication" ID="ID_1321166090" CREATED="1697728015581" MODIFIED="1697728025796" LINK="https://docs.odd.dev/authentication-strategies"/>
</node>
</node>
<node TEXT="app backend" ID="ID_1737188036" CREATED="1696926477693" MODIFIED="1697021407086">
<node TEXT="gw domain" ID="ID_1835899421" CREATED="1697202441645" MODIFIED="1697202506728">
<icon BUILTIN="button_ok"/>
<node TEXT="i.e. service domain, not a TodoList" ID="ID_1505935559" CREATED="1697202526472" MODIFIED="1697202543405"/>
<node TEXT="using clone API" ID="ID_1936519723" CREATED="1697202637061" MODIFIED="1697202644151">
<node TEXT="app is serverless" ID="ID_1750883926" CREATED="1697202644295" MODIFIED="1697202651722"/>
</node>
</node>
<node TEXT="Pantry" ID="ID_12733305" CREATED="1697019216429" MODIFIED="1697202496670" LINK="https://getpantry.cloud/"/>
<node TEXT="GitHub Gists" ID="ID_255686206" CREATED="1697019435164" MODIFIED="1697019471963" LINK="https://docs.github.com/en/rest/gists/gists"/>
</node>
<node TEXT="bind = gw-acc" ID="ID_1907909170" CREATED="1696928454318" MODIFIED="1696928461464"/>
</node>
<node TEXT="w/o GW" ID="ID_732435684" CREATED="1696925867120" MODIFIED="1696935973267"><richcontent TYPE="DETAILS">

<html>
  <head>
    
  </head>
  <body>
    <p>
      or public acc
    </p>
    <p>
      no backend
    </p>
  </body>
</html>
</richcontent>
<node TEXT="uid =" ID="ID_46009421" CREATED="1696928665621" MODIFIED="1696928667602">
<node TEXT="WebId" ID="ID_895704111" CREATED="1696923354378" MODIFIED="1696928671292">
<node TEXT="own = owner webid" ID="ID_24488732" CREATED="1696925142293" MODIFIED="1696930413906"/>
<node TEXT="acl =" ID="ID_46833558" CREATED="1696925160912" MODIFIED="1696929205917">
<node TEXT="app backend" ID="ID_1580084690" CREATED="1696929206511" MODIFIED="1696929207368"/>
<node TEXT="Private Prefs" ID="ID_1770690305" CREATED="1696929207749" MODIFIED="1697199542092" LINK="https://solid.github.io/webid-profile/#private-preferences">
<icon BUILTIN="closed"/>
<node TEXT="never visible to others!" ID="ID_647469551" CREATED="1696930429339" MODIFIED="1697199547874"/>
</node>
</node>
<node TEXT="sig = webid-sig" ID="ID_432625266" CREATED="1696925176898" MODIFIED="1696925195383"/>
<node TEXT="no traction outside Solid" ID="ID_245789550" CREATED="1696934913554" MODIFIED="1696934925378">
<icon BUILTIN="negative"/>
</node>
</node>
<node TEXT="Solid pod" ID="ID_1284729628" CREATED="1696924639470" MODIFIED="1700472577693">
<node TEXT="own &amp; acl = owner pod" ID="ID_1669870722" CREATED="1696925199795" MODIFIED="1696930401463"/>
<node TEXT="Inrupt lib" ID="ID_536931961" CREATED="1696934700953" MODIFIED="1696934964352" LINK="https://docs.inrupt.com/developer-tools/javascript/client-libraries/tutorial/authenticate-browser/"/>
<node TEXT="sig =" ID="ID_394995551" CREATED="1696925233149" MODIFIED="1696928562120">
<node TEXT="webid-sig" ID="ID_1379646818" CREATED="1696925214451" MODIFIED="1696928565776">
<node TEXT="requires WebId" ID="ID_1704982539" CREATED="1696934874414" MODIFIED="1696934881558">
<icon BUILTIN="negative"/>
</node>
</node>
<node TEXT="app" ID="ID_1672916562" CREATED="1696928566303" MODIFIED="1696928568060">
<node TEXT="requires service" ID="ID_570895083" CREATED="1696934849674" MODIFIED="1696934868575">
<icon BUILTIN="negative"/>
</node>
</node>
<node TEXT="no sig" ID="ID_468321957" CREATED="1696934884416" MODIFIED="1700472581497">
<node TEXT="(other example shows it)" ID="ID_1485327363" CREATED="1696936071167" MODIFIED="1696936092869"/>
</node>
</node>
</node>
</node>
<node TEXT="bind =" ID="ID_1273776627" CREATED="1696928622094" MODIFIED="1696928625009">
<node TEXT="Ably" ID="ID_1674810193" CREATED="1696928625705" MODIFIED="1696928631815">
<node TEXT="not open-source" ID="ID_737012869" CREATED="1696929240847" MODIFIED="1696929245302">
<icon BUILTIN="negative"/>
</node>
</node>
<node TEXT="known uuid" ID="ID_1912409306" CREATED="1696934989044" MODIFIED="1696935003153">
<node TEXT="insecure" ID="ID_1148328726" CREATED="1696935012264" MODIFIED="1696935016978">
<icon BUILTIN="negative"/>
</node>
</node>
<node TEXT="domain secret" ID="ID_1557693213" CREATED="1696928632253" MODIFIED="1700472584006">
<node TEXT="in domain" ID="ID_219403533" CREATED="1696935380880" MODIFIED="1696935383098">
<node TEXT="requires sig" ID="ID_415803610" CREATED="1696935400073" MODIFIED="1697199772570"/>
</node>
<node TEXT="in pod" ID="ID_151898533" CREATED="1696935384232" MODIFIED="1700472585525">
<node TEXT="insecure unless transient/rotated" ID="ID_786535855" CREATED="1696935411728" MODIFIED="1696935909150"/>
<node TEXT="&apos;=&gt; session-only domains" ID="ID_908058386" CREATED="1696935478510" MODIFIED="1697199756885"/>
</node>
</node>
</node>
</node>
</node>
<node TEXT="promised" POSITION="left" ID="ID_97348028" CREATED="1696921817073" MODIFIED="1700689164901">
<edge COLOR="#00ffff"/>
<node TEXT="integration with IPs" ID="ID_1081114937" CREATED="1696923179640" MODIFIED="1696923187314"/>
<node TEXT="demo" ID="ID_1469012957" CREATED="1696923206167" MODIFIED="1696923207418">
<node TEXT="login" ID="ID_654079943" CREATED="1696923160335" MODIFIED="1696923161687"/>
<node TEXT="logging (signed)" ID="ID_1826968291" CREATED="1696923166342" MODIFIED="1696923175287"/>
</node>
<node TEXT="security support docs" ID="ID_1201407757" CREATED="1696923214436" MODIFIED="1696923218432"/>
<node TEXT="decentralised" ID="ID_686544155" CREATED="1696923905259" MODIFIED="1696923921797">
<icon BUILTIN="button_cancel"/>
<font STRIKETHROUGH="true"/>
</node>
</node>
<node TEXT="suggested" POSITION="left" ID="ID_1393025254" CREATED="1696923860336" MODIFIED="1700689170076">
<edge COLOR="#7c0000"/>
<node TEXT="OPAQUE" ID="ID_621784843" CREATED="1696923295326" MODIFIED="1696923299996"/>
<node TEXT="SASL" ID="ID_453995815" CREATED="1696923871328" MODIFIED="1696923873658"/>
<node TEXT="Solid" ID="ID_79751742" CREATED="1696924233399" MODIFIED="1696924234682">
<node TEXT="+ multiplayer resource" ID="ID_60862405" CREATED="1696924274551" MODIFIED="1696935139573">
<icon BUILTIN="positive"/>
</node>
</node>
</node>
</node>
</map>
