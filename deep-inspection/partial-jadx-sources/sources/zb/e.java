package zb;

import android.view.Display;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneySpaceComponentEntryPoint;
import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.utils.ContextExtensionKt;
import dagger.hilt.EntryPoints;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f26270e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ g f26271h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ e(g gVar, int i6) {
        super(0);
        this.f26270e = i6;
        this.f26271h = gVar;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        int i6 = this.f26270e;
        g gVar = this.f26271h;
        switch (i6) {
            case 0:
                HoneyGeneratedComponentManager honeyGeneratedComponentManager = gVar.w;
                Display display = gVar.f26273e.getDisplay();
                return ((HoneySpaceComponentEntryPoint) EntryPoints.get(honeyGeneratedComponentManager.generatedComponent(display != null ? display.getDisplayId() : 0), HoneySpaceComponentEntryPoint.class)).getHoneySharedData();
            case 1:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(gVar.f26273e), SingletonEntryPoint.class)).getSALoggingHelper();
            case 2:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(gVar.f26273e), SingletonEntryPoint.class)).getCommonSettingsDataSource();
            default:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(gVar.f26273e), SingletonEntryPoint.class)).getHoneySpaceUtility().getWindowBound(gVar.f26273e);
        }
    }
}
