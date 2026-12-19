package q6;

import android.animation.Animator;
import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.animation.TimeInterpolator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Matrix;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.InsetDrawable;
import android.graphics.drawable.LayerDrawable;
import android.util.Property;
import android.util.TypedValue;
import android.view.View;
import android.view.animation.AnimationUtils;
import android.view.animation.PathInterpolator;
import com.google.android.material.floatingactionbutton.FloatingActionButton;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import w6.v;
import w8.h0;
import xn.s;

/* JADX INFO: loaded from: classes.dex */
public abstract class j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public w6.k f20673a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public w6.h f20674b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Drawable f20675c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public a f20676d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public LayerDrawable f20677e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f20678f;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public float f20680h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public float f20681i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public float f20682j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f20683k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Animator f20684l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public e6.c f20685m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public e6.c f20686n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public float f20687o;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f20689q;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final FloatingActionButton f20691s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final j4.c f20692t;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public k0.g f20696y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public static final o1.a f20672z = e6.a.f9221c;
    public static final int A = R.attr.motionDurationLong2;
    public static final int B = R.attr.motionEasingEmphasizedInterpolator;
    public static final int C = R.attr.motionDurationMedium1;
    public static final int D = R.attr.motionEasingEmphasizedAccelerateInterpolator;
    public static final int[] E = {android.R.attr.state_pressed, android.R.attr.state_enabled};
    public static final int[] F = {android.R.attr.state_hovered, android.R.attr.state_focused, android.R.attr.state_enabled};
    public static final int[] G = {android.R.attr.state_focused, android.R.attr.state_enabled};
    public static final int[] H = {android.R.attr.state_hovered, android.R.attr.state_enabled};
    public static final int[] I = {android.R.attr.state_enabled};
    public static final int[] J = new int[0];

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f20679g = true;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public float f20688p = 1.0f;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f20690r = 0;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final Rect f20693u = new Rect();

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final RectF f20694v = new RectF();
    public final RectF w = new RectF();

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final Matrix f20695x = new Matrix();

    public j(FloatingActionButton floatingActionButton, j4.c cVar) {
        int i6 = 1;
        this.f20691s = floatingActionButton;
        this.f20692t = cVar;
        h0 h0Var = new h0(11);
        l lVar = (l) this;
        h0Var.f(E, d(new h(lVar, 2)));
        h0Var.f(F, d(new h(lVar, i6)));
        h0Var.f(G, d(new h(lVar, i6)));
        h0Var.f(H, d(new h(lVar, i6)));
        h0Var.f(I, d(new h(lVar, 3)));
        h0Var.f(J, d(new h(lVar, 0)));
        this.f20687o = floatingActionButton.getRotation();
    }

    public static ValueAnimator d(h hVar) {
        ValueAnimator valueAnimator = new ValueAnimator();
        valueAnimator.setInterpolator(f20672z);
        valueAnimator.setDuration(100L);
        valueAnimator.addListener(hVar);
        valueAnimator.addUpdateListener(hVar);
        valueAnimator.setFloatValues(0.0f, 1.0f);
        return valueAnimator;
    }

    public final void a(Matrix matrix, float f10) {
        matrix.reset();
        Drawable drawable = this.f20691s.getDrawable();
        if (drawable == null || this.f20689q == 0) {
            return;
        }
        RectF rectF = this.f20694v;
        RectF rectF2 = this.w;
        rectF.set(0.0f, 0.0f, drawable.getIntrinsicWidth(), drawable.getIntrinsicHeight());
        int i6 = this.f20689q;
        rectF2.set(0.0f, 0.0f, i6, i6);
        matrix.setRectToRect(rectF, rectF2, Matrix.ScaleToFit.CENTER);
        int i10 = this.f20689q;
        matrix.postScale(f10, f10, i10 / 2.0f, i10 / 2.0f);
    }

    public final AnimatorSet b(e6.c cVar, float f10, float f11, float f12) {
        ArrayList arrayList = new ArrayList();
        Property property = View.ALPHA;
        float[] fArr = {f10};
        FloatingActionButton floatingActionButton = this.f20691s;
        ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(floatingActionButton, (Property<FloatingActionButton, Float>) property, fArr);
        cVar.d("opacity").a(objectAnimatorOfFloat);
        arrayList.add(objectAnimatorOfFloat);
        ObjectAnimator objectAnimatorOfFloat2 = ObjectAnimator.ofFloat(floatingActionButton, (Property<FloatingActionButton, Float>) View.SCALE_X, f11);
        cVar.d("scale").a(objectAnimatorOfFloat2);
        arrayList.add(objectAnimatorOfFloat2);
        ObjectAnimator objectAnimatorOfFloat3 = ObjectAnimator.ofFloat(floatingActionButton, (Property<FloatingActionButton, Float>) View.SCALE_Y, f11);
        cVar.d("scale").a(objectAnimatorOfFloat3);
        arrayList.add(objectAnimatorOfFloat3);
        Matrix matrix = this.f20695x;
        a(matrix, f12);
        ObjectAnimator objectAnimatorOfObject = ObjectAnimator.ofObject(floatingActionButton, new r3.b(), new f(this), new Matrix(matrix));
        cVar.d("iconScale").a(objectAnimatorOfObject);
        arrayList.add(objectAnimatorOfObject);
        AnimatorSet animatorSet = new AnimatorSet();
        k9.a.l0(animatorSet, arrayList);
        return animatorSet;
    }

    public final AnimatorSet c(float f10, float f11, float f12, int i6, int i10) {
        PathInterpolator pathInterpolatorC;
        AnimatorSet animatorSet = new AnimatorSet();
        ArrayList arrayList = new ArrayList();
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        FloatingActionButton floatingActionButton = this.f20691s;
        valueAnimatorOfFloat.addUpdateListener(new g(this, floatingActionButton.getAlpha(), f10, floatingActionButton.getScaleX(), f11, floatingActionButton.getScaleY(), this.f20688p, f12, new Matrix(this.f20695x)));
        arrayList.add(valueAnimatorOfFloat);
        k9.a.l0(animatorSet, arrayList);
        Context context = floatingActionButton.getContext();
        int integer = floatingActionButton.getContext().getResources().getInteger(R.integer.material_motion_duration_long_1);
        TypedValue typedValueA0 = s.a0(context, i6);
        if (typedValueA0 != null && typedValueA0.type == 16) {
            integer = typedValueA0.data;
        }
        animatorSet.setDuration(integer);
        Context context2 = floatingActionButton.getContext();
        TimeInterpolator timeInterpolatorLoadInterpolator = e6.a.f9220b;
        TypedValue typedValue = new TypedValue();
        if (context2.getTheme().resolveAttribute(i10, typedValue, true)) {
            if (typedValue.type != 3) {
                throw new IllegalArgumentException("Motion easing theme attribute must be an @interpolator resource for ?attr/motionEasing*Interpolator attributes or a string for ?attr/motionEasing* attributes.");
            }
            String strValueOf = String.valueOf(typedValue.string);
            if (t5.f.w(strValueOf, "cubic-bezier") || t5.f.w(strValueOf, "path")) {
                if (t5.f.w(strValueOf, "cubic-bezier")) {
                    String[] strArrSplit = strValueOf.substring(13, strValueOf.length() - 1).split(",");
                    if (strArrSplit.length != 4) {
                        throw new IllegalArgumentException("Motion easing theme attribute must have 4 control points if using bezier curve format; instead got: " + strArrSplit.length);
                    }
                    pathInterpolatorC = a1.a.b(t5.f.o(strArrSplit, 0), t5.f.o(strArrSplit, 1), t5.f.o(strArrSplit, 2), t5.f.o(strArrSplit, 3));
                } else {
                    if (!t5.f.w(strValueOf, "path")) {
                        throw new IllegalArgumentException("Invalid motion easing type: ".concat(strValueOf));
                    }
                    pathInterpolatorC = a1.a.c(tm.a.r(strValueOf.substring(5, strValueOf.length() - 1)));
                }
                timeInterpolatorLoadInterpolator = pathInterpolatorC;
            } else {
                timeInterpolatorLoadInterpolator = AnimationUtils.loadInterpolator(context2, typedValue.resourceId);
            }
        }
        animatorSet.setInterpolator(timeInterpolatorLoadInterpolator);
        return animatorSet;
    }

    public abstract float e();

    public void f(Rect rect) {
        int sizeDimension = this.f20678f ? (this.f20683k - this.f20691s.getSizeDimension()) / 2 : 0;
        float fE = this.f20679g ? e() + this.f20682j : 0.0f;
        int iMax = Math.max(sizeDimension, (int) Math.ceil(fE));
        int iMax2 = Math.max(sizeDimension, (int) Math.ceil(fE * 1.5f));
        rect.set(iMax, iMax2, iMax, iMax2);
    }

    public abstract void g(ColorStateList colorStateList, PorterDuff.Mode mode, ColorStateList colorStateList2, int i6);

    public abstract void h();

    public abstract void i();

    public abstract void j(int[] iArr);

    public abstract void k(float f10, float f11, float f12);

    public final void l() {
    }

    public void m(ColorStateList colorStateList) {
        Drawable drawable = this.f20675c;
        if (drawable != null) {
            s0.b.h(drawable, zn.a.V(colorStateList));
        }
    }

    public final void n(w6.k kVar) {
        this.f20673a = kVar;
        w6.h hVar = this.f20674b;
        if (hVar != null) {
            hVar.setShapeAppearanceModel(kVar);
        }
        Object obj = this.f20675c;
        if (obj instanceof v) {
            ((v) obj).setShapeAppearanceModel(kVar);
        }
        a aVar = this.f20676d;
        if (aVar != null) {
            aVar.f20638o = kVar;
            aVar.invalidateSelf();
        }
    }

    public abstract boolean o();

    public abstract void p();

    public final void q() {
        Rect rect = this.f20693u;
        f(rect);
        k9.a.l(this.f20677e, "Didn't initialize content background");
        boolean zO = o();
        j4.c cVar = this.f20692t;
        if (zO) {
            super/*android.view.View*/.setBackgroundDrawable(new InsetDrawable((Drawable) this.f20677e, rect.left, rect.top, rect.right, rect.bottom));
        } else {
            LayerDrawable layerDrawable = this.f20677e;
            if (layerDrawable != null) {
                super/*android.view.View*/.setBackgroundDrawable(layerDrawable);
            } else {
                cVar.getClass();
            }
        }
        int i6 = rect.left;
        int i10 = rect.top;
        int i11 = rect.right;
        int i12 = rect.bottom;
        ((FloatingActionButton) cVar.f14778h).f5213r.set(i6, i10, i11, i12);
        FloatingActionButton floatingActionButton = (FloatingActionButton) cVar.f14778h;
        int i13 = floatingActionButton.f5210o;
        floatingActionButton.setPadding(i6 + i13, i10 + i13, i11 + i13, i12 + i13);
    }
}
