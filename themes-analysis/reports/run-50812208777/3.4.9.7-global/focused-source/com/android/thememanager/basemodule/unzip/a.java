package com.android.thememanager.basemodule.unzip;

import android.text.TextUtils;
import android.util.Log;
import com.android.thememanager.basemodule.unzip.model.Manifest;
import com.android.thememanager.basemodule.utils.o2;
import com.android.thememanager.basemodule.utils.r1;
import com.miui.miapm.block.core.MethodRecorder;
import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Map;
import javax.xml.parsers.DocumentBuilderFactory;
import javax.xml.parsers.ParserConfigurationException;
import org.w3c.dom.Element;
import org.w3c.dom.Node;
import org.w3c.dom.NodeList;
import org.xml.sax.SAXException;

/* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
/* JADX INFO: loaded from: classes6.dex */
public class a {
    public static final String A = "historyBizIds";
    public static final String B = "isGame";
    public static final String C = "aiAppExtra";
    public static final String D = "appName";
    public static final String E = "rearScreenVersion";
    public static final String F = "thmAppVersion";
    public static final String G = "romVersion";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final String f59980b = "ManifestManager";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected static final String f59981c = "theme";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    protected static final String f59982d = "platform";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    @Deprecated
    protected static final String f59983e = "uiVersion";

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    protected static final String f59984f = "version";

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    protected static final String f59985g = "screenRatio";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    protected static final String f59986h = "author";

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    protected static final String f59987i = "designer";

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    protected static final String f59988j = "title";

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    protected static final String f59989k = "description";

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    protected static final String f59990l = "authors";

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    protected static final String f59991m = "designers";

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    protected static final String f59992n = "titles";

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    protected static final String f59993o = "descriptions";

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    protected static final String f59994p = "fontWeight";

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    protected static final String f59995q = "miuiAdapterVersion";

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    protected static final String f59996r = "wallpaperStyle";

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    protected static final String f59997s = "productid";

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    protected static final String f59998t = "locale";

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public static final String f59999u = "subResourceType";

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public static final String f60000v = "editable";

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public static final String f60001w = "isThirdParties";

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public static final String f60002x = "supportAon";

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public static final String f60003y = "isRearScreenNeedLogin";

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public static final String f60004z = "isUserShared";

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private Manifest f60005a;

    public a(File manifestFile) {
        this.f60005a = F(manifestFile);
    }

    private static void A(Element element, Manifest manifest) {
        MethodRecorder.i(4341);
        NodeList elementsByTagName = element.getElementsByTagName("designer");
        if (elementsByTagName != null && elementsByTagName.getLength() > 0) {
            for (int i10 = 0; i10 < elementsByTagName.getLength(); i10++) {
                z((Element) elementsByTagName.item(i10), manifest);
            }
        }
        MethodRecorder.o(4341);
    }

    private static void B(Element element, Manifest manifest) {
        MethodRecorder.i(4344);
        manifest.setFontWeight(element.getTextContent());
        MethodRecorder.o(4344);
    }

    private static void C(Element element, Manifest manifest) {
        MethodRecorder.i(4350);
        manifest.setIsRearScreenNeedLogin(Boolean.parseBoolean(element.getTextContent()));
        MethodRecorder.o(4350);
    }

    private static void D(Element element, Manifest manifest) {
        MethodRecorder.i(4348);
        manifest.setThirdParties(Boolean.parseBoolean(element.getTextContent()));
        MethodRecorder.o(4348);
    }

    private static void E(Element element, Manifest manifest) {
        MethodRecorder.i(4372);
        manifest.setUserShared(Boolean.parseBoolean(element.getTextContent()));
        MethodRecorder.o(4372);
    }

