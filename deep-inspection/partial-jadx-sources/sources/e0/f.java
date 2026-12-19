package e0;

/* JADX INFO: loaded from: classes.dex */
public class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f9160a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object[] f9161b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f9162c;

    public f(int i6, int i10) {
        this.f9160a = i10;
        if (i10 != 1) {
            if (i6 <= 0) {
                throw new IllegalArgumentException("The max pool size must be > 0");
            }
            this.f9161b = new Object[i6];
        } else {
            if (i6 <= 0) {
                throw new IllegalArgumentException("The max pool size must be > 0");
            }
            this.f9161b = new Object[i6];
        }
    }

    public Object a() {
        int i6 = this.f9160a;
        Object[] objArr = this.f9161b;
        switch (i6) {
            case 0:
                int i10 = this.f9162c;
                if (i10 <= 0) {
                    return null;
                }
                int i11 = i10 - 1;
                Object obj = objArr[i11];
                objArr[i11] = null;
                this.f9162c = i11;
                return obj;
            default:
                int i12 = this.f9162c;
                if (i12 <= 0) {
                    return null;
                }
                int i13 = i12 - 1;
                Object obj2 = objArr[i13];
                objArr[i13] = null;
                this.f9162c = i13;
                return obj2;
        }
    }

    public boolean b(Object obj) {
        int i6;
        boolean z2;
        int i10 = this.f9160a;
        Object[] objArr = this.f9161b;
        switch (i10) {
            case 0:
                int i11 = this.f9162c;
                if (i11 >= objArr.length) {
                    return false;
                }
                objArr[i11] = obj;
                this.f9162c = i11 + 1;
                return true;
            default:
                int i12 = 0;
                while (true) {
                    i6 = this.f9162c;
                    if (i12 >= i6) {
                        z2 = false;
                    } else if (objArr[i12] == obj) {
                        z2 = true;
                    } else {
                        i12++;
                    }
                }
                if (z2) {
                    throw new IllegalStateException("Already in the pool!");
                }
                if (i6 >= objArr.length) {
                    return false;
                }
                objArr[i6] = obj;
                this.f9162c = i6 + 1;
                return true;
        }
    }
}
