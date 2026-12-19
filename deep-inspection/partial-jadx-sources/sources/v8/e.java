package v8;

import com.honeyspace.sdk.database.entity.MultiDisplayPosition;

/* JADX INFO: loaded from: classes.dex */
public final class e extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f24262e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ i f24263h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ MultiDisplayPosition f24264i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ e(i iVar, MultiDisplayPosition multiDisplayPosition, int i6) {
        super(0);
        this.f24262e = i6;
        this.f24263h = iVar;
        this.f24264i = multiDisplayPosition;
    }

    public final void invoke() {
        int i6 = this.f24262e;
        MultiDisplayPosition multiDisplayPosition = this.f24264i;
        i iVar = this.f24263h;
        switch (i6) {
            case 0:
                w8.c0 c0VarS = iVar.f24288e.s();
                Object obj = c0VarS.f24809a;
                f3.d0 d0Var = (f3.d0) obj;
                d0Var.b();
                d0Var.c();
                try {
                    ((f3.m) c0VarS.f24812d).k(multiDisplayPosition);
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
                    ((f3.m) c0VarS2.f24820l).j(multiDisplayPosition);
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
        switch (this.f24262e) {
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
