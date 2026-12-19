package zb;

import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.ui.common.intelligentPlatform.HoneySpaceScopeEntryPoint;
import dagger.hilt.EntryPoints;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ g f26272e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(g gVar) {
        super(0);
        this.f26272e = gVar;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        return ((HoneySpaceScopeEntryPoint) EntryPoints.get(HoneyGeneratedComponentManager.DefaultImpls.generatedComponent$default(this.f26272e.w, 0, 1, null), HoneySpaceScopeEntryPoint.class)).getHoneySpaceScope();
    }
}
