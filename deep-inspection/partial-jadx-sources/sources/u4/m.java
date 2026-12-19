package u4;

import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import dagger.hilt.EntryPoints;

/* JADX INFO: loaded from: classes.dex */
public final class m extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ n f23621e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m(n nVar) {
        super(0);
        this.f23621e = nVar;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        return (v0) EntryPoints.get(HoneyGeneratedComponentManager.DefaultImpls.generatedComponent$default(this.f23621e.e(), 0, 1, null), v0.class);
    }
}
