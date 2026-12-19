package p8;

import com.sec.android.app.launcher.plugins.Plugin;

/* JADX INFO: loaded from: classes.dex */
public final class x {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public boolean f19898a = false;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Plugin f19899b;

    public x(Plugin plugin) {
        this.f19899b = plugin;
    }

    public final Plugin a() {
        return this.f19899b;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof x)) {
            return false;
        }
        x xVar = (x) obj;
        return this.f19898a == xVar.f19898a && gi.k.d(this.f19899b, xVar.f19899b);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v1, types: [int] */
    /* JADX WARN: Type inference failed for: r0v4 */
    /* JADX WARN: Type inference failed for: r0v5 */
    public final int hashCode() {
        boolean z2 = this.f19898a;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        int i6 = r10 * 31;
        Plugin plugin = this.f19899b;
        return i6 + (plugin == null ? 0 : plugin.hashCode());
    }

    public final String toString() {
        return "PluginInfo(initialized=" + this.f19898a + ", plugin=" + this.f19899b + ")";
    }
}
