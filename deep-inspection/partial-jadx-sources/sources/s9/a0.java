package s9;

import android.view.View;
import com.honeyspace.common.log.SALogging;

/* JADX INFO: loaded from: classes.dex */
public final class a0 extends kotlin.jvm.internal.k implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f22087e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ int f22088h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ i0 f22089i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ c9.i0 f22090j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ a0(int i6, i0 i0Var, c9.i0 i0Var2, int i10) {
        super(2);
        this.f22087e = i10;
        this.f22088h = i6;
        this.f22089i = i0Var;
        this.f22090j = i0Var2;
    }

    public final void a(View view, u9.c cVar) {
        int i6 = this.f22087e;
        c9.i0 i0Var = this.f22090j;
        i0 i0Var2 = this.f22089i;
        int i10 = this.f22088h;
        switch (i6) {
            case 0:
                gi.k.m(view, "<anonymous parameter 0>");
                gi.k.m(cVar, "<anonymous parameter 1>");
                i9.c cVar2 = i9.c.f14208e;
                cVar2.f(SALogging.Constants.Screen.APPS_PAGE, String.valueOf(i10));
                cVar2.f(SALogging.Constants.Screen.HOME_FOLDER_PAGE, "HISTORY");
                i0Var2.f22182i.g(i0Var.d());
                break;
            default:
                gi.k.m(view, "<anonymous parameter 0>");
                gi.k.m(cVar, "<anonymous parameter 1>");
                i9.c cVar3 = i9.c.f14208e;
                cVar3.f(SALogging.Constants.Screen.APPS_SORT_STATUS, String.valueOf(i10));
                cVar3.f(SALogging.Constants.Screen.HOME_FOLDER_PAGE, "INDEXD_KEYWORD");
                i0Var2.f22182i.g(i0Var.d());
                break;
        }
    }

    @Override // um.e
    public final /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
        mm.n nVar = mm.n.f17980a;
        switch (this.f22087e) {
            case 0:
                a((View) obj, (u9.c) obj2);
                break;
            default:
                a((View) obj, (u9.c) obj2);
                break;
        }
        return nVar;
    }
}
