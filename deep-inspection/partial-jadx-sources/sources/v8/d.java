package v8;

import com.honeyspace.sdk.database.entity.ItemGroupData;

/* JADX INFO: loaded from: classes.dex */
public final class d extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f24255e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ i f24256h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ ItemGroupData f24257i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ d(i iVar, ItemGroupData itemGroupData, int i6) {
        super(0);
        this.f24255e = i6;
        this.f24256h = iVar;
        this.f24257i = itemGroupData;
    }

    public final void invoke() {
        int i6 = this.f24255e;
        ItemGroupData itemGroupData = this.f24257i;
        i iVar = this.f24256h;
        switch (i6) {
            case 0:
                w8.c0 c0VarS = iVar.f24288e.s();
                Object obj = c0VarS.f24809a;
                f3.d0 d0Var = (f3.d0) obj;
                d0Var.b();
                d0Var.c();
                try {
                    ((f3.m) c0VarS.f24811c).k(itemGroupData);
                    ((f3.d0) obj).p();
                    return;
                } finally {
                    d0Var.l();
                }
            default:
                w8.c0 c0VarS2 = iVar.f24288e.s();
                Object obj2 = c0VarS2.f24809a;
                f3.d0 d0Var2 = (f3.d0) obj2;
                d0Var2.b();
                d0Var2.c();
                try {
                    ((f3.m) c0VarS2.f24819k).j(itemGroupData);
                    ((f3.d0) obj2).p();
                    return;
                } finally {
                    d0Var2.l();
                }
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final /* bridge */ /* synthetic */ Object mo181invoke() {
        mm.n nVar = mm.n.f17980a;
        switch (this.f24255e) {
            case 0:
                invoke();
                break;
            default:
                invoke();
                break;
        }
        return nVar;
    }
}
