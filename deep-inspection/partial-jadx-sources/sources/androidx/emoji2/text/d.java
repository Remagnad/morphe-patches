package androidx.emoji2.text;

import w8.h0;

/* JADX INFO: loaded from: classes.dex */
public final class d extends uh.a {

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final /* synthetic */ e f1962t;

    public d(e eVar) {
        this.f1962t = eVar;
    }

    @Override // uh.a
    public final void S(Throwable th2) {
        ((j) this.f1962t.f14778h).d(th2);
    }

    @Override // uh.a
    public final void T(h0 h0Var) {
        e eVar = this.f1962t;
        eVar.f1964j = h0Var;
        h0 h0Var2 = eVar.f1964j;
        w6.e eVar2 = new w6.e(19);
        Object obj = eVar.f14778h;
        c cVar = ((j) obj).f1977h;
        ((j) obj).getClass();
        eVar.f1963i = new q(h0Var2, eVar2, cVar);
        ((j) eVar.f14778h).e();
    }
}
