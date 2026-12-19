package ak;

import android.content.Context;
import com.samsung.app.honeyspace.edge.common.logging.SALoggingUtils;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class a implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f510e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Context f511h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ String f512i;

    public /* synthetic */ a(Context context, int i6, String str) {
        this.f510e = i6;
        this.f511h = context;
        this.f512i = str;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f510e;
        String str = this.f512i;
        Context context = this.f511h;
        switch (i6) {
            case 0:
                SALoggingUtils.lambda$printSALog$0(context, str);
                break;
            default:
                oc.a.r().getClass();
                oc.a.D(context, "Edge.HandleSettingUtils", str);
                break;
        }
    }
}
