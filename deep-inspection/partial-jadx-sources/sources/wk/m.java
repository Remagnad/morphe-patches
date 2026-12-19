package wk;

import android.content.Context;
import android.hardware.display.DisplayManager;
import android.view.WindowManager;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes2.dex */
public final class m implements f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f25108a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public ArrayList f25109b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f25110c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final DisplayManager f25111d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public k f25112e;

    public m(Context context) {
        this.f25108a = context;
        this.f25111d = (DisplayManager) context.getSystemService("display");
        this.f25110c = ((WindowManager) context.getSystemService("window")).getDefaultDisplay().getRotation();
    }
}
