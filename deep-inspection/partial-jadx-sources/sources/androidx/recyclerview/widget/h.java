package androidx.recyclerview.widget;

/* JADX INFO: loaded from: classes.dex */
public final class h implements x0 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final x0 f3236e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f3237h = 0;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f3238i = -1;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f3239j = -1;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Object f3240k = null;

    public h(x0 x0Var) {
        this.f3236e = x0Var;
    }

    public final void a() {
        int i6 = this.f3237h;
        if (i6 == 0) {
            return;
        }
        x0 x0Var = this.f3236e;
        if (i6 == 1) {
            x0Var.i(this.f3238i, this.f3239j);
        } else if (i6 == 2) {
            x0Var.n(this.f3238i, this.f3239j);
        } else if (i6 == 3) {
            x0Var.p(this.f3238i, this.f3239j, this.f3240k);
        }
        this.f3240k = null;
        this.f3237h = 0;
    }

    @Override // androidx.recyclerview.widget.x0
    public final void c(int i6, int i10) {
        a();
        this.f3236e.c(i6, i10);
    }

    @Override // androidx.recyclerview.widget.x0
    public final void i(int i6, int i10) {
        int i11;
        if (this.f3237h == 1 && i6 >= (i11 = this.f3238i)) {
            int i12 = this.f3239j;
            if (i6 <= i11 + i12) {
                this.f3239j = i12 + i10;
                this.f3238i = Math.min(i6, i11);
                return;
            }
        }
        a();
        this.f3238i = i6;
        this.f3239j = i10;
        this.f3237h = 1;
    }

    @Override // androidx.recyclerview.widget.x0
    public final void n(int i6, int i10) {
        int i11;
        if (this.f3237h == 2 && (i11 = this.f3238i) >= i6 && i11 <= i6 + i10) {
            this.f3239j += i10;
            this.f3238i = i6;
        } else {
            a();
            this.f3238i = i6;
            this.f3239j = i10;
            this.f3237h = 2;
        }
    }

    @Override // androidx.recyclerview.widget.x0
    public final void p(int i6, int i10, Object obj) {
        int i11;
        if (this.f3237h == 3) {
            int i12 = this.f3238i;
            int i13 = this.f3239j;
            if (i6 <= i12 + i13 && (i11 = i6 + i10) >= i12 && this.f3240k == obj) {
                this.f3238i = Math.min(i6, i12);
                this.f3239j = Math.max(i13 + i12, i11) - this.f3238i;
                return;
            }
        }
        a();
        this.f3238i = i6;
        this.f3239j = i10;
        this.f3240k = obj;
        this.f3237h = 3;
    }
}
