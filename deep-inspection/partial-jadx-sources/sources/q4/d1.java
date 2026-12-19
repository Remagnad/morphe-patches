package q4;

import android.content.Context;
import android.util.Log;
import com.honeyspace.common.stub.ExtukManager;
import com.honeyspace.common.stub.SamsungAccountManager;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class d1 implements SamsungAccountManager.SamsungAccountListener, ExtukManager.ExtukListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f20518a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ e1 f20519b;

    public /* synthetic */ d1(e1 e1Var, int i6) {
        this.f20518a = i6;
        this.f20519b = e1Var;
    }

    @Override // com.honeyspace.common.stub.SamsungAccountManager.SamsungAccountListener, com.honeyspace.common.stub.ExtukManager.ExtukListener
    public final void onResult() {
        int i6 = this.f20518a;
        e1 e1Var = this.f20519b;
        switch (i6) {
            case 0:
                gi.k.m(e1Var, "this$0");
                Log.i(e1Var.f20525b, "onResult");
                SamsungAccountManager samsungAccountManager = e1Var.f20526c;
                Context context = e1Var.f20524a;
                if (samsungAccountManager != null) {
                    samsungAccountManager.unbindService(context);
                }
                if (e1Var.f20528e == null) {
                    e1Var.f20528e = new d1(e1Var, 1);
                }
                ExtukManager extukManager = e1Var.f20527d;
                if (extukManager != null) {
                    extukManager.setListener(e1Var.f20528e);
                    extukManager.bindService(context);
                }
                break;
            default:
                gi.k.m(e1Var, "this$0");
                ExtukManager extukManager2 = e1Var.f20527d;
                if (extukManager2 != null) {
                    extukManager2.unbindService(e1Var.f20524a);
                }
                um.a aVar = e1Var.f20530g;
                if (aVar != null) {
                    aVar.mo181invoke();
                }
                break;
        }
    }
}
