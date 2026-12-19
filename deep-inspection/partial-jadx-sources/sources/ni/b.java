package ni;

/* JADX INFO: loaded from: classes2.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f18217a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f18218b;

    public /* synthetic */ b() {
        this(100, 100);
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof b)) {
            return false;
        }
        b bVar = (b) obj;
        return this.f18217a == bVar.f18217a && this.f18218b == bVar.f18218b;
    }

    public final int hashCode() {
        return Integer.hashCode(this.f18218b) + (Integer.hashCode(this.f18217a) * 31);
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("ItemLayout(itemWidth=");
        sb2.append(this.f18217a);
        sb2.append(", itemHeight=");
        return com.honeyspace.ui.common.parser.a.l(sb2, this.f18218b, ")");
    }

    public b(int i6, int i10) {
        this.f18217a = i6;
        this.f18218b = i10;
    }
}
