package s2;

import android.text.TextUtils;
import androidx.preference.Preference;

/* JADX INFO: loaded from: classes.dex */
public final class s {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f21904a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f21905b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean f21906c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f21907d;

    public s(Preference preference) {
        this.f21907d = preference.getClass().getName();
        this.f21904a = preference.M;
        this.f21905b = preference.N;
        this.f21906c = preference.O;
    }

    public final boolean equals(Object obj) {
        if (!(obj instanceof s)) {
            return false;
        }
        s sVar = (s) obj;
        return this.f21904a == sVar.f21904a && this.f21905b == sVar.f21905b && TextUtils.equals(this.f21907d, sVar.f21907d) && this.f21906c == sVar.f21906c && TextUtils.equals(null, null);
    }

    public final int hashCode() {
        return this.f21907d.hashCode() + ((((527 + this.f21904a) * 31) + this.f21905b) * 31);
    }
}
