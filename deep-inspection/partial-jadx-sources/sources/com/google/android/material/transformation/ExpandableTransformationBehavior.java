package com.google.android.material.transformation;

import android.animation.AnimatorSet;
import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import androidx.appcompat.widget.e;

/* JADX INFO: loaded from: classes.dex */
@Deprecated
public abstract class ExpandableTransformationBehavior extends ExpandableBehavior {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public AnimatorSet f5440b;

    public ExpandableTransformationBehavior() {
    }

    @Override // com.google.android.material.transformation.ExpandableBehavior
    public void t(View view, View view2, boolean z2, boolean z3) {
        AnimatorSet animatorSet = this.f5440b;
        boolean z9 = animatorSet != null;
        if (z9) {
            animatorSet.cancel();
        }
        AnimatorSet animatorSetU = u(view, view2, z2, z9);
        this.f5440b = animatorSetU;
        animatorSetU.addListener(new e(10, this));
        this.f5440b.start();
        if (z3) {
            return;
        }
        this.f5440b.end();
    }

    public abstract AnimatorSet u(View view, View view2, boolean z2, boolean z3);

    public ExpandableTransformationBehavior(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
    }
}
