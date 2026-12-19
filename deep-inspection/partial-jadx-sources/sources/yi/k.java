package yi;

import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.utils.ContextExtensionKt;
import dagger.hilt.EntryPoints;

/* JADX INFO: loaded from: classes2.dex */
public final class k extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f26140e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ l f26141h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ k(l lVar, int i6) {
        super(0);
        this.f26140e = i6;
        this.f26141h = lVar;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        int i6 = this.f26140e;
        l lVar = this.f26141h;
        switch (i6) {
            case 0:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(lVar.f26142m), SingletonEntryPoint.class)).getGlobalSettingsDataSource();
            default:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(lVar.f26142m), SingletonEntryPoint.class)).getHoneySpaceUtility().getWindowBound(lVar.f26142m);
        }
    }
}
