package com.honeyspace.ui.common.widget;

import android.appwidget.AppWidgetProviderInfo;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.content.res.XmlResourceParser;
import android.graphics.Point;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import dn.n;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import javax.inject.Inject;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes2.dex */
public final class SamsungWidgetSupportedSpans implements LogTag {
    private final String tag = "SamsungWidgetSupportedSpans";
    private final ArrayList<int[]> supportedSpans = new ArrayList<>();
    private final int[] minSpan = new int[2];
    private final int[] maxSpan = new int[2];

    /* JADX INFO: renamed from: com.honeyspace.ui.common.widget.SamsungWidgetSupportedSpans$parseResultAndAddSupportedSpans$2, reason: invalid class name */
    public static final class AnonymousClass2 extends k implements um.e {
        public static final AnonymousClass2 INSTANCE = new AnonymousClass2();

        public AnonymousClass2() {
            super(2);
        }

        @Override // um.e
        public final Integer invoke(int[] iArr, int[] iArr2) {
            int i6 = iArr[0];
            int i10 = iArr[1];
            int i11 = i6 * i10;
            int i12 = iArr2[0];
            int i13 = iArr2[1];
            if (i11 != i12 * i13) {
                i6 *= i10;
                i12 *= i13;
            }
            return Integer.valueOf(i6 - i12);
        }
    }

    @Inject
    public SamsungWidgetSupportedSpans() {
    }

    private final boolean parseData(Context context, PackageManager packageManager, ResolveInfo resolveInfo, String str, Point point) {
        XmlResourceParser xmlResourceParserLoadXmlMetaData = resolveInfo.activityInfo.loadXmlMetaData(packageManager, str);
        return xmlResourceParserLoadXmlMetaData != null && parseSupportedSpans(context, xmlResourceParserLoadXmlMetaData, point);
    }