    public static Manifest F(File file) {
        MethodRecorder.i(4330);
        Manifest manifest = new Manifest();
        try {
            NodeList childNodes = DocumentBuilderFactory.newInstance().newDocumentBuilder().parse(file).getDocumentElement().getChildNodes();
            if (childNodes != null && childNodes.getLength() > 0) {
                for (int i10 = 0; i10 < childNodes.getLength(); i10++) {
                    Node nodeItem = childNodes.item(i10);
                    if (nodeItem.getNodeType() == 1) {
                        Element element = (Element) nodeItem;
                        String tagName = element.getTagName();
                        if ("platform".equals(tagName) || "uiVersion".equals(tagName)) {
                            H(element, manifest);
                        } else if ("version".equals(tagName)) {
                            P(element, manifest);
                        } else if ("author".equals(tagName)) {
                            v(element, manifest);
                        } else if ("designer".equals(tagName)) {
                            z(element, manifest);
                        } else if ("title".equals(tagName)) {
                            N(element, manifest);
                        } else if ("description".equals(tagName)) {
                            x(element, manifest);
                        } else if ("fontWeight".equals(tagName)) {
                            B(element, manifest);
                        } else if (f59990l.equals(tagName)) {
                            w(element, manifest);
                        } else if (f59991m.equals(tagName)) {
                            A(element, manifest);
                        } else if (f59992n.equals(tagName)) {
                            O(element, manifest);
                        } else if (f59993o.equals(tagName)) {
                            y(element, manifest);
                        } else if (f59985g.equals(tagName)) {
                            K(element, manifest);
                        } else if ("miuiAdapterVersion".equals(tagName)) {
                            G(element, manifest);
                        } else if (f59996r.equals(tagName)) {
                            Q(element, manifest);
                        } else if (f59997s.equals(tagName)) {
                            I(element, manifest);
                        } else if (f59999u.equals(tagName)) {
                            L(element, manifest);
                        } else if (f60000v.equals(tagName)) {
                            J(element, manifest);
                        } else if (f60001w.equals(tagName)) {
                            D(element, manifest);
                        } else if (f60002x.equals(tagName)) {
                            M(element, manifest);
                        } else if (f60003y.equals(tagName)) {
                            C(element, manifest);
                        } else if (f60004z.equals(tagName)) {
                            E(element, manifest);
                        } else if (A.equals(tagName)) {
                            manifest.setHistoryBizIds(element.getTextContent());
                        } else if ("isGame".equals(tagName)) {
                            manifest.setIsGame("true".equalsIgnoreCase(element.getTextContent()));
                        } else if (C.equals(tagName)) {
                            manifest.setAiAppExtra(element.getTextContent());
                        } else if ("appName".equals(tagName)) {
                            manifest.setAppName(element.getTextContent());
                        } else if (E.equals(tagName)) {
                            manifest.setRearScreenVersion(element.getTextContent());
                        } else if (F.equals(tagName)) {
                            manifest.setThmAppVersion(element.getTextContent());
                        } else if (G.equals(tagName)) {
                            manifest.setRequiredRomVersion(element.getTextContent());
                        }
                    }
                }
            }
        } catch (IOException e10) {
            e10.printStackTrace();
        } catch (NumberFormatException e11) {
            e11.printStackTrace();
        } catch (ParserConfigurationException e12) {
            e12.printStackTrace();
        } catch (SAXException e13) {
            e13.printStackTrace();
        }
        MethodRecorder.o(4330);
        return manifest;
    }

    private static void G(Element element, Manifest manifest) {
        MethodRecorder.i(4345);
        String textContent = element.getTextContent();
        if (!TextUtils.isEmpty(textContent)) {
            manifest.setMiuiAdapterVersion(Float.parseFloat(textContent));
        }
        MethodRecorder.o(4345);
    }

    private static void H(Element element, Manifest manifest) {
        MethodRecorder.i(4332);
        manifest.setPlatform(Integer.parseInt(element.getTextContent()));
        MethodRecorder.o(4332);
    }

    private static void I(Element element, Manifest manifest) {
        MethodRecorder.i(4331);
        manifest.setProductId(element.getTextContent());
        MethodRecorder.o(4331);
    }

    private static void J(Element element, Manifest manifest) {
        MethodRecorder.i(4347);
        manifest.setRearScreenEditable(Boolean.parseBoolean(element.getTextContent()));
        MethodRecorder.o(4347);
    }

