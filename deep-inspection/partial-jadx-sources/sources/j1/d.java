package j1;

import com.android.systemui.flags.FlagManager;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f14712a;

    public d(String str) {
        k.m(str, FlagManager.EXTRA_NAME);
        this.f14712a = str;
    }

    public final boolean equals(Object obj) {
        if (!(obj instanceof d)) {
            return false;
        }
        return k.d(this.f14712a, ((d) obj).f14712a);
    }

    public final int hashCode() {
        return this.f14712a.hashCode();
    }

    public final String toString() {
        return this.f14712a;
    }
}
