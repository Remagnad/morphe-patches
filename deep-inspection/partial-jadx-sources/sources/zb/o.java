package zb;

import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.utils.ContextExtensionKt;
import dagger.hilt.EntryPoints;

/* JADX INFO: loaded from: classes2.dex */
public final class o extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f26330e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ p f26331h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ o(p pVar, int i6) {
        super(0);
        this.f26330e = i6;
        this.f26331h = pVar;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        int i6 = this.f26330e;
        p pVar = this.f26331h;
        switch (i6) {
            case 0:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(pVar.f26332e), SingletonEntryPoint.class)).getSALoggingHelper();
            default:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(pVar.f26332e), SingletonEntryPoint.class)).getCommonSettingsDataSource();
        }
    }
}
