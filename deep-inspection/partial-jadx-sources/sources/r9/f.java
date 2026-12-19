package r9;

import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import com.honeyspace.search.ui.honeypot.presentation.content.ContentsViewModel;
import f9.e0;
import f9.f0;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class f implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f21398e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ n f21399h;

    public /* synthetic */ f(n nVar, int i6) {
        this.f21398e = i6;
        this.f21399h = nVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        ViewParent parent;
        int i6 = this.f21398e;
        n nVar = this.f21399h;
        switch (i6) {
            case 0:
                gi.k.m(nVar, "this$0");
                nVar.i();
                break;
            case 1:
                gi.k.m(nVar, "this$0");
                View rootView = nVar.getRootView();
                if (rootView != null && (parent = rootView.getParent()) != null && (parent instanceof ViewGroup)) {
                    ViewGroup viewGroup = (ViewGroup) parent;
                    viewGroup.removeViewInLayout(nVar.getRootView());
                    nVar.setRootView(null);
                    viewGroup.addView(nVar.getView());
                }
                nVar.g().f9256c = null;
                break;
            default:
                gi.k.m(nVar, "this$0");
                ContentsViewModel contentsViewModelD = nVar.d();
                contentsViewModelD.f6325j.f18641h.e();
                f0 f0Var = contentsViewModelD.f6326k;
                if (!f0Var.f10524a.isEmpty()) {
                    BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getIO()), null, null, new e0(f0Var, null), 3, null);
                }
                break;
        }
    }
}
