package xb;

import com.honeyspace.sdk.HoneyState;

/* JADX INFO: loaded from: classes2.dex */
public final class o extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f25373e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ m0 f25374h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ o(m0 m0Var, int i6) {
        super(1);
        this.f25373e = i6;
        this.f25374h = m0Var;
    }

    public final void a(HoneyState honeyState) {
        int i6 = this.f25373e;
        m0 m0Var = this.f25374h;
        switch (i6) {
            case 0:
                gi.k.m(honeyState, "honeyState");
                m0.m(m0Var, honeyState);
                break;
            default:
                gi.k.m(honeyState, "honeyState");
                m0.m(m0Var, honeyState);
                break;
        }
    }

    @Override // um.c
    public final /* bridge */ /* synthetic */ Object invoke(Object obj) {
        mm.n nVar = mm.n.f17980a;
        switch (this.f25373e) {
            case 0:
                a((HoneyState) obj);
                break;
            default:
                a((HoneyState) obj);
                break;
        }
        return nVar;
    }
}
