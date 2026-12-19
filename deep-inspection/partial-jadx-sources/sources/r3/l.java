package r3;

import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class l extends s {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Object f21142e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ArrayList f21143h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f21144i = null;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ ArrayList f21145j = null;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ Object f21146k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ ArrayList f21147l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ n f21148m;

    public l(n nVar, Object obj, ArrayList arrayList, Object obj2, ArrayList arrayList2) {
        this.f21148m = nVar;
        this.f21142e = obj;
        this.f21143h = arrayList;
        this.f21146k = obj2;
        this.f21147l = arrayList2;
    }

    @Override // r3.q
    public final void c(r rVar) {
        rVar.w(this);
    }

    @Override // r3.s, r3.q
    public final void e(r rVar) {
        n nVar = this.f21148m;
        Object obj = this.f21142e;
        if (obj != null) {
            nVar.s(obj, this.f21143h, null);
        }
        Object obj2 = this.f21144i;
        if (obj2 != null) {
            nVar.s(obj2, this.f21145j, null);
        }
        Object obj3 = this.f21146k;
        if (obj3 != null) {
            nVar.s(obj3, this.f21147l, null);
        }
    }
}
