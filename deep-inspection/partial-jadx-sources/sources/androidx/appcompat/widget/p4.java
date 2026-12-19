package androidx.appcompat.widget;

import android.content.Context;
import android.util.AttributeSet;
import android.view.ViewGroup;

/* JADX INFO: loaded from: classes.dex */
public final class p4 extends f.a {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f1228b;

    public p4(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f1228b = 0;
    }

    public p4() {
        this.f1228b = 0;
        this.f9918a = 8388627;
    }

    public p4(p4 p4Var) {
        super((f.a) p4Var);
        this.f1228b = 0;
        this.f1228b = p4Var.f1228b;
    }

    public p4(f.a aVar) {
        super(aVar);
        this.f1228b = 0;
    }

    public p4(ViewGroup.MarginLayoutParams marginLayoutParams) {
        super(marginLayoutParams);
        this.f1228b = 0;
        ((ViewGroup.MarginLayoutParams) this).leftMargin = marginLayoutParams.leftMargin;
        ((ViewGroup.MarginLayoutParams) this).topMargin = marginLayoutParams.topMargin;
        ((ViewGroup.MarginLayoutParams) this).rightMargin = marginLayoutParams.rightMargin;
        ((ViewGroup.MarginLayoutParams) this).bottomMargin = marginLayoutParams.bottomMargin;
    }

    public p4(ViewGroup.LayoutParams layoutParams) {
        super(layoutParams);
        this.f1228b = 0;
    }
}
