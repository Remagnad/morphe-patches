package androidx.recyclerview.widget;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f3098a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f3099b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Object f3100c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f3101d;

    public a(int i6, int i10, int i11, Object obj) {
        this.f3098a = i6;
        this.f3099b = i10;
        this.f3101d = i11;
        this.f3100c = obj;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof a)) {
            return false;
        }
        a aVar = (a) obj;
        int i6 = this.f3098a;
        if (i6 != aVar.f3098a) {
            return false;
        }
        if (i6 == 8 && Math.abs(this.f3101d - this.f3099b) == 1 && this.f3101d == aVar.f3099b && this.f3099b == aVar.f3101d) {
            return true;
        }
        if (this.f3101d != aVar.f3101d || this.f3099b != aVar.f3099b) {
            return false;
        }
        Object obj2 = this.f3100c;
        if (obj2 != null) {
            if (!obj2.equals(aVar.f3100c)) {
                return false;
            }
        } else if (aVar.f3100c != null) {
            return false;
        }
        return true;
    }

    public final int hashCode() {
        return (((this.f3098a * 31) + this.f3099b) * 31) + this.f3101d;
    }

    public final String toString() {
        String str;
        StringBuilder sb2 = new StringBuilder();
        sb2.append(Integer.toHexString(System.identityHashCode(this)));
        sb2.append("[");
        int i6 = this.f3098a;
        if (i6 == 1) {
            str = "add";
        } else if (i6 == 2) {
            str = "rm";
        } else if (i6 != 4) {
            str = i6 != 8 ? "??" : "mv";
        } else {
            str = "up";
        }
        sb2.append(str);
        sb2.append(",s:");
        sb2.append(this.f3099b);
        sb2.append("c:");
        sb2.append(this.f3101d);
        sb2.append(",p:");
        sb2.append(this.f3100c);
        sb2.append("]");
        return sb2.toString();
    }
}
