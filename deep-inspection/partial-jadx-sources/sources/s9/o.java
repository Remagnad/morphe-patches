package s9;

import android.net.Uri;
import f9.y1;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes.dex */
public final class o extends SuspendLambda implements um.f {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f22231e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ int f22232h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ c9.i0 f22233i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ c9.w0 f22234j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ i0 f22235k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ o(c9.w0 w0Var, i0 i0Var, Continuation continuation, int i6) {
        super(3, continuation);
        this.f22231e = i6;
        this.f22234j = w0Var;
        this.f22235k = i0Var;
    }

    public final Object a(int i6, c9.i0 i0Var, Continuation continuation) {
        mm.n nVar = mm.n.f17980a;
        int i10 = this.f22231e;
        c9.w0 w0Var = this.f22234j;
        i0 i0Var2 = this.f22235k;
        switch (i10) {
            case 0:
                o oVar = new o(w0Var, i0Var2, continuation, 0);
                oVar.f22232h = i6;
                oVar.f22233i = i0Var;
                return oVar.invokeSuspend(nVar);
            case 1:
                o oVar2 = new o(w0Var, i0Var2, continuation, 1);
                oVar2.f22232h = i6;
                oVar2.f22233i = i0Var;
                return oVar2.invokeSuspend(nVar);
            default:
                o oVar3 = new o(w0Var, i0Var2, continuation, 2);
                oVar3.f22232h = i6;
                oVar3.f22233i = i0Var;
                return oVar3.invokeSuspend(nVar);
        }
    }

    @Override // um.f
    public final /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
        switch (this.f22231e) {
            case 0:
                break;
            case 1:
                break;
            default:
                break;
        }
        return a(((Number) obj).intValue(), (c9.i0) obj2, (Continuation) obj3);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        int i6 = this.f22231e;
        int i10 = 0;
        i0 i0Var = this.f22235k;
        c9.w0 w0Var = this.f22234j;
        switch (i6) {
            case 0:
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                uh.a.l0(obj);
                int i11 = this.f22232h;
                c9.i0 i0Var2 = this.f22233i;
                gi.k.k(i0Var2, "null cannot be cast to non-null type com.honeyspace.search.data.Content.AppContent");
                c9.b bVar = (c9.b) i0Var2;
                u9.c cVar = new u9.c(1, w0Var.f4268a, i11, i0Var2.d(), null, null, null, null, null, w0Var.f4269b, null, null, null, 0, 0, null, false, i0Var.f22193t, null, 0, new n(w0Var, i0Var, i0Var2, i11), 7339504);
                cVar.E = bVar.f4176m;
                cVar.F = bVar.f4177n;
                cVar.G = bVar.f4178o;
                cVar.f23729x = new m(i10, i0Var2, i0Var);
                return cVar;
            case 1:
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                uh.a.l0(obj);
                int i12 = this.f22232h;
                c9.i0 i0Var3 = this.f22233i;
                Uri uri = i0Var3.f4210g;
                String strD = i0Var3.d();
                String str = i0Var3.f4205b;
                String str2 = i0Var3.f4206c;
                if (!(i0Var3 instanceof c9.l)) {
                    int i13 = i0Var3 instanceof c9.t ? 10 : 13;
                    String str3 = str2;
                    return new u9.c(i13, w0Var.f4268a, i12, strD, str, str3, "", "", null, w0Var.f4269b, null, uri, null, i0Var3.c(), 0, null, false, i0Var.f22192s, null, i0Var3 instanceof c9.t ? 1 : 0, new n(i0Var3, i0Var, w0Var, i12, 1), 3059968);
                }
                str2 = ((c9.l) i0Var3).f4239p;
                String str4 = str2;
                return new u9.c(i13, w0Var.f4268a, i12, strD, str, str4, "", "", null, w0Var.f4269b, null, uri, null, i0Var3.c(), 0, null, false, i0Var.f22192s, null, i0Var3 instanceof c9.t ? 1 : 0, new n(i0Var3, i0Var, w0Var, i12, 1), 3059968);
            default:
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                uh.a.l0(obj);
                int i14 = this.f22232h;
                c9.i0 i0Var4 = this.f22233i;
                if (i0Var4 instanceof c9.d0) {
                    i10 = 2;
                } else {
                    boolean z2 = i0Var4 instanceof c9.e;
                }
                int i15 = i10;
                kotlin.jvm.internal.z zVar = new kotlin.jvm.internal.z();
                zVar.f16619e = y1.f10796r;
                if (i0Var4 instanceof c9.e) {
                    zVar.f16619e = ((c9.e) i0Var4).f4184m;
                }
                return new u9.c(i15, w0Var.f4268a, i14, i0Var4.d(), i0Var4.f4205b, null, null, null, null, w0Var.f4269b, null, i0Var4.f4210g, null, i0Var4.c(), 0, null, false, i0Var.f22192s, null, 0, new r.b(zVar, w0Var, i14, i0Var), 7321056);
        }
    }
}
