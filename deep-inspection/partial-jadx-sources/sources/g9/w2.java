package g9;

import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class w2 extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f12033e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ c9.w0 f12034h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ w2(c9.w0 w0Var, int i6) {
        super(1);
        this.f12033e = i6;
        this.f12034h = w0Var;
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        int i6 = this.f12033e;
        c9.w0 w0Var = this.f12034h;
        switch (i6) {
            case 0:
                c9.w wVar = (c9.w) obj;
                gi.k.m(wVar, "it");
                return Boolean.valueOf(!dn.n.k0(wVar.f4267m, w0Var.f4269b, true));
            default:
                gi.k.m((View) obj, "it");
                i9.c cVar = i9.c.f14208e;
                String str = w0Var.f4268a;
                int size = w0Var.f4272e.size();
                cVar.getClass();
                i9.c.e("306", size, str);
                um.a aVar = w0Var.f4280m;
                if (aVar != null) {
                    aVar.mo181invoke();
                }
                return mm.n.f17980a;
        }
    }
}
