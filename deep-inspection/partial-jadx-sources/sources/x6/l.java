package x6;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowInsets;
import android.widget.FrameLayout;
import com.sec.android.app.launcher.R;
import java.util.WeakHashMap;
import y0.k0;
import y0.o0;
import y0.q0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public abstract class l extends FrameLayout {

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public static final k f25184r = new k();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public m f25185e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final w6.k f25186h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f25187i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final float f25188j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final float f25189k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final int f25190l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final int f25191m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public ColorStateList f25192n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public PorterDuff.Mode f25193o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public Rect f25194p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f25195q;

    public l(Context context, AttributeSet attributeSet) {
        Drawable drawable;
        super(k9.a.x0(context, attributeSet, 0, 0), attributeSet);
        Context context2 = getContext();
        TypedArray typedArrayObtainStyledAttributes = context2.obtainStyledAttributes(attributeSet, d6.a.D);
        if (typedArrayObtainStyledAttributes.hasValue(6)) {
            float dimensionPixelSize = typedArrayObtainStyledAttributes.getDimensionPixelSize(6, 0);
            WeakHashMap weakHashMap = y0.f25901a;
            q0.s(this, dimensionPixelSize);
        }
        this.f25187i = typedArrayObtainStyledAttributes.getInt(2, 1);
        if (typedArrayObtainStyledAttributes.hasValue(8) || typedArrayObtainStyledAttributes.hasValue(9)) {
            this.f25186h = new w6.k(w6.k.b(context2, attributeSet, 0, 0));
        }
        this.f25188j = typedArrayObtainStyledAttributes.getFloat(3, 1.0f);
        setBackgroundTintList(k9.a.E(context2, typedArrayObtainStyledAttributes, 4));
        setBackgroundTintMode(k9.a.k0(typedArrayObtainStyledAttributes.getInt(5, -1), PorterDuff.Mode.SRC_IN));
        this.f25189k = typedArrayObtainStyledAttributes.getFloat(1, 1.0f);
        this.f25190l = typedArrayObtainStyledAttributes.getDimensionPixelSize(0, -1);
        this.f25191m = typedArrayObtainStyledAttributes.getDimensionPixelSize(7, -1);
        typedArrayObtainStyledAttributes.recycle();
        setOnTouchListener(f25184r);
        setFocusable(true);
        if (getBackground() == null) {
            int iC0 = k9.a.c0(getBackgroundOverlayColorAlpha(), k9.a.C(R.attr.colorSurface, this), k9.a.C(R.attr.colorOnSurface, this));
            w6.k kVar = this.f25186h;
            if (kVar != null) {
                Handler handler = m.f25196q;
                w6.h hVar = new w6.h(kVar);
                hVar.k(ColorStateList.valueOf(iC0));
                drawable = hVar;
            } else {
                Resources resources = getResources();
                Handler handler2 = m.f25196q;
                float dimension = resources.getDimension(R.dimen.mtrl_snackbar_background_corner_radius);
                GradientDrawable gradientDrawable = new GradientDrawable();
                gradientDrawable.setShape(0);
                gradientDrawable.setCornerRadius(dimension);
                gradientDrawable.setColor(iC0);
                drawable = gradientDrawable;
            }
            ColorStateList colorStateList = this.f25192n;
            if (colorStateList != null) {
                s0.b.h(drawable, colorStateList);
            }
            WeakHashMap weakHashMap2 = y0.f25901a;
            k0.q(this, drawable);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setBaseTransientBottomBar(m mVar) {
        this.f25185e = mVar;
    }

    public float getActionTextColorAlpha() {
        return this.f25189k;
    }

    public int getAnimationMode() {
        return this.f25187i;
    }

    public float getBackgroundOverlayColorAlpha() {
        return this.f25188j;
    }

    public int getMaxInlineActionWidth() {
        return this.f25191m;
    }

    public int getMaxWidth() {
        return this.f25190l;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onAttachedToWindow() {
        WindowInsets rootWindowInsets;
        super.onAttachedToWindow();
        m mVar = this.f25185e;
        if (mVar != null && (rootWindowInsets = mVar.f25201c.getRootWindowInsets()) != null) {
            mVar.f25209k = rootWindowInsets.getMandatorySystemGestureInsets().bottom;
            mVar.f();
        }
        WeakHashMap weakHashMap = y0.f25901a;
        o0.c(this);
    }

    /* JADX WARN: Code duplicated, block: B:19:0x002f  */
    /* JADX WARN: Code duplicated, block: B:21:0x0032  */
    @Override // android.view.ViewGroup, android.view.View
    public final void onDetachedFromWindow() {
        int i6;
        boolean z2;
        boolean z3;
        super.onDetachedFromWindow();
        m mVar = this.f25185e;
        if (mVar != null) {
            r rVarB = r.b();
            h hVar = mVar.f25214p;
            synchronized (rVarB.f25223a) {
                try {
                    i6 = 1;
                    if (!rVarB.c(hVar)) {
                        q qVar = rVarB.f25226d;
                        if (qVar == null) {
                            z3 = false;
                        } else {
                            if (hVar != null && qVar.f25219a.get() == hVar) {
                                z3 = true;
                            } else {
                                z3 = false;
                            }
                        }
                        z2 = z3;
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
            if (z2) {
                m.f25196q.post(new g(mVar, i6));
            }
        }
    }

    @Override // android.widget.FrameLayout, android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z2, int i6, int i10, int i11, int i12) {
        super.onLayout(z2, i6, i10, i11, i12);
        m mVar = this.f25185e;
        if (mVar == null || !mVar.f25211m) {
            return;
        }
        mVar.e();
        mVar.f25211m = false;
    }

    @Override // android.widget.FrameLayout, android.view.View
    public void onMeasure(int i6, int i10) {
        super.onMeasure(i6, i10);
        super.onMeasure(i6, i10);
    }

    public void setAnimationMode(int i6) {
        this.f25187i = i6;
    }

    @Override // android.view.View
    public void setBackground(Drawable drawable) {
        setBackgroundDrawable(drawable);
    }

    @Override // android.view.View
    public void setBackgroundDrawable(Drawable drawable) {
        if (drawable != null && this.f25192n != null) {
            drawable = drawable.mutate();
            s0.b.h(drawable, this.f25192n);
            s0.b.i(drawable, this.f25193o);
        }
        super.setBackgroundDrawable(drawable);
    }

    @Override // android.view.View
    public void setBackgroundTintList(ColorStateList colorStateList) {
        this.f25192n = colorStateList;
        if (getBackground() != null) {
            Drawable drawableMutate = getBackground().mutate();
            s0.b.h(drawableMutate, colorStateList);
            s0.b.i(drawableMutate, this.f25193o);
            if (drawableMutate != getBackground()) {
                super.setBackgroundDrawable(drawableMutate);
            }
        }
    }

    @Override // android.view.View
    public void setBackgroundTintMode(PorterDuff.Mode mode) {
        this.f25193o = mode;
        if (getBackground() != null) {
            Drawable drawableMutate = getBackground().mutate();
            s0.b.i(drawableMutate, mode);
            if (drawableMutate != getBackground()) {
                super.setBackgroundDrawable(drawableMutate);
            }
        }
    }

    @Override // android.view.View
    public void setLayoutParams(ViewGroup.LayoutParams layoutParams) {
        super.setLayoutParams(layoutParams);
        if (this.f25195q || !(layoutParams instanceof ViewGroup.MarginLayoutParams)) {
            return;
        }
        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) layoutParams;
        this.f25194p = new Rect(marginLayoutParams.leftMargin, marginLayoutParams.topMargin, marginLayoutParams.rightMargin, marginLayoutParams.bottomMargin);
        m mVar = this.f25185e;
        if (mVar != null) {
            Handler handler = m.f25196q;
            mVar.f();
        }
    }

    @Override // android.view.View
    public void setOnClickListener(View.OnClickListener onClickListener) {
        setOnTouchListener(onClickListener != null ? null : f25184r);
        super.setOnClickListener(onClickListener);
    }
}