    private final void parseResultAndAddSupportedSpans(String[] strArr, Point point) {
        int i6 = 0;
        for (String str : strArr) {
            if (!(str.length() == 0)) {
                int iQ0 = n.q0(str, "x", 0, false, 6);
                String strSubstring = str.substring(0, iQ0);
                gi.k.l(strSubstring, "this as java.lang.String…ing(startIndex, endIndex)");
                int i10 = Integer.parseInt(strSubstring);
                String strSubstring2 = str.substring(iQ0 + 1);
                gi.k.l(strSubstring2, "this as java.lang.String).substring(startIndex)");
                int i11 = Integer.parseInt(strSubstring2);
                if (!WidgetSpanUtil.INSTANCE.isEasyGrid(point) || (i10 <= point.x && i11 <= point.y)) {
                    this.supportedSpans.add(new int[]{i10, i11});
                }
            }
        }
        nm.k.w0(this.supportedSpans, new c(i6, AnonymousClass2.INSTANCE));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int parseResultAndAddSupportedSpans$lambda$5(um.e eVar, Object obj, Object obj2) {
        gi.k.m(eVar, "$tmp0");
        return ((Number) eVar.invoke(obj, obj2)).intValue();
    }

    private final boolean parseSupportedSpans(Context context, XmlResourceParser xmlResourceParser, Point point) {
        try {
            int next = xmlResourceParser.next();
            while (next != 2 && next != 1) {
                next = xmlResourceParser.next();
            }
            int attributeResourceValue = xmlResourceParser.getAttributeResourceValue(null, "supportCellSizes", -1);
            if (attributeResourceValue <= -1) {
                return false;
            }
            String[] stringArray = context.getResources().getStringArray(attributeResourceValue);
            gi.k.l(stringArray, "it");
            parseResultAndAddSupportedSpans(stringArray, point);
            return true;
        } catch (Exception e3) {
            LogTagBuildersKt.info(this, "Exception while parsing supported span size : " + e3.getMessage());
            return false;
        }
    }

    private final void setSupportedSpans(Context context, AppWidgetProviderInfo appWidgetProviderInfo, Point point) {
        try {
            Context contextCreatePackageContext = context.createPackageContext(appWidgetProviderInfo.provider.getPackageName(), 4);
            gi.k.l(contextCreatePackageContext, "context.createPackageCon…_RESTRICTED\n            )");
            PackageManager packageManager = contextCreatePackageContext.getPackageManager();
            Intent intent = new Intent("com.sec.android.widgetapp.APPWIDGET_RESIZE");
            intent.setComponent(appWidgetProviderInfo.provider);
            List<ResolveInfo> listQueryBroadcastReceivers = packageManager.queryBroadcastReceivers(intent, PackageManager.ResolveInfoFlags.of(128L));
            gi.k.l(listQueryBroadcastReceivers, "receiverList");
            for (ResolveInfo resolveInfo : listQueryBroadcastReceivers) {
                if (resolveInfo.activityInfo.name.equals(appWidgetProviderInfo.provider.getClassName()) && parseData(contextCreatePackageContext, packageManager, resolveInfo, "com.sec.android.appwidget.widgetinfo", point)) {
                    return;
                }
            }
        } catch (Exception e3) {
            LogTagBuildersKt.info(this, "Exception while getting packageContext : " + e3.getMessage());
        }
    }

    private final void updateMinAndMaxSpan() {
        int[] iArr = this.minSpan;
        iArr[0] = Integer.MAX_VALUE;
        iArr[1] = Integer.MAX_VALUE;
        int[] iArr2 = this.maxSpan;
        iArr2[0] = 1;
        iArr2[1] = 1;
        for (int[] iArr3 : this.supportedSpans) {
            int[] iArr4 = this.minSpan;
            iArr4[0] = Integer.min(iArr4[0], iArr3[0]);
            int[] iArr5 = this.minSpan;
            iArr5[1] = Integer.min(iArr5[1], iArr3[1]);
            int[] iArr6 = this.maxSpan;
            iArr6[0] = Integer.max(iArr6[0], iArr3[0]);
            int[] iArr7 = this.maxSpan;
            iArr7[1] = Integer.max(iArr7[1], iArr3[1]);
        }
    }

    public final int[] getMaximumSpan() {
        return this.maxSpan;
    }

    public final int[] getMinimumSpan() {
        return this.minSpan;
    }

    public final ArrayList<int[]> getSamsungSupportedSpans() {
        return this.supportedSpans;
    }

    public final int[] getSupportedSpans(int i6, int i10) {
        int i11;
        int[] iArr = new int[2];
        int size = this.supportedSpans.size() - 1;
        if (size >= 0) {
            while (true) {
                int i12 = size - 1;
                int[] iArr2 = this.supportedSpans.get(size);
                gi.k.l(iArr2, "supportedSpans[index]");
                int[] iArr3 = iArr2;
                int i13 = iArr3[0];
                if (i13 <= i6 && (i11 = iArr3[1]) <= i10) {
                    iArr[0] = i13;
                    iArr[1] = i11;
                    return iArr;
                }
                if (i12 >= 0) {
                    size = i12;
                }
            }
        }
        return iArr;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final boolean isAvailableSize(int i6, int i10) {
        if (isSamsungSupportedSpanExist()) {
            return isContainSpan(i6, i10);
        }
        return true;
    }

    public final boolean isContainSpan(int i6, int i10) {
        boolean z2;
        Iterator<T> it = this.supportedSpans.iterator();
        while (true) {
            z2 = false;
            if (!it.hasNext()) {
                break;
            }
            int[] iArr = (int[]) it.next();
            if (iArr[0] == i6) {
                z2 = true;
                if (iArr[1] == i10) {
                    break;
                }
            }
        }
        return z2;
    }

    public final boolean isExpandPossible(int i6, int i10, boolean z2, boolean z3) {
        if (!isSamsungSupportedSpanExist()) {
            return true;
        }
        if (!z2 || i6 >= this.maxSpan[0]) {
            return z3 && i10 < this.maxSpan[1];
        }
        return true;
    }

    public final boolean isSamsungSupportedSpanExist() {
        return this.supportedSpans.size() > 0;
    }

    public final void loadSupportedSpans(Context context, AppWidgetProviderInfo appWidgetProviderInfo, Point point) {
        gi.k.m(context, "context");
        gi.k.m(appWidgetProviderInfo, "appWidgetProviderInfo");
        gi.k.m(point, "homeGrid");
        this.supportedSpans.clear();
        if (appWidgetProviderInfo.provider == null) {
            return;
        }
        setSupportedSpans(context, appWidgetProviderInfo, point);
        updateMinAndMaxSpan();
    }

    public final boolean isAvailableSize(int i6, int i10, Point point) {
        gi.k.m(point, "homeGrid");
        if (!isSamsungSupportedSpanExist() || isAvailableSize(i6, i10)) {
            return true;
        }
        int[] iArr = this.minSpan;
        int i11 = iArr[0];
        int i12 = iArr[1];
        int[] iArr2 = this.maxSpan;
        int i13 = iArr2[0];
        int i14 = iArr2[1];
        int i15 = point.x;
        if (i15 < i11) {
            i11 = i15;
            i13 = i11;
        } else if (i15 < i13) {
            i13 = i15;
        }
        int i16 = point.y;
        if (i16 < i12) {
            i12 = i16;
            i14 = i12;
        } else if (i16 < i14) {
            i14 = i16;
        }
        StringBuilder sbS = android.support.v4.media.e.s("resize to ", i6, "x", i10, " calculated resize boundary - w: (");
        i4.e.u(sbS, i11, ", ", i13, ") - h: (");
        sbS.append(i12);
        sbS.append(", ");
        sbS.append(i14);
        sbS.append(")");
        LogTagBuildersKt.info(this, sbS.toString());
        if (i11 <= i6 && i6 <= i13) {
            if (i12 <= i10 && i10 <= i14) {
                return true;
            }
        }
        return false;
    }
}
