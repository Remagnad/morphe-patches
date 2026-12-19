package v8;

import androidx.appcompat.widget.b3;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f24240a = 0;

    public final void a(int i6) {
        if (this.f24240a >= i6) {
            return;
        }
        this.f24240a = i6;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        return (obj instanceof a) && this.f24240a == ((a) obj).f24240a;
    }

    public final int hashCode() {
        return Integer.hashCode(this.f24240a);
    }

    public final String toString() {
        return b3.d("IntCounter(value=", this.f24240a, ")");
    }
}
