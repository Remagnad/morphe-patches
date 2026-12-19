package zb;

import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.ui.common.minusonepage.MinusOnePageUtils;
import dagger.hilt.EntryPoints;
import gl.t;

/* JADX INFO: loaded from: classes2.dex */
public final class k extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f26298e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ l f26299h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ k(l lVar, int i6) {
        super(0);
        this.f26298e = i6;
        this.f26299h = lVar;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        int i6 = this.f26298e;
        l lVar = this.f26299h;
        switch (i6) {
            case 0:
                return (MinusOnePageUtils) ((t) ((m) EntryPoints.get(ContextExtensionKt.getHomeAppContext(lVar.f26300e), m.class))).N0.get();
            case 1:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(lVar.f26300e), SingletonEntryPoint.class)).getSALoggingHelper();
            case 2:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(lVar.f26300e), SingletonEntryPoint.class)).getCommonSettingsDataSource();
            default:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(lVar.f26300e), SingletonEntryPoint.class)).getHoneySpaceUtility().getWindowBound(lVar.f26300e);
        }
    }
}
