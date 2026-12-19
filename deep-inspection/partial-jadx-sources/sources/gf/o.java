package gf;

import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.utils.ContextExtensionKt;
import dagger.hilt.EntryPoints;

/* JADX INFO: loaded from: classes2.dex */
public final class o extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f12183e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ p f12184h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ o(p pVar, int i6) {
        super(0);
        this.f12183e = i6;
        this.f12184h = pVar;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        int i6 = this.f12183e;
        p pVar = this.f12184h;
        switch (i6) {
            case 0:
                return pVar.f12186h.f9736e.getAddButtonContainer();
            default:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(pVar.f12188j), SingletonEntryPoint.class)).getSALoggingHelper();
        }
    }
}
