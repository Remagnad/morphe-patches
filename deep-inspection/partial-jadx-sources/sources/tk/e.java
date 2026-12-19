package tk;

import android.content.Context;
import com.honeyspace.common.stub.ExtukManager;
import com.honeyspace.common.stub.SamsungAccountManager;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class e implements SamsungAccountManager.SamsungAccountListener, ExtukManager.ExtukListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f23281a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ h f23282b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Context f23283c;

    public /* synthetic */ e(h hVar, Context context, int i6) {
        this.f23281a = i6;
        this.f23282b = hVar;
        this.f23283c = context;
    }

    @Override // com.honeyspace.common.stub.SamsungAccountManager.SamsungAccountListener, com.honeyspace.common.stub.ExtukManager.ExtukListener
    public final void onResult() {
        int i6 = this.f23281a;
        Context context = this.f23283c;
        h hVar = this.f23282b;
        switch (i6) {
            case 0:
                hVar.f23312c.unbindService(context);
                break;
            default:
                hVar.f23313d.unbindService(context);
                break;
        }
    }
}
