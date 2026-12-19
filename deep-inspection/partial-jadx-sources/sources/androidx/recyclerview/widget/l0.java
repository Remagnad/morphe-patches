package androidx.recyclerview.widget;

import android.graphics.Canvas;
import android.view.View;
import com.sec.android.app.launcher.R;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public abstract class l0 {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final androidx.customview.widget.f f3288h = new androidx.customview.widget.f(1);

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final androidx.customview.widget.f f3289i = new androidx.customview.widget.f(2);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f3290e = -1;

    public void a(RecyclerView recyclerView, t2 t2Var) {
        View view = t2Var.itemView;
        Object tag = view.getTag(R.id.item_touch_helper_previous_elevation);
        if (tag instanceof Float) {
            float fFloatValue = ((Float) tag).floatValue();
            WeakHashMap weakHashMap = y0.y0.f25901a;
            y0.q0.s(view, fFloatValue);
        }
        view.setTag(R.id.item_touch_helper_previous_elevation, null);
        view.setTranslationX(0.0f);
        view.setTranslationY(0.0f);
    }

    public abstract int b(RecyclerView recyclerView, t2 t2Var);

    public float c(t2 t2Var) {
        return 0.5f;
    }

    public float d(float f10) {
        return f10;
    }

    public final int e(RecyclerView recyclerView, int i6, int i10, long j10) {
        if (this.f3290e == -1) {
            this.f3290e = recyclerView.getResources().getDimensionPixelSize(R.dimen.item_touch_helper_max_drag_scroll_per_frame);
        }
        int interpolation = (int) (f3288h.getInterpolation(j10 <= 2000 ? j10 / 2000.0f : 1.0f) * ((int) (f3289i.getInterpolation(Math.min(1.0f, (Math.abs(i10) * 1.0f) / i6)) * ((int) Math.signum(i10)) * this.f3290e)));
        if (interpolation == 0) {
            return i10 > 0 ? 1 : -1;
        }
        return interpolation;
    }

    public boolean f() {
        return true;
    }

    public void g(Canvas canvas, RecyclerView recyclerView, t2 t2Var, float f10, float f11, int i6, boolean z2) {
        View view = t2Var.itemView;
        if (z2 && view.getTag(R.id.item_touch_helper_previous_elevation) == null) {
            WeakHashMap weakHashMap = y0.y0.f25901a;
            Float fValueOf = Float.valueOf(y0.q0.i(view));
            int childCount = recyclerView.getChildCount();
            float f12 = 0.0f;
            for (int i10 = 0; i10 < childCount; i10++) {
                View childAt = recyclerView.getChildAt(i10);
                if (childAt != view) {
                    WeakHashMap weakHashMap2 = y0.y0.f25901a;
                    float fI = y0.q0.i(childAt);
                    if (fI > f12) {
                        f12 = fI;
                    }
                }
            }
            y0.q0.s(view, f12 + 1.0f);
            view.setTag(R.id.item_touch_helper_previous_elevation, fValueOf);
        }
        view.setTranslationX(f10);
        view.setTranslationY(f11);
    }

    public void h(Canvas canvas, RecyclerView recyclerView, t2 t2Var, float f10) {
        View view = t2Var.itemView;
    }

    public abstract void i(RecyclerView recyclerView, t2 t2Var, t2 t2Var2);

    public abstract void j(t2 t2Var, int i6);

    public abstract void k(t2 t2Var);
}
