package sh;

/* JADX INFO: loaded from: classes2.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f22558a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f22559b;

    public d(int i6) {
        this.f22558a = i6;
        if (i6 != 1) {
            this.f22559b = false;
        }
    }

    public final void a(boolean z2) {
        this.f22559b = z2;
    }

    public final String toString() {
        switch (this.f22558a) {
            case 0:
                return "CommandParam{mDexMode=" + this.f22559b + '}';
            default:
                return super.toString();
        }
    }
}
