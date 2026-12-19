package androidx.recyclerview.widget;

import android.view.View;
import android.view.ViewGroup;

/* JADX INFO: loaded from: classes.dex */
public final class v1 implements g3 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f3484a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ x1 f3485b;

    public /* synthetic */ v1(x1 x1Var, int i6) {
        this.f3484a = i6;
        this.f3485b = x1Var;
    }

    public final int a(View view) {
        int iY;
        int i6;
        int i10 = this.f3484a;
        x1 x1Var = this.f3485b;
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

    public final int b(View view) {
        int top;
        int i6;
        int i10 = this.f3484a;
        x1 x1Var = this.f3485b;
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

    public final int c() {
        int i6;
        int iG;
        int i10 = this.f3484a;
        x1 x1Var = this.f3485b;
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
}