    private static void K(Element element, Manifest manifest) {
        MethodRecorder.i(4334);
        manifest.setScreenRatio(element.getTextContent());
        MethodRecorder.o(4334);
    }

    private static void L(Element element, Manifest manifest) {
        MethodRecorder.i(4346);
        manifest.setSubResourceType(element.getTextContent());
        MethodRecorder.o(4346);
    }

    private static void M(Element element, Manifest manifest) {
        MethodRecorder.i(4349);
        manifest.setSupportAon(Boolean.parseBoolean(element.getTextContent()));
        MethodRecorder.o(4349);
    }

    private static void N(Element element, Manifest manifest) {
        MethodRecorder.i(4338);
        String textContent = element.getTextContent();
        String attribute = element.getAttribute(f59998t);
        if (TextUtils.isEmpty(attribute)) {
            attribute = "fallback";
        }
        manifest.putTitle(attribute, textContent);
        MethodRecorder.o(4338);
    }

    private static void O(Element element, Manifest manifest) {
        MethodRecorder.i(4342);
        NodeList elementsByTagName = element.getElementsByTagName("title");
        if (elementsByTagName != null && elementsByTagName.getLength() > 0) {
            for (int i10 = 0; i10 < elementsByTagName.getLength(); i10++) {
                N((Element) elementsByTagName.item(i10), manifest);
            }
        }
        MethodRecorder.o(4342);
    }

    private static void P(Element element, Manifest manifest) {
        MethodRecorder.i(4333);
        manifest.setVersion(element.getTextContent());
        MethodRecorder.o(4333);
    }

    private static void Q(Element element, Manifest manifest) {
        MethodRecorder.i(4335);
        String textContent = element.getTextContent();
        if (!TextUtils.isEmpty(textContent)) {
            try {
                manifest.setWallpaperStyle(r1.j(textContent));
            } catch (Exception unused) {
                Log.e(f59980b, "Invalid wallpaperStyle value: " + textContent);
                manifest.setWallpaperStyle(-1);
            }
        }
        MethodRecorder.o(4335);
    }

    private static void v(Element element, Manifest manifest) {
        MethodRecorder.i(4336);
        String textContent = element.getTextContent();
        String attribute = element.getAttribute(f59998t);
        if (TextUtils.isEmpty(attribute)) {
            attribute = "fallback";
        }
        manifest.putAuthor(attribute, textContent);
        MethodRecorder.o(4336);
    }

    private static void w(Element element, Manifest manifest) {
        MethodRecorder.i(4340);
        NodeList elementsByTagName = element.getElementsByTagName("author");
        if (elementsByTagName != null && elementsByTagName.getLength() > 0) {
            for (int i10 = 0; i10 < elementsByTagName.getLength(); i10++) {
                v((Element) elementsByTagName.item(i10), manifest);
            }
        }
        MethodRecorder.o(4340);
    }

    private static void x(Element element, Manifest manifest) {
        MethodRecorder.i(4339);
        String textContent = element.getTextContent();
        String attribute = element.getAttribute(f59998t);
        if (TextUtils.isEmpty(attribute)) {
            attribute = "fallback";
        }
        manifest.putDescription(attribute, textContent);
        MethodRecorder.o(4339);
    }

    private static void y(Element element, Manifest manifest) {
        MethodRecorder.i(4343);
        NodeList elementsByTagName = element.getElementsByTagName("description");
        if (elementsByTagName != null && elementsByTagName.getLength() > 0) {
            for (int i10 = 0; i10 < elementsByTagName.getLength(); i10++) {
                x((Element) elementsByTagName.item(i10), manifest);
            }
        }
        MethodRecorder.o(4343);
    }

    private static void z(Element element, Manifest manifest) {
        MethodRecorder.i(4337);
        String textContent = element.getTextContent();
        String attribute = element.getAttribute(f59998t);
        if (TextUtils.isEmpty(attribute)) {
            attribute = "fallback";
        }
        manifest.putDesigner(attribute, textContent);
        MethodRecorder.o(4337);
    }

