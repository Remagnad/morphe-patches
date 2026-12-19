package j1;

import g1.k0;
import kotlin.coroutines.Continuation;
import kotlinx.coroutines.flow.Flow;

/* JADX INFO: loaded from: classes.dex */
public final class c implements g1.h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final g1.h f14711a;

    public c(k0 k0Var) {
        this.f14711a = k0Var;
    }

    @Override // g1.h
    public final Object a(um.e eVar, Continuation continuation) {
        return this.f14711a.a(new b(eVar, null), continuation);
    }

    @Override // g1.h
    public final Flow getData() {
        return this.f14711a.getData();
    }
}
