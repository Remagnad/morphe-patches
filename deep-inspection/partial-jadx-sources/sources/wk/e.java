package wk;

import android.content.Context;
import android.util.Log;
import com.samsung.android.sdk.cover.ScoverManager;
import com.samsung.android.sdk.cover.ScoverState;
import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: loaded from: classes2.dex */
public final class e implements f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f25076a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public ArrayList f25077b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f25078c = false;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public b f25079d = null;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ScoverManager f25080e = null;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public d1.a f25081f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public d f25082g;

    public e(Context context) {
        this.f25076a = context;
        c();
    }

    public final boolean a() {
        return this.f25078c;
    }

    public final void b() {
        ScoverManager scoverManager;
        b bVar = this.f25079d;
        if (bVar == null || (scoverManager = this.f25080e) == null) {
            return;
        }
        try {
            scoverManager.unregisterListener(bVar);
            this.f25079d = null;
        } catch (mh.a e3) {
            Log.e("Edge.CocktailBarDeviceStateManager", e3.getMessage(), e3);
        }
    }

    public final void c() {
        if (this.f25079d != null) {
            return;
        }
        this.f25079d = new b(this);
        if (this.f25080e == null) {
            this.f25080e = new ScoverManager(this.f25076a);
        }
        try {
            ScoverState coverState = this.f25080e.getCoverState();
            if (coverState != null) {
                boolean z2 = !coverState.getSwitchState();
                ArrayList arrayList = this.f25077b;
                if (arrayList != null) {
                    Iterator it = arrayList.iterator();
                    while (it.hasNext()) {
                        ((c) it.next()).onCoverStateChanged(z2);
                    }
                }
            }
            this.f25080e.registerListener(this.f25079d);
        } catch (mh.a e3) {
            Log.e("Edge.CocktailBarDeviceStateManager", e3.getMessage(), e3);
        }
    }
}
