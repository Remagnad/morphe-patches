package zi;

import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.utils.ContextExtensionKt;
import dagger.hilt.EntryPoints;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f26403e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ d f26404h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ c(d dVar, int i6) {
        super(0);
        this.f26403e = i6;
        this.f26404h = dVar;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        int i6 = this.f26403e;
        d dVar = this.f26404h;
        switch (i6) {
            case 0:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(dVar.f26405m), SingletonEntryPoint.class)).getGlobalSettingsDataSource();
            default:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(dVar.f26405m), SingletonEntryPoint.class)).getHoneySpaceUtility().getWindowBound(dVar.f26405m);
        }
    }
}
