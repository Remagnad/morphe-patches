package g9;

import android.content.Context;
import android.content.res.Resources;
import android.os.CancellationSignal;
import android.os.SemSystemProperties;
import com.samsung.android.lib.episode.EternalContract;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class v {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f12006a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final CancellationSignal f12007b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final CoroutineScope f12008c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final a f12009d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final mm.j f12010e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final mm.j f12011f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final mm.j f12012g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final mm.j f12013h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final mm.j f12014i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final mm.j f12015j;

    public v(Context context, CancellationSignal cancellationSignal, CoroutineScope coroutineScope, a aVar) {
        gi.k.m(context, "context");
        gi.k.m(cancellationSignal, "cancellationSignal");
        gi.k.m(coroutineScope, "searchScope");
        this.f12006a = context;
        this.f12007b = cancellationSignal;
        this.f12008c = coroutineScope;
        this.f12009d = aVar;
        this.f12010e = gi.k.G(new u(this, 1));
        this.f12011f = gi.k.G(new u(this, 5));
        this.f12012g = gi.k.G(new u(this, 4));
        this.f12013h = gi.k.G(new u(this, 3));
        this.f12014i = gi.k.G(new u(this, 0));
        this.f12015j = gi.k.G(new u(this, 2));
    }

    public static final boolean a(v vVar) {
        vVar.getClass();
        String str = SemSystemProperties.get("ro.build.characteristics");
        gi.k.l(str, "get(\"ro.build.characteristics\")");
        return dn.n.h0(str, EternalContract.DEVICE_TYPE_TABLET, false);
    }

    public final Context b() {
        return this.f12006a;
    }

    public final Resources c() {
        Object value = this.f12011f.getValue();
        gi.k.l(value, "<get-resources>(...)");
        return (Resources) value;
    }

    public final boolean d() {
        return ((Boolean) this.f12010e.getValue()).booleanValue();
    }

    public final boolean e() {
        return ((Boolean) this.f12013h.getValue()).booleanValue();
    }
}
