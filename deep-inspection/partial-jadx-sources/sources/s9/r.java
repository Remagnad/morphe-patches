package s9;

import android.view.View;
import com.honeyspace.common.log.SALogging;

/* JADX INFO: loaded from: classes.dex */
public final class r extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f22264e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ i0 f22265h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ c9.w0 f22266i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ r(i0 i0Var, c9.w0 w0Var, int i6) {
        super(1);
        this.f22264e = i6;
        this.f22265h = i0Var;
        this.f22266i = w0Var;
    }

    public final Boolean invoke(View view) {
        int i6 = this.f22264e;
        i0 i0Var = this.f22265h;
        c9.w0 w0Var = this.f22266i;
        switch (i6) {
            case 0:
                gi.k.m(view, "v");
                i0.c(i0Var, view, w0Var.f4268a);
                break;
            case 1:
                gi.k.m(view, "v");
                i0.c(i0Var, view, w0Var.f4268a);
                break;
            case 2:
                gi.k.m(view, "v");
                i0.c(i0Var, view, w0Var.f4268a);
                break;
            default:
                gi.k.m(view, "v");
                i0.c(i0Var, view, w0Var.f4268a);
                break;
        }
        return Boolean.TRUE;
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        switch (this.f22264e) {
            case 0:
                return invoke((View) obj);
            case 1:
                return invoke((View) obj);
            case 2:
                return invoke((View) obj);
            case 3:
                gi.k.m((View) obj, "it");
                i9.c.f14208e.f(SALogging.Constants.Screen.HOME_FOLDER_PAGE, "SEE_MORE_RESULTS");
                this.f22265h.f22182i.g(((c9.i0) this.f22266i.f4272e.get(0)).f4205b);
                return mm.n.f17980a;
            default:
                return invoke((View) obj);
        }
    }
}
