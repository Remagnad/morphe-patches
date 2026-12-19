package hk;

import android.os.Looper;
import android.util.Log;
import java.lang.reflect.InvocationTargetException;

/* JADX INFO: loaded from: classes2.dex */
public final class b0 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final Boolean f13857b = Boolean.FALSE;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Looper f13858a;

    public b0(Looper looper) {
        this.f13858a = looper;
    }

    public final void a() {
        if (f13857b.booleanValue()) {
            Log.d("Edge.TraceTag", "setSlowLogThresholdMs");
            try {
                Class cls = Long.TYPE;
                Looper.class.getDeclaredMethod("setSlowLogThresholdMs", cls, cls).invoke(this.f13858a, 8L, 16L);
            } catch (IllegalAccessException | NoSuchMethodException | InvocationTargetException e3) {
                Log.d("Edge.TraceTag", "setSlowLogThresholdMs: " + e3);
            }
        }
    }

    public final void b() {
        if (f13857b.booleanValue()) {
            Log.d("Edge.TraceTag", "setTraceTag");
            try {
                Looper.class.getDeclaredMethod("setTraceTag", Long.TYPE).invoke(this.f13858a, 4096L);
            } catch (IllegalAccessException | NoSuchMethodException | InvocationTargetException e3) {
                Log.d("Edge.TraceTag", "setTraceTag: " + e3);
            }
        }
    }
}
