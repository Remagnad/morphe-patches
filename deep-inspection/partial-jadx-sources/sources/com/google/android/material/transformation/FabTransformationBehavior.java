package com.google.android.material.transformation;

import android.animation.Animator;
import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.content.Context;
import android.graphics.Rect;
import android.graphics.RectF;
import android.support.v4.media.n;
import android.util.AttributeSet;
import android.util.Pair;
import android.util.Property;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.LinearInterpolator;
import com.google.android.material.floatingactionbutton.FloatingActionButton;
import com.sec.android.app.launcher.R;
import e6.a;
import e6.b;
import e6.c;
import e6.d;
import java.util.ArrayList;
import java.util.WeakHashMap;
import k0.f;
import y0.q0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
@Deprecated
public abstract class FabTransformationBehavior extends ExpandableTransformationBehavior {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Rect f5441c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final RectF f5442d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final RectF f5443e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int[] f5444f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public float f5445g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public float f5446h;

    public FabTransformationBehavior() {
        this.f5441c = new Rect();
        this.f5442d = new RectF();
        this.f5443e = new RectF();
        this.f5444f = new int[2];
    }

    public static Pair v(float f10, float f11, boolean z2, n nVar) {
        d dVarD;
        d dVarD2;
        if (f10 == 0.0f || f11 == 0.0f) {
            dVarD = ((c) nVar.f587h).d("translationXLinear");
            dVarD2 = ((c) nVar.f587h).d("translationYLinear");
        } else if ((!z2 || f11 >= 0.0f) && (z2 || f11 <= 0.0f)) {
            dVarD = ((c) nVar.f587h).d("translationXCurveDownwards");
            dVarD2 = ((c) nVar.f587h).d("translationYCurveDownwards");
        } else {
            dVarD = ((c) nVar.f587h).d("translationXCurveUpwards");
            dVarD2 = ((c) nVar.f587h).d("translationYCurveUpwards");
        }
        return new Pair(dVarD, dVarD2);
    }

    public static float y(n nVar, d dVar, float f10) {
        long j10 = dVar.f9227a;
        d dVarD = ((c) nVar.f587h).d("expansion");
        float interpolation = dVar.b().getInterpolation((((dVarD.f9227a + dVarD.f9228b) + 17) - j10) / dVar.f9228b);
        LinearInterpolator linearInterpolator = a.f9219a;
        return com.honeyspace.ui.common.parser.a.c(0.0f, f10, interpolation, f10);
    }

    public abstract n A(Context context, boolean z2);

    @Override // com.google.android.material.transformation.ExpandableBehavior, k0.c
    public final boolean c(View view, View view2) {
        int expandedComponentIdHint;
        if (view.getVisibility() != 8) {
            return (view2 instanceof FloatingActionButton) && ((expandedComponentIdHint = ((FloatingActionButton) view2).getExpandedComponentIdHint()) == 0 || expandedComponentIdHint == view.getId());
        }
        throw new IllegalStateException("This behavior cannot be attached to a GONE view. Set the view to INVISIBLE instead.");
    }

    @Override // k0.c
    public final void d(f fVar) {
        if (fVar.f16005h == 0) {
            fVar.f16005h = 80;
        }
    }

