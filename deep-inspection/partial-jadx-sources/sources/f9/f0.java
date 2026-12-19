package f9;

import android.util.Log;
import java.util.LinkedHashSet;
import javax.inject.Inject;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.SharedFlowKt;

/* JADX INFO: loaded from: classes.dex */
public final class f0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final LinkedHashSet f10524a = new LinkedHashSet();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final MutableSharedFlow f10525b = SharedFlowKt.MutableSharedFlow$default(0, 0, null, 7, null);

    @Inject
    public f0() {
    }

    public final void a(String str, boolean z2) {
        gi.k.m(str, "informantKeys");
        Log.i("InvalidateManager", "invalidate: " + str + ", " + z2);
        synchronized (this.f10524a) {
            try {
                if (z2) {
                    this.f10524a.add(str);
                } else {
                    this.f10524a.remove(str);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }
}
