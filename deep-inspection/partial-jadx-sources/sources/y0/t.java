package y0;

import android.util.Log;
import android.view.View;
import android.view.ViewParent;

/* JADX INFO: loaded from: classes.dex */
public final class t {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public ViewParent f25888a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public ViewParent f25889b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final View f25890c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f25891d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int[] f25892e;

    public t(View view) {
        this.f25890c = view;
    }

    public final boolean a(float f10, float f11, boolean z2) {
        ViewParent viewParentF;
        if (!this.f25891d || (viewParentF = f(0)) == null) {
            return false;
        }
        try {
            return f1.a(viewParentF, this.f25890c, f10, f11, z2);
        } catch (AbstractMethodError e3) {
            Log.e("ViewParentCompat", "ViewParent " + viewParentF + " does not implement interface method onNestedFling", e3);
            return false;
        }
    }

    public final boolean b(float f10, float f11) {
        ViewParent viewParentF;
        if (!this.f25891d || (viewParentF = f(0)) == null) {
            return false;
        }
        try {
            return f1.b(viewParentF, this.f25890c, f10, f11);
        } catch (AbstractMethodError e3) {
            Log.e("ViewParentCompat", "ViewParent " + viewParentF + " does not implement interface method onNestedPreFling", e3);
            return false;
        }
    }

    public final boolean c(int i6, int i10, int[] iArr, int[] iArr2, int i11) {
        ViewParent viewParentF;
        int i12;
        int i13;
        int[] iArr3;
        if (!this.f25891d || (viewParentF = f(i11)) == null) {
            return false;
        }
        if (i6 == 0 && i10 == 0) {
            if (iArr2 == null) {
                return false;
            }
            iArr2[0] = 0;
            iArr2[1] = 0;
            return false;
        }
        View view = this.f25890c;
        if (iArr2 != null) {
            view.getLocationInWindow(iArr2);
            int i14 = iArr2[0];
            i13 = iArr2[1];
            i12 = i14;
        } else {
            i12 = 0;
            i13 = 0;
        }
        if (iArr == null) {
            if (this.f25892e == null) {
                this.f25892e = new int[2];
            }
            iArr3 = this.f25892e;
        } else {
            iArr3 = iArr;
        }
        iArr3[0] = 0;
        iArr3[1] = 0;
        View view2 = this.f25890c;
        if (viewParentF instanceof u) {
            ((u) viewParentF).g(view2, i6, i10, iArr3, i11);
        } else if (i11 == 0) {
            try {
                f1.c(viewParentF, view2, i6, i10, iArr3);
            } catch (AbstractMethodError e3) {
                Log.e("ViewParentCompat", "ViewParent " + viewParentF + " does not implement interface method onNestedPreScroll", e3);
            }
        }
        if (iArr2 != null) {
            view.getLocationInWindow(iArr2);
            iArr2[0] = iArr2[0] - i12;
            iArr2[1] = iArr2[1] - i13;
        }
        return (iArr3[0] == 0 && iArr3[1] == 0) ? false : true;
    }

    public final void d(int i6, int i10, int i11, int i12, int[] iArr, int i13, int[] iArr2) {
        e(i6, i10, i11, i12, iArr, i13, iArr2);
    }

    public final boolean e(int i6, int i10, int i11, int i12, int[] iArr, int i13, int[] iArr2) {
        ViewParent viewParentF;
        int i14;
        int i15;
        int[] iArr3;
        if (!this.f25891d || (viewParentF = f(i13)) == null) {
            return false;
        }
        if (i6 == 0 && i10 == 0 && i11 == 0 && i12 == 0) {
            if (iArr != null) {
                iArr[0] = 0;
                iArr[1] = 0;
            }
            return false;
        }
        View view = this.f25890c;
        if (iArr != null) {
            view.getLocationInWindow(iArr);
            i14 = iArr[0];
            i15 = iArr[1];
        } else {
            i14 = 0;
            i15 = 0;
        }
        if (iArr2 == null) {
            if (this.f25892e == null) {
                this.f25892e = new int[2];
            }
            int[] iArr4 = this.f25892e;
            iArr4[0] = 0;
            iArr4[1] = 0;
            iArr3 = iArr4;
        } else {
            iArr3 = iArr2;
        }
        View view2 = this.f25890c;
        if (viewParentF instanceof v) {
            ((v) viewParentF).c(view2, i6, i10, i11, i12, i13, iArr3);
        } else {
            iArr3[0] = iArr3[0] + i11;
            iArr3[1] = iArr3[1] + i12;
            if (viewParentF instanceof u) {
                ((u) viewParentF).d(view2, i6, i10, i11, i12, i13);
            } else if (i13 == 0) {
                try {
                    f1.d(viewParentF, view2, i6, i10, i11, i12);
                } catch (AbstractMethodError e3) {
                    Log.e("ViewParentCompat", "ViewParent " + viewParentF + " does not implement interface method onNestedScroll", e3);
                }
            }
        }
        if (iArr != null) {
            view.getLocationInWindow(iArr);
            iArr[0] = iArr[0] - i14;
            iArr[1] = iArr[1] - i15;
        }
        return true;
    }

    public final ViewParent f(int i6) {
        if (i6 == 0) {
            return this.f25888a;
        }
        if (i6 != 1) {
            return null;
        }
        return this.f25889b;
    }

    public final boolean g(int i6) {
        return f(i6) != null;
    }

    public final boolean h(int i6, int i10) {
        boolean zF;
        if (g(i10)) {
            return true;
        }
        if (this.f25891d) {
            View view = this.f25890c;
            View view2 = view;
            for (ViewParent parent = view.getParent(); parent != null; parent = parent.getParent()) {
                boolean z2 = parent instanceof u;
                if (z2) {
                    zF = ((u) parent).e(view2, view, i6, i10);
                } else if (i10 == 0) {
                    try {
                        zF = f1.f(parent, view2, view, i6);
                    } catch (AbstractMethodError e3) {
                        Log.e("ViewParentCompat", "ViewParent " + parent + " does not implement interface method onStartNestedScroll", e3);
                        zF = false;
                    }
                } else {
                    zF = false;
                }
                if (zF) {
                    if (i10 == 0) {
                        this.f25888a = parent;
                    } else if (i10 == 1) {
                        this.f25889b = parent;
                    }
                    if (z2) {
                        ((u) parent).f(view2, view, i6, i10);
                    } else if (i10 == 0) {
                        try {
                            f1.e(parent, view2, view, i6);
                        } catch (AbstractMethodError e10) {
                            Log.e("ViewParentCompat", "ViewParent " + parent + " does not implement interface method onNestedScrollAccepted", e10);
                        }
                    }
                    return true;
                }
                if (parent instanceof View) {
                    view2 = parent;
                }
            }
        }
        return false;
    }

    public final void i(int i6) {
        ViewParent viewParentF = f(i6);
        if (viewParentF != null) {
            boolean z2 = viewParentF instanceof u;
            View view = this.f25890c;
            if (z2) {
                ((u) viewParentF).b(i6, view);
            } else if (i6 == 0) {
                try {
                    f1.g(viewParentF, view);
                } catch (AbstractMethodError e3) {
                    Log.e("ViewParentCompat", "ViewParent " + viewParentF + " does not implement interface method onStopNestedScroll", e3);
                }
            }
            if (i6 == 0) {
                this.f25888a = null;
            } else {
                if (i6 != 1) {
                    return;
                }
                this.f25889b = null;
            }
        }
    }
}