    @Override // com.google.android.material.transformation.ExpandableTransformationBehavior
    public final AnimatorSet u(View view, View view2, boolean z2, boolean z3) {
        ObjectAnimator objectAnimatorOfFloat;
        ObjectAnimator objectAnimatorOfFloat2;
        ObjectAnimator objectAnimatorOfFloat3;
        ObjectAnimator objectAnimatorOfFloat4;
        n nVarA = A(view2.getContext(), z2);
        if (z2) {
            this.f5445g = view.getTranslationX();
            this.f5446h = view.getTranslationY();
        }
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        WeakHashMap weakHashMap = y0.f25901a;
        float fI = q0.i(view2) - q0.i(view);
        if (z2) {
            if (!z3) {
                view2.setTranslationZ(-fI);
            }
            objectAnimatorOfFloat = ObjectAnimator.ofFloat(view2, (Property<View, Float>) View.TRANSLATION_Z, 0.0f);
        } else {
            objectAnimatorOfFloat = ObjectAnimator.ofFloat(view2, (Property<View, Float>) View.TRANSLATION_Z, -fI);
        }
        ((c) nVarA.f587h).d("elevation").a(objectAnimatorOfFloat);
        arrayList.add(objectAnimatorOfFloat);
        RectF rectF = this.f5442d;
        float fW = w(view, view2, (qh.a) nVarA.f588i);
        float fX = x(view, view2, (qh.a) nVarA.f588i);
        Pair pairV = v(fW, fX, z2, nVarA);
        d dVar = (d) pairV.first;
        d dVar2 = (d) pairV.second;
        if (z2) {
            if (!z3) {
                view2.setTranslationX(-fW);
                view2.setTranslationY(-fX);
            }
            ObjectAnimator objectAnimatorOfFloat5 = ObjectAnimator.ofFloat(view2, (Property<View, Float>) View.TRANSLATION_X, 0.0f);
            ObjectAnimator objectAnimatorOfFloat6 = ObjectAnimator.ofFloat(view2, (Property<View, Float>) View.TRANSLATION_Y, 0.0f);
            float fY = y(nVarA, dVar, -fW);
            float fY2 = y(nVarA, dVar2, -fX);
            Rect rect = this.f5441c;
            view2.getWindowVisibleDisplayFrame(rect);
            rectF.set(rect);
            RectF rectF2 = this.f5443e;
            z(view2, rectF2);
            rectF2.offset(fY, fY2);
            rectF2.intersect(rectF);
            rectF.set(rectF2);
            objectAnimatorOfFloat3 = objectAnimatorOfFloat6;
            objectAnimatorOfFloat2 = objectAnimatorOfFloat5;
        } else {
            objectAnimatorOfFloat2 = ObjectAnimator.ofFloat(view2, (Property<View, Float>) View.TRANSLATION_X, -fW);
            objectAnimatorOfFloat3 = ObjectAnimator.ofFloat(view2, (Property<View, Float>) View.TRANSLATION_Y, -fX);
        }
        dVar.a(objectAnimatorOfFloat2);
        dVar2.a(objectAnimatorOfFloat3);
        arrayList.add(objectAnimatorOfFloat2);
        arrayList.add(objectAnimatorOfFloat3);
        rectF.width();
        rectF.height();
        float fW2 = w(view, view2, (qh.a) nVarA.f588i);
        float fX2 = x(view, view2, (qh.a) nVarA.f588i);
        Pair pairV2 = v(fW2, fX2, z2, nVarA);
        d dVar3 = (d) pairV2.first;
        d dVar4 = (d) pairV2.second;
        Property property = View.TRANSLATION_X;
        float[] fArr = new float[1];
        if (!z2) {
            fW2 = this.f5445g;
        }
        fArr[0] = fW2;
        ObjectAnimator objectAnimatorOfFloat7 = ObjectAnimator.ofFloat(view, (Property<View, Float>) property, fArr);
        Property property2 = View.TRANSLATION_Y;
        float[] fArr2 = new float[1];
        if (!z2) {
            fX2 = this.f5446h;
        }
        fArr2[0] = fX2;
        ObjectAnimator objectAnimatorOfFloat8 = ObjectAnimator.ofFloat(view, (Property<View, Float>) property2, fArr2);
        dVar3.a(objectAnimatorOfFloat7);
        dVar4.a(objectAnimatorOfFloat8);
        arrayList.add(objectAnimatorOfFloat7);
        arrayList.add(objectAnimatorOfFloat8);
        boolean z9 = view2 instanceof ViewGroup;
        if (z9) {
            View viewFindViewById = view2.findViewById(R.id.mtrl_child_content_container);
            ViewGroup viewGroup = null;
            if (viewFindViewById != null) {
                if (viewFindViewById instanceof ViewGroup) {
                    viewGroup = (ViewGroup) viewFindViewById;
                }
            } else if (z9) {
                viewGroup = (ViewGroup) view2;
            }
            if (viewGroup != null) {
                if (z2) {
                    if (!z3) {
                        b.f9224a.set(viewGroup, Float.valueOf(0.0f));
                    }
                    objectAnimatorOfFloat4 = ObjectAnimator.ofFloat(viewGroup, b.f9224a, 1.0f);
                } else {
                    objectAnimatorOfFloat4 = ObjectAnimator.ofFloat(viewGroup, b.f9224a, 0.0f);
                }
                ((c) nVarA.f587h).d("contentFade").a(objectAnimatorOfFloat4);
                arrayList.add(objectAnimatorOfFloat4);
            }
        }
        AnimatorSet animatorSet = new AnimatorSet();
        k9.a.l0(animatorSet, arrayList);
        animatorSet.addListener(new q6.b(this, z2, view2, view));
        int size = arrayList2.size();
        for (int i6 = 0; i6 < size; i6++) {
            animatorSet.addListener((Animator.AnimatorListener) arrayList2.get(i6));
        }
        return animatorSet;
    }

    public final float w(View view, View view2, qh.a aVar) {
        RectF rectF = this.f5442d;
        RectF rectF2 = this.f5443e;
        z(view, rectF);
        rectF.offset(this.f5445g, this.f5446h);
        z(view2, rectF2);
        aVar.getClass();
        return (rectF2.centerX() - rectF.centerX()) + 0.0f;
    }

    public final float x(View view, View view2, qh.a aVar) {
        RectF rectF = this.f5442d;
        RectF rectF2 = this.f5443e;
        z(view, rectF);
        rectF.offset(this.f5445g, this.f5446h);
        z(view2, rectF2);
        aVar.getClass();
        return (rectF2.centerY() - rectF.centerY()) + 0.0f;
    }

    public final void z(View view, RectF rectF) {
        rectF.set(0.0f, 0.0f, view.getWidth(), view.getHeight());
        int[] iArr = this.f5444f;
        view.getLocationInWindow(iArr);
        rectF.offsetTo(iArr[0], iArr[1]);
        rectF.offset((int) (-view.getTranslationX()), (int) (-view.getTranslationY()));
    }

    public FabTransformationBehavior(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f5441c = new Rect();
        this.f5442d = new RectF();
        this.f5443e = new RectF();
        this.f5444f = new int[2];
    }
}
