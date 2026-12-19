package androidx.recyclerview.widget;

import android.content.Context;
import android.graphics.Rect;
import android.util.AttributeSet;
import android.view.ViewGroup;

/* JADX INFO: loaded from: classes.dex */
public class y1 extends ViewGroup.MarginLayoutParams {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public t2 f3552e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Rect f3553h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f3554i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f3555j;

    public y1(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f3553h = new Rect();
        this.f3554i = true;
        this.f3555j = false;
    }

    public final int a() {
        return this.f3552e.getLayoutPosition();
    }

    public final boolean b() {
        return this.f3552e.isUpdated();
    }

    public final boolean c() {
        return this.f3552e.isRemoved();
    }

    public y1(int i6, int i10) {
        super(i6, i10);
        this.f3553h = new Rect();
        this.f3554i = true;
        this.f3555j = false;
    }

    public y1(ViewGroup.MarginLayoutParams marginLayoutParams) {
        super(marginLayoutParams);
        this.f3553h = new Rect();
        this.f3554i = true;
        this.f3555j = false;
    }

    public y1(ViewGroup.LayoutParams layoutParams) {
        super(layoutParams);
        this.f3553h = new Rect();
        this.f3554i = true;
        this.f3555j = false;
    }

    public y1(y1 y1Var) {
        super((ViewGroup.LayoutParams) y1Var);
        this.f3553h = new Rect();
        this.f3554i = true;
        this.f3555j = false;
    }
}