    public String a() {
        MethodRecorder.i(4370);
        String aiAppExtra = this.f60005a.getAiAppExtra();
        MethodRecorder.o(4370);
        return aiAppExtra;
    }

    public String b() {
        MethodRecorder.i(4371);
        String appName = this.f60005a.getAppName();
        MethodRecorder.o(4371);
        return appName;
    }

    public Map<String, String> c() {
        MethodRecorder.i(4354);
        Map<String, String> authors = this.f60005a.getAuthors();
        MethodRecorder.o(4354);
        return authors;
    }

    public Map<String, String> d() {
        MethodRecorder.i(4357);
        Map<String, String> descriptions = this.f60005a.getDescriptions();
        MethodRecorder.o(4357);
        return descriptions;
    }

    public Map<String, String> e() {
        MethodRecorder.i(4355);
        Map<String, String> designers = this.f60005a.getDesigners();
        MethodRecorder.o(4355);
        return designers;
    }

    public ArrayList<Integer> f() {
        MethodRecorder.i(4358);
        ArrayList<Integer> arrayListF = o2.f(this.f60005a.getFontWeight(), ",");
        MethodRecorder.o(4358);
        return arrayListF;
    }

    public String g() {
        MethodRecorder.i(4368);
        String historyBizIds = this.f60005a.getHistoryBizIds();
        MethodRecorder.o(4368);
        return historyBizIds;
    }

    public boolean h() {
        MethodRecorder.i(4369);
        boolean isGame = this.f60005a.getIsGame();
        MethodRecorder.o(4369);
        return isGame;
    }

    public float i() {
        MethodRecorder.i(4359);
        float miuiAdapterVersion = this.f60005a.getMiuiAdapterVersion();
        MethodRecorder.o(4359);
        return miuiAdapterVersion;
    }

    public int j() {
        MethodRecorder.i(4351);
        int platform = this.f60005a.getPlatform();
        MethodRecorder.o(4351);
        return platform;
    }

    public String k() {
        MethodRecorder.i(4361);
        String productId = this.f60005a.getProductId();
        MethodRecorder.o(4361);
        return productId;
    }

    public String l() {
        MethodRecorder.i(4353);
        String screenRatio = this.f60005a.getScreenRatio();
        MethodRecorder.o(4353);
        return screenRatio;
    }

    public String m() {
        MethodRecorder.i(4362);
        String subResourceType = this.f60005a.getSubResourceType();
        MethodRecorder.o(4362);
        return subResourceType;
    }

    public Map<String, String> n() {
        MethodRecorder.i(4356);
        Map<String, String> titles = this.f60005a.getTitles();
        MethodRecorder.o(4356);
        return titles;
    }

    public String o() {
        MethodRecorder.i(4352);
        String version = this.f60005a.getVersion();
        MethodRecorder.o(4352);
        return version;
    }

    public int p() {
        MethodRecorder.i(4360);
        int wallpaperStyle = this.f60005a.getWallpaperStyle();
        MethodRecorder.o(4360);
        return wallpaperStyle;
    }

    public boolean q() {
        MethodRecorder.i(4363);
        boolean zIsRearScreenEditable = this.f60005a.isRearScreenEditable();
        MethodRecorder.o(4363);
        return zIsRearScreenEditable;
    }

    public boolean r() {
        MethodRecorder.i(4366);
        boolean isRearScreenNeedLogin = this.f60005a.getIsRearScreenNeedLogin();
        MethodRecorder.o(4366);
        return isRearScreenNeedLogin;
    }

    public boolean s() {
        MethodRecorder.i(4365);
        boolean zIsSupportAon = this.f60005a.isSupportAon();
        MethodRecorder.o(4365);
        return zIsSupportAon;
    }

    public boolean t() {
        MethodRecorder.i(4364);
        boolean zIsThirdParties = this.f60005a.isThirdParties();
        MethodRecorder.o(4364);
        return zIsThirdParties;
    }

    public boolean u() {
        MethodRecorder.i(4367);
        boolean zIsUserShared = this.f60005a.isUserShared();
        MethodRecorder.o(4367);
        return zIsUserShared;
    }
}
