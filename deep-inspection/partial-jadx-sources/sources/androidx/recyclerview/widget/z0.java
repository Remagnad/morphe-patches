package androidx.recyclerview.widget;

import android.graphics.Rect;
import android.view.View;
import android.view.ViewGroup;

/* JADX INFO: loaded from: classes.dex */
public final class z0 extends a1 {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ int f3559d;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ z0(x1 x1Var, int i6) {
        super(x1Var);
        this.f3559d = i6;
    }

    @Override // androidx.recyclerview.widget.a1
    public final int d(View view) {
        int iY;
        int i6;
        int i10 = this.f3559d;
        x1 x1Var = this.f3105a;
        switch (i10) {
            case 0:
                y1 y1Var = (y1) view.getLayoutParams();
                x1Var.getClass();
                iY = x1.M(view) + view.getRight();
                i6 = ((ViewGroup.MarginLayoutParams) y1Var).rightMargin;
                break;
            default:
                y1 y1Var2 = (y1) view.getLayoutParams();
                x1Var.getClass();
                iY = x1.y(view) + view.getBottom();
                i6 = ((ViewGroup.MarginLayoutParams) y1Var2).bottomMargin;
                break;
        }
        return iY + i6;
    }

    @Override // androidx.recyclerview.widget.a1
    public final int e(View view) {
        int measuredHeight;
        int i6;
        int i10 = this.f3559d;
        x1 x1Var = this.f3105a;
        switch (i10) {
            case 0:
                y1 y1Var = (y1) view.getLayoutParams();
                x1Var.getClass();
                Rect rect = ((y1) view.getLayoutParams()).f3553h;
                measuredHeight = view.getMeasuredWidth() + rect.left + rect.right + ((ViewGroup.MarginLayoutParams) y1Var).leftMargin;
                i6 = ((ViewGroup.MarginLayoutParams) y1Var).rightMargin;
                break;
            default:
                y1 y1Var2 = (y1) view.getLayoutParams();
                x1Var.getClass();
                Rect rect2 = ((y1) view.getLayoutParams()).f3553h;
                measuredHeight = view.getMeasuredHeight() + rect2.top + rect2.bottom + ((ViewGroup.MarginLayoutParams) y1Var2).topMargin;
                i6 = ((ViewGroup.MarginLayoutParams) y1Var2).bottomMargin;
                break;
        }
        return measuredHeight + i6;
    }

    @Override // androidx.recyclerview.widget.a1
    public final int f(View view) {
        int top;
        int i6;
        int i10 = this.f3559d;
        x1 x1Var = this.f3105a;
        switch (i10) {
            case 0:
                y1 y1Var = (y1) view.getLayoutParams();
                x1Var.getClass();
                top = view.getLeft() - x1.F(view);
                i6 = ((ViewGroup.MarginLayoutParams) y1Var).leftMargin;
                break;
            default:
                y1 y1Var2 = (y1) view.getLayoutParams();
                x1Var.getClass();
                top = view.getTop() - x1.O(view);
                i6 = ((ViewGroup.MarginLayoutParams) y1Var2).topMargin;
                break;
        }
        return top - i6;
    }

    @Override // androidx.recyclerview.widget.a1
    public final int g() {
        int i6 = this.f3559d;
        x1 x1Var = this.f3105a;
        switch (i6) {
            case 0:
                return x1Var.f3516t;
            default:
                return x1Var.f3517u;
        }
    }

    @Override // androidx.recyclerview.widget.a1
    public final int h() {
        int i6;
        int iG;
        int i10 = this.f3559d;
        x1 x1Var = this.f3105a;
        switch (i10) {
            case 0:
                i6 = x1Var.f3516t;
                iG = x1Var.I();
                break;
            default:
                i6 = x1Var.f3517u;
                iG = x1Var.G();
                break;
        }
        return i6 - iG;
    }

    @Override // androidx.recyclerview.widget.a1
    public final int i() {
        int i6 = this.f3559d;
        x1 x1Var = this.f3105a;
        switch (i6) {
            case 0:
                return x1Var.f3514r;
            default:
                return x1Var.f3515s;
        }
    }

    @Override // androidx.recyclerview.widget.a1
    public final int j() {
        int i6 = this.f3559d;
        x1 x1Var = this.f3105a;
        switch (i6) {
            case 0:
                return x1Var.H();
            default:
                return x1Var.J();
        }
    }

    @Override // androidx.recyclerview.widget.a1
    public final int k() {
        int iJ;
        int iG;
        int i6 = this.f3559d;
        x1 x1Var = this.f3105a;
        switch (i6) {
            case 0:
                iJ = x1Var.f3516t - x1Var.H();
                iG = x1Var.I();
                break;
            default:
                iJ = x1Var.f3517u - x1Var.J();
                iG = x1Var.G();
                break;
        }
        return iJ - iG;
    }

    @Override // androidx.recyclerview.widget.a1
    public final int m(View view) {
        int i6 = this.f3559d;
        Rect rect = this.f3107c;
        x1 x1Var = this.f3105a;
        switch (i6) {
            case 0:
                x1Var.P(view, rect);
                return rect.right;
            default:
                x1Var.P(view, rect);
                return rect.bottom;
        }
    }

    @Override // androidx.recyclerview.widget.a1
    public final int n(View view) {
        int i6 = this.f3559d;
        Rect rect = this.f3107c;
        x1 x1Var = this.f3105a;
        switch (i6) {
            case 0:
                x1Var.P(view, rect);
                return rect.left;
            default:
                x1Var.P(view, rect);
                return rect.top;
        }
    }

    @Override // androidx.recyclerview.widget.a1
    public final void o(int i6) {
        int i10 = this.f3559d;
        x1 x1Var = this.f3105a;
        switch (i10) {
            case 0:
                x1Var.T(i6);
                break;
            default:
                x1Var.U(i6);
                break;
        }
    }

    public final int p(View view) {
        int measuredWidth;
        int i6;
        int i10 = this.f3559d;
        x1 x1Var = this.f3105a;
        switch (i10) {
            case 0:
                y1 y1Var = (y1) view.getLayoutParams();
                x1Var.getClass();
                Rect rect = ((y1) view.getLayoutParams()).f3553h;
                measuredWidth = view.getMeasuredHeight() + rect.top + rect.bottom + ((ViewGroup.MarginLayoutParams) y1Var).topMargin;
                i6 = ((ViewGroup.MarginLayoutParams) y1Var).bottomMargin;
                break;
            default:
                y1 y1Var2 = (y1) view.getLayoutParams();
                x1Var.getClass();
                Rect rect2 = ((y1) view.getLayoutParams()).f3553h;
                measuredWidth = view.getMeasuredWidth() + rect2.left + rect2.right + ((ViewGroup.MarginLayoutParams) y1Var2).leftMargin;
                i6 = ((ViewGroup.MarginLayoutParams) y1Var2).rightMargin;
                break;
        }
        return measuredWidth + i6;
    }

    public final int q() {
        int i6 = this.f3559d;
        x1 x1Var = this.f3105a;
        switch (i6) {
            case 0:
                return x1Var.I();
            default:
                return x1Var.G();
        }
    }
}
