package q8;

/* JADX INFO: loaded from: classes.dex */
public final class l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f20836a;

    public l(String str) {
        this.f20836a = str;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        return (obj instanceof l) && gi.k.d(this.f20836a, ((l) obj).f20836a);
    }

    public final int hashCode() {
        return this.f20836a.hashCode();
    }

    public final String toString() {
        return com.honeyspace.ui.common.parser.a.m(new StringBuilder("LoadedSpace(name="), this.f20836a, ")");
    }
}
