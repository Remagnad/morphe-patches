package vd;

import android.content.Context;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.dex.CombinedDexInfo;
import gi.k;
import mm.j;

/* JADX INFO: loaded from: classes2.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f24526a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final d f24527b;

    public e(Context context, boolean z2, CombinedDexInfo combinedDexInfo, td.a aVar) {
        d bVar;
        k.m(context, "context");
        k.m(aVar, "marqueeLogic");
        this.f24526a = context;
        j jVarG = k.G(new hc.c(14, this));
        if (z2) {
            bVar = new a(context, (WindowBounds) jVarG.getValue(), aVar);
        } else {
            ModelFeature.Companion companion = ModelFeature.Companion;
            bVar = (companion.isTabletModel() && combinedDexInfo.isDockedTaskbar().getValue().booleanValue()) ? new b(context, (WindowBounds) jVarG.getValue(), combinedDexInfo, aVar, 0) : companion.isTabletModel() ? new b(context, (WindowBounds) jVarG.getValue(), combinedDexInfo, aVar, 1) : new c(context, (WindowBounds) jVarG.getValue(), aVar);
        }
        this.f24527b = bVar;
    }
}
