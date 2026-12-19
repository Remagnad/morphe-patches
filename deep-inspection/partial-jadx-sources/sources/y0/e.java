package y0;

import android.view.DisplayCutout;

/* JADX INFO: loaded from: classes.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final DisplayCutout f25847a;

    public e(DisplayCutout displayCutout) {
        this.f25847a = displayCutout;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || e.class != obj.getClass()) {
            return false;
        }
        return x0.c.a(this.f25847a, ((e) obj).f25847a);
    }

    public final int hashCode() {
        DisplayCutout displayCutout = this.f25847a;
        if (displayCutout == null) {
            return 0;
        }
        return displayCutout.hashCode();
    }

    public final String toString() {
        return "DisplayCutoutCompat{" + this.f25847a + "}";
    }
}
