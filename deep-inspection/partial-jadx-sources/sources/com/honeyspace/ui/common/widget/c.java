package com.honeyspace.ui.common.widget;

import gi.k;
import java.util.Comparator;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class c implements Comparator {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f6580e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f6581h;

    public /* synthetic */ c(int i6, Object obj) {
        this.f6580e = i6;
        this.f6581h = obj;
    }

    @Override // java.util.Comparator
    public final int compare(Object obj, Object obj2) {
        int i6 = this.f6580e;
        Object obj3 = this.f6581h;
        switch (i6) {
            case 0:
                return SamsungWidgetSupportedSpans.parseResultAndAddSupportedSpans$lambda$5((um.e) obj3, obj, obj2);
            case 1:
                return WidgetProviderUtils.getSearchedWidgets$lambda$1((um.e) obj3, obj, obj2);
            case 2:
                return ((Number) ((um.e) obj3).invoke(obj, obj2)).intValue();
            case 3:
                return ((Number) ((um.e) obj3).invoke(obj, obj2)).intValue();
            case 4:
                um.e eVar = (um.e) obj3;
                k.m(eVar, "$tmp0");
                return ((Number) eVar.invoke(obj, obj2)).intValue();
            default:
                um.c[] cVarArr = (um.c[]) obj3;
                k.m(cVarArr, "$selectors");
                for (um.c cVar : cVarArr) {
                    int iQ = k.q((Comparable) cVar.invoke(obj), (Comparable) cVar.invoke(obj2));
                    if (iQ != 0) {
                        return iQ;
                    }
                }
                return 0;
        }
    }
}
