package m;

import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class c implements Map.Entry {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Object f17380e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Object f17381h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public c f17382i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public c f17383j;

    public c(Object obj, Object obj2) {
        this.f17380e = obj;
        this.f17381h = obj2;
    }

    @Override // java.util.Map.Entry
    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof c)) {
            return false;
        }
        c cVar = (c) obj;
        return this.f17380e.equals(cVar.f17380e) && this.f17381h.equals(cVar.f17381h);
    }

    @Override // java.util.Map.Entry
    public final Object getKey() {
        return this.f17380e;
    }

    @Override // java.util.Map.Entry
    public final Object getValue() {
        return this.f17381h;
    }

    @Override // java.util.Map.Entry
    public final int hashCode() {
        return this.f17381h.hashCode() ^ this.f17380e.hashCode();
    }

    @Override // java.util.Map.Entry
    public final Object setValue(Object obj) {
        throw new UnsupportedOperationException("An entry modification is not supported");
    }

    public final String toString() {
        return this.f17380e + "=" + this.f17381h;
    }
}
