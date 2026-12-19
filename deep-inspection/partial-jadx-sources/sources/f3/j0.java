package f3;

/* JADX INFO: loaded from: classes.dex */
public final class j0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f10224a = 1;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f10225b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean f10226c;

    public j0(String str, boolean z2) {
        this.f10225b = str;
        this.f10226c = z2;
    }

    public final String toString() {
        switch (this.f10224a) {
            case 1:
                String str = this.f10225b;
                StringBuilder sb2 = new StringBuilder(String.valueOf(str).length() + 7);
                sb2.append("{");
                sb2.append(str);
                sb2.append("}");
                sb2.append(this.f10226c);
                return sb2.toString();
            default:
                return super.toString();
        }
    }

    public j0(boolean z2, String str) {
        this.f10226c = z2;
        this.f10225b = str;
    }
}
