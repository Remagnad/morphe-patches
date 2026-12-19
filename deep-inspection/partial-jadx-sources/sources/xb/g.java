package xb;

import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyScreen;
import com.honeyspace.ui.honeypots.homescreen.droptargetbar.CancelDropTargetBar;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class g implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f25323e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ m0 f25324h;

    public /* synthetic */ g(m0 m0Var, int i6) {
        this.f25323e = i6;
        this.f25324h = m0Var;
    }

    @Override // java.lang.Runnable
    public final void run() {
        CancelDropTargetBar cancelDropTargetBar;
        int i6 = this.f25323e;
        m0 m0Var = this.f25324h;
        switch (i6) {
            case 0:
                gi.k.m(m0Var, "this$0");
                HoneyScreen.DefaultImpls.changeState$default(m0Var, HomeScreen.Normal.INSTANCE, false, 0.0f, false, null, 28, null);
                break;
            default:
                gi.k.m(m0Var, "this$0");
                rb.a aVar = m0Var.I;
                if (aVar != null && (cancelDropTargetBar = aVar.f21571h) != null) {
                    cancelDropTargetBar.b();
                    break;
                }
                break;
        }
    }
}
