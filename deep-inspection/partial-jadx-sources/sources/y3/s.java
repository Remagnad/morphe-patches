package y3;

import com.android.systemui.plugins.WeatherData;

/* JADX INFO: loaded from: classes.dex */
public final class s {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final s f25953c = new s("expandContainers", 0.0f);

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final s f25954d = oc.a.x(0.5f);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final s f25955e = new s("hinge", -1.0f);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f25956a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final float f25957b;

    public s(String str, float f10) {
        gi.k.m(str, WeatherData.DESCRIPTION_KEY);
        this.f25956a = str;
        this.f25957b = f10;
    }

    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof s)) {
            return false;
        }
        s sVar = (s) obj;
        return ((this.f25957b > sVar.f25957b ? 1 : (this.f25957b == sVar.f25957b ? 0 : -1)) == 0) && gi.k.d(this.f25956a, sVar.f25956a);
    }

    public final int hashCode() {
        return (Float.hashCode(this.f25957b) * 31) + this.f25956a.hashCode();
    }

    public final String toString() {
        return this.f25956a;
    }
}
