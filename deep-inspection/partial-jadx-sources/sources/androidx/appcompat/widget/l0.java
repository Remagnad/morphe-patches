package androidx.appcompat.widget;

import android.content.Context;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.ViewTreeObserver;
import android.widget.ListAdapter;
import android.widget.SpinnerAdapter;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class l0 extends y1 implements n0 {
    public CharSequence H;
    public ListAdapter I;
    public int J;
    public final /* synthetic */ AppCompatSpinner K;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l0(AppCompatSpinner appCompatSpinner, Context context, AttributeSet attributeSet) {
        super(context, attributeSet, R.attr.spinnerStyle, 0);
        this.K = appCompatSpinner;
        new Rect();
        appCompatSpinner.getClass();
        this.f1370p = 0;
        this.f1373s = appCompatSpinner;
        this.C = true;
        this.D.setFocusable(true);
        this.f1374t = new f.i(1, this, appCompatSpinner);
    }

    @Override // androidx.appcompat.widget.n0
    public final CharSequence d() {
        return this.H;
    }

    @Override // androidx.appcompat.widget.n0
    public final void e(CharSequence charSequence) {
        this.H = charSequence;
    }

    @Override // androidx.appcompat.widget.n0
    public final void i(int i6) {
        this.J = i6;
    }

    @Override // androidx.appcompat.widget.n0
    public final void j(int i6, int i10) {
        boolean zA = a();
        r();
        b0 b0Var = this.D;
        b0Var.setInputMethodMode(2);
        q();
        l1 l1Var = this.f1363i;
        g0.d(l1Var, i6);
        g0.c(l1Var, i10);
        if (zA) {
            return;
        }
        l1Var.setChoiceMode(1);
        AppCompatSpinner appCompatSpinner = this.K;
        int selectedItemPosition = appCompatSpinner.getSelectedItemPosition();
        l1 l1Var2 = this.f1363i;
        if (a() && l1Var2 != null) {
            l1Var2.setListSelectionHidden(false);
            l1Var2.setSelection(selectedItemPosition);
            if (l1Var2.getChoiceMode() != 0) {
                l1Var2.setItemChecked(selectedItemPosition, true);
            }
        }
        ViewTreeObserver viewTreeObserver = appCompatSpinner.getViewTreeObserver();
        if (viewTreeObserver != null) {
            k.e eVar = new k.e(3, this);
            viewTreeObserver.addOnGlobalLayoutListener(eVar);
            b0Var.setOnDismissListener(new k0(this, eVar));
        }
    }

    @Override // androidx.appcompat.widget.y1, androidx.appcompat.widget.n0
    public final void n(ListAdapter listAdapter) {
        super.n(listAdapter);
        this.I = listAdapter;
    }

    public final void r() {
        int i6;
        Drawable background = getBackground();
        AppCompatSpinner appCompatSpinner = this.K;
        if (background != null) {
            background.getPadding(appCompatSpinner.f805o);
            i6 = y4.a(appCompatSpinner) ? appCompatSpinner.f805o.right : -appCompatSpinner.f805o.left;
        } else {
            Rect rect = appCompatSpinner.f805o;
            rect.right = 0;
            rect.left = 0;
            i6 = 0;
        }
        int paddingLeft = appCompatSpinner.getPaddingLeft();
        int paddingRight = appCompatSpinner.getPaddingRight();
        int width = appCompatSpinner.getWidth();
        int i10 = appCompatSpinner.f803m;
        if (i10 == -2) {
            int iA = appCompatSpinner.a((SpinnerAdapter) this.I, getBackground());
            int i11 = appCompatSpinner.getContext().getResources().getDisplayMetrics().widthPixels;
            Rect rect2 = appCompatSpinner.f805o;
            int i12 = (i11 - rect2.left) - rect2.right;
            if (iA > i12) {
                iA = i12;
            }
            p(Math.max(iA + 4, (width - paddingLeft) - paddingRight));
        } else if (i10 == -1) {
            p((width - paddingLeft) - paddingRight);
        } else {
            p(i10);
        }
        int i13 = appCompatSpinner.f804n;
        if (i13 == 0) {
            i13 = this.J;
        }
        this.f1366l = y4.a(appCompatSpinner) ? (((i6 + width) - paddingRight) - this.f1365k) - i13 : i6 + paddingLeft + i13;
    }
}
