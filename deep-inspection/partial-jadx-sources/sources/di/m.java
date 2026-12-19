package di;

import com.android.systemui.flags.FlagManager;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.SALogging;
import java.util.ArrayList;
import javax.inject.Inject;
import org.xml.sax.Attributes;
import org.xml.sax.helpers.DefaultHandler;

/* JADX INFO: loaded from: classes2.dex */
public final class m extends DefaultHandler implements LogTag {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f8935h;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public h f8937j;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f8934e = "AppsEdge.AppsEdgeXmlParser";

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public String f8936i = "";

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ArrayList f8938k = new ArrayList();

    @Inject
    public m() {
    }

    @Override // org.xml.sax.helpers.DefaultHandler, org.xml.sax.ContentHandler
    public final void characters(char[] cArr, int i6, int i10) {
        if (this.f8935h) {
            String str = this.f8936i;
            gi.k.j(cArr);
            this.f8936i = com.honeyspace.ui.common.parser.a.j(str, new String(cArr, i6, i10));
        }
    }

    @Override // org.xml.sax.helpers.DefaultHandler, org.xml.sax.ContentHandler
    public final void endElement(String str, String str2, String str3) {
        h hVar;
        gi.k.m(str2, "localName");
        this.f8935h = false;
        if (dn.n.k0(str2, SALogging.Constants.Detail.KEY_TYPE, true)) {
            h hVar2 = this.f8937j;
            if (hVar2 == null) {
                return;
            }
            hVar2.f8897c = Integer.parseInt(this.f8936i);
            return;
        }
        if (dn.n.k0(str2, "pos", true)) {
            h hVar3 = this.f8937j;
            if (hVar3 == null) {
                return;
            }
            hVar3.f8898d = Integer.parseInt(this.f8936i);
            return;
        }
        if (dn.n.k0(str2, "id", true)) {
            h hVar4 = this.f8937j;
            if (hVar4 == null) {
                return;
            }
            hVar4.f8895a = Integer.parseInt(this.f8936i);
            return;
        }
        if (dn.n.k0(str2, "app_info_array", true)) {
            h hVar5 = this.f8937j;
            if (hVar5 == null) {
                return;
            }
            String str4 = this.f8936i;
            gi.k.m(str4, "<set-?>");
            hVar5.f8901g = str4;
            return;
        }
        if (dn.n.k0(str2, "color_index", true)) {
            h hVar6 = this.f8937j;
            if (hVar6 == null) {
                return;
            }
            hVar6.f8904j = Integer.parseInt(this.f8936i);
            return;
        }
        if (dn.n.k0(str2, "custom_color", true)) {
            h hVar7 = this.f8937j;
            if (hVar7 == null) {
                return;
            }
            hVar7.f8905k = Integer.parseInt(this.f8936i);
            return;
        }
        if (dn.n.k0(str2, "container_id", true)) {
            h hVar8 = this.f8937j;
            if (hVar8 == null) {
                return;
            }
            hVar8.f8902h = Integer.parseInt(this.f8936i);
            return;
        }
        if (dn.n.k0(str2, "intent", true)) {
            h hVar9 = this.f8937j;
            if (hVar9 == null) {
                return;
            }
            String str5 = this.f8936i;
            gi.k.m(str5, "<set-?>");
            hVar9.f8903i = str5;
            return;
        }
        if (!dn.n.k0(str2, "component_name", true)) {
            if (!dn.n.k0(str2, "user_id", true) || (hVar = this.f8937j) == null) {
                return;
            }
            hVar.f8900f = Integer.parseInt(this.f8936i);
            return;
        }
        h hVar10 = this.f8937j;
        if (hVar10 == null) {
            return;
        }
        String str6 = this.f8936i;
        gi.k.m(str6, "<set-?>");
        hVar10.f8899e = str6;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f8934e;
    }

    @Override // org.xml.sax.helpers.DefaultHandler, org.xml.sax.ContentHandler
    public final void startElement(String str, String str2, String str3, Attributes attributes) {
        gi.k.m(str2, "localName");
        gi.k.m(attributes, "attributes");
        this.f8935h = true;
        this.f8936i = "";
        if (dn.n.k0(str2, "app", true)) {
            h hVar = new h(0, null, 0, 0, null, 0, 0, null, 0, 0, 2047);
            this.f8937j = hVar;
            String value = attributes.getValue(FlagManager.EXTRA_NAME);
            gi.k.l(value, "attributes.getValue(GenerateXML.INFO)");
            hVar.f8896b = value;
            ArrayList arrayList = this.f8938k;
            h hVar2 = this.f8937j;
            gi.k.j(hVar2);
            arrayList.add(hVar2);
        }
    }
}
