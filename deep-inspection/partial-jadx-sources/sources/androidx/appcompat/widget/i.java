package androidx.appcompat.widget;

import android.content.Context;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class i extends k.x {

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ int f1064n = 0;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final /* synthetic */ n f1065o;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i(n nVar, Context context, k.l lVar, l lVar2) {
        super(context, lVar, lVar2, true);
        this.f1065o = nVar;
        this.f15990g = 8388613;
        f.u0 u0Var = nVar.C;
        this.f15992i = u0Var;
        k.e0 e0Var = this.f15993j;
        if (e0Var != null) {
            e0Var.f15897x = u0Var;
        }
    }

    @Override // k.x
    public final void c() {
        int i6 = this.f1064n;
        n nVar = this.f1065o;
        switch (i6) {
            case 0:
                nVar.f1186z = null;
                super.c();
                break;
            default:
                k.l lVar = nVar.f1170i;
                if (lVar != null) {
                    lVar.c(true);
                }
                nVar.f1185y = null;
                super.c();
                break;
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i(n nVar, Context context, k.f0 f0Var, View view) {
        super(context, f0Var, view, false);
        this.f1065o = nVar;
        if (!f0Var.A.f()) {
            View view2 = nVar.f1176o;
            this.f15989f = view2 == null ? (View) nVar.f1175n : view2;
        }
        f.u0 u0Var = nVar.C;
        this.f15992i = u0Var;
        k.e0 e0Var = this.f15993j;
        if (e0Var != null) {
            e0Var.f15897x = u0Var;
        }
    }
}
