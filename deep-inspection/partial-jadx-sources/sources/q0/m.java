package q0;

import android.content.res.Resources;

/* JADX INFO: loaded from: classes.dex */
public final class m {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Resources f20475a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Resources.Theme f20476b;

    public m(Resources resources, Resources.Theme theme) {
        this.f20475a = resources;
        this.f20476b = theme;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || m.class != obj.getClass()) {
            return false;
        }
        m mVar = (m) obj;
        return this.f20475a.equals(mVar.f20475a) && x0.c.a(this.f20476b, mVar.f20476b);
    }

    public final int hashCode() {
        return x0.c.b(this.f20475a, this.f20476b);
    }
}
