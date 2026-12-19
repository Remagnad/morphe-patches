package w7;

import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public final class a implements Comparable {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final HashMap f24777j = new HashMap(500);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f24778e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final c f24779h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final b f24780i;

    public a(String str, c cVar, b bVar) {
        if (cVar == null) {
            throw new NullPointerException("returnType == null");
        }
        this.f24778e = str;
        this.f24779h = cVar;
        this.f24780i = bVar;
    }

    @Override // java.lang.Comparable
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public final int compareTo(a aVar) {
        if (this == aVar) {
            return 0;
        }
        int iCompareTo = this.f24779h.f24795e.compareTo(aVar.f24779h.f24795e);
        if (iCompareTo != 0) {
            return iCompareTo;
        }
        b bVar = this.f24780i;
        int length = bVar.f25228h.length;
        b bVar2 = aVar.f24780i;
        int length2 = bVar2.f25228h.length;
        int iMin = Math.min(length, length2);
        for (int i6 = 0; i6 < iMin; i6++) {
            int iCompareTo2 = bVar.c(i6).f24795e.compareTo(bVar2.c(i6).f24795e);
            if (iCompareTo2 != 0) {
                return iCompareTo2;
            }
        }
        if (length < length2) {
            return -1;
        }
        return length > length2 ? 1 : 0;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof a)) {
            return false;
        }
        return this.f24778e.equals(((a) obj).f24778e);
    }

    public final int hashCode() {
        return this.f24778e.hashCode();
    }

    public final String toString() {
        return this.f24778e;
    }
}
