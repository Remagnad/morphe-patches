package com.google.android.material.transformation;

import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.content.Context;
import android.util.AttributeSet;
import android.util.Property;
import android.view.MotionEvent;
import android.view.View;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import com.google.android.material.floatingactionbutton.FloatingActionButton;
import d7.b;
import e6.d;
import java.util.ArrayList;
import k9.a;

/* JADX INFO: loaded from: classes.dex */
@Deprecated
public class FabTransformationScrimBehavior extends ExpandableTransformationBehavior {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final d f5447c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final d f5448d;

    public FabTransformationScrimBehavior() {
        this.f5447c = new d(75L);
        this.f5448d = new d(0L);
    }

    @Override // com.google.android.material.transformation.ExpandableBehavior, k0.c
    public final boolean c(View view, View view2) {
        return view2 instanceof FloatingActionButton;
    }

    @Override // k0.c
    public final boolean s(CoordinatorLayout coordinatorLayout, View view, MotionEvent motionEvent) {
        return false;
    }

    @Override // com.google.android.material.transformation.ExpandableTransformationBehavior
    public final AnimatorSet u(View view, View view2, boolean z2, boolean z3) {
        ObjectAnimator objectAnimatorOfFloat;
        ArrayList arrayList = new ArrayList();
        new ArrayList();
        d dVar = z2 ? this.f5447c : this.f5448d;
        if (z2) {
            if (!z3) {
                view2.setAlpha(0.0f);
            }
            objectAnimatorOfFloat = ObjectAnimator.ofFloat(view2, (Property<View, Float>) View.ALPHA, 1.0f);
        } else {
            objectAnimatorOfFloat = ObjectAnimator.ofFloat(view2, (Property<View, Float>) View.ALPHA, 0.0f);
        }
        dVar.a(objectAnimatorOfFloat);
        arrayList.add(objectAnimatorOfFloat);
        AnimatorSet animatorSet = new AnimatorSet();
        a.l0(animatorSet, arrayList);
        animatorSet.addListener(new b(this, z2, view2));
        return animatorSet;
    }

    public FabTransformationScrimBehavior(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f5447c = new d(75L);
        this.f5448d = new d(0L);
    }
}
