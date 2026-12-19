package tk;

import android.content.Context;
import android.os.AsyncTask;
import android.util.Log;
import com.honeyspace.common.stub.ExtukManager;
import com.honeyspace.common.stub.SamsungAccountManager;
import hk.z;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class a implements SamsungAccountManager.SamsungAccountListener, ExtukManager.ExtukListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f23263a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ c f23264b;

    public /* synthetic */ a(c cVar, int i6) {
        this.f23263a = i6;
        this.f23264b = cVar;
    }

    @Override // com.honeyspace.common.stub.SamsungAccountManager.SamsungAccountListener, com.honeyspace.common.stub.ExtukManager.ExtukListener
    public final void onResult() {
        int i6 = this.f23263a;
        int i10 = 1;
        c cVar = this.f23264b;
        switch (i6) {
            case 0:
                cVar.getClass();
                Log.i("Edge.CheckForUpdates", "onResult");
                if (!cVar.e()) {
                    SamsungAccountManager samsungAccountManager = cVar.f23268c;
                    Context context = cVar.f23266a;
                    samsungAccountManager.unbindService(context);
                    if (cVar.f23272g == null) {
                        cVar.f23272g = new a(cVar, i10);
                    }
                    cVar.f23269d.setListener(cVar.f23272g);
                    cVar.f23269d.bindService(context);
                    break;
                }
                break;
            default:
                if (!cVar.e()) {
                    cVar.f23269d.unbindService(cVar.f23266a);
                    cVar.a();
                    z zVar = new z(1, cVar);
                    cVar.f23267b = zVar;
                    zVar.executeOnExecutor(AsyncTask.THREAD_POOL_EXECUTOR, new Void[0]);
                    break;
                }
                break;
        }
    }
}
