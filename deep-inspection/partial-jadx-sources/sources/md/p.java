package md;

import android.content.Context;
import android.content.res.XmlResourceParser;
import android.text.TextUtils;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import java.io.IOException;
import java.util.HashMap;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;

/* JADX INFO: loaded from: classes2.dex */
public final class p implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f17814e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final um.e f17815h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f17816i;

    public p(Context context, n8.b bVar) {
        gi.k.m(context, "context");
        this.f17814e = context;
        this.f17815h = bVar;
        this.f17816i = "OverviewPresetParser";
    }

    public final void a(XmlPullParser xmlPullParser, String str) throws XmlPullParserException, IOException {
        int next;
        do {
            next = xmlPullParser.next();
            if (next == 2) {
                break;
            }
        } while (next != 1);
        if (next != 2) {
            LogTagBuildersKt.errorInfo(this, "No start tag found");
        }
        if (gi.k.d(xmlPullParser.getName(), "favorites")) {
            return;
        }
        LogTagBuildersKt.errorInfo(this, "Unexpected start tag: found " + xmlPullParser.getName() + ", expected favorites");
    }

    public final int b(XmlResourceParser xmlResourceParser) {
        int iC = 0;
        if (xmlResourceParser == null) {
            return 0;
        }
        try {
            a(xmlResourceParser, "favorites");
            int depth = xmlResourceParser.getDepth();
            HashMap map = new HashMap();
            map.put(ParserConstants.TAG_FAVORITE, new o(this));
            while (true) {
                int next = xmlResourceParser.next();
                if ((next == 3 && xmlResourceParser.getDepth() <= depth) || next == 1) {
                    break;
                }
                if (next == 2) {
                    String name = xmlResourceParser.getName();
                    if (gi.k.d(ParserConstants.TAG_SUGGESTED, name)) {
                        iC += c(xmlResourceParser, map);
                    } else {
                        LogTagBuildersKt.errorInfo(this, "invalid tag : " + name);
                    }
                }
            }
        } catch (IOException e3) {
            LogTagBuildersKt.errorInfo(this, "Got exception parseLayout, " + e3);
        } catch (XmlPullParserException e10) {
            LogTagBuildersKt.errorInfo(this, "Got exception parseLayout, " + e10);
        }
        return iC;
    }

    public final int c(XmlResourceParser xmlResourceParser, HashMap map) throws XmlPullParserException, IOException {
        long jLongValue;
        gi.k.m(xmlResourceParser, "parser");
        int depth = xmlResourceParser.getDepth();
        int i6 = 0;
        while (true) {
            int next = xmlResourceParser.next();
            if ((next == 3 && xmlResourceParser.getDepth() <= depth) || next == 1) {
                break;
            }
            if (next == 2) {
                o oVar = (o) map.get(xmlResourceParser.getName());
                if (oVar == null) {
                    LogTagBuildersKt.warn(this, "Ignoring unknown element tag: " + xmlResourceParser.getName());
                } else {
                    p pVar = oVar.f17813a;
                    try {
                        String attributeValue = xmlResourceParser.getAttributeValue("http://schemas.android.com/apk/res-auto/com.android.launcher3", ParserConstants.ATTR_PACKAGE_NAME);
                        if (attributeValue == null) {
                            attributeValue = xmlResourceParser.getAttributeValue(null, ParserConstants.ATTR_PACKAGE_NAME);
                        }
                        gi.k.l(attributeValue, "value");
                        String attributeValue2 = xmlResourceParser.getAttributeValue("http://schemas.android.com/apk/res-auto/com.android.launcher3", ParserConstants.ATTR_CLASS_NAME);
                        if (attributeValue2 == null) {
                            attributeValue2 = xmlResourceParser.getAttributeValue(null, ParserConstants.ATTR_CLASS_NAME);
                        }
                        gi.k.l(attributeValue2, "value");
                        if (TextUtils.isEmpty(attributeValue) || TextUtils.isEmpty(attributeValue2)) {
                            LogTagBuildersKt.warn(pVar, "Skipping invalid <favorite> with no component");
                            jLongValue = -1;
                        } else {
                            jLongValue = ((Number) pVar.f17815h.invoke(attributeValue, attributeValue2)).longValue();
                        }
                    } catch (Exception unused) {
                    }
                    if (jLongValue >= 0) {
                        i6++;
                    }
                }
            }
        }
        return i6;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f17816i;
    }
}
