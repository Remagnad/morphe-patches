package com.honeyspace.ui.common.util;

import android.animation.Animator;
import android.animation.ObjectAnimator;
import android.util.FloatProperty;
import android.view.View;
import android.view.ViewGroup;
import gi.k;
import java.util.Arrays;
import java.util.function.Consumer;

/* JADX INFO: loaded from: classes2.dex */
public final class MultiValueAlpha {
    public static final float ALPHA_CUTOFF_THRESHOLD = 0.01f;
    public static final Companion Companion = new Companion(null);
    private static final FloatProperty<AlphaProperty> VALUE = new FloatProperty<AlphaProperty>() { // from class: com.honeyspace.ui.common.util.MultiValueAlpha$Companion$VALUE$1
        @Override // android.util.Property
        public Float get(MultiValueAlpha.AlphaProperty alphaProperty) {
            return Float.valueOf(alphaProperty != null ? alphaProperty.getValue() : 0.0f);
        }

        @Override // android.util.FloatProperty
        public void setValue(MultiValueAlpha.AlphaProperty alphaProperty, float f10) {
            if (alphaProperty != null) {
                alphaProperty.setValue(f10);
            }
        }
    };
    private final View mView;
    private final AlphaProperty[] properties;
    private boolean updateVisibility;
    private int validMask;

    public final class AlphaProperty {
        private Consumer<Float> consumer;
        private final int myMask;
        private float prevValue = 1.0f;
        private float others = 1.0f;

        public AlphaProperty(int i6) {
            this.myMask = i6;
        }

        private final void updateVisibility(View view) {
            if (view.getAlpha() < 0.01f && view.getVisibility() != 4) {
                view.setVisibility(4);
                return;
            }
            if (view.getAlpha() <= 0.01f || view.getVisibility() == 0) {
                return;
            }
            if (!(view instanceof ViewGroup)) {
                view.setVisibility(0);
                return;
            }
            ViewGroup viewGroup = (ViewGroup) view;
            int descendantFocusability = viewGroup.getDescendantFocusability();
            viewGroup.setDescendantFocusability(393216);
            viewGroup.setVisibility(0);
            viewGroup.setDescendantFocusability(descendantFocusability);
        }

        public final Animator animateToValue(float f10) {
            ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(this, MultiValueAlpha.Companion.getVALUE(), f10);
            objectAnimatorOfFloat.setAutoCancel(true);
            return objectAnimatorOfFloat;
        }

        public final float getValue() {
            return this.prevValue;
        }

        public final void setConsumer(Consumer<Float> consumer) {
            this.consumer = consumer;
            if (consumer != null) {
                consumer.accept(Float.valueOf(this.prevValue));
            }
        }

        public final void setValue(float f10) {
            if (this.prevValue == f10) {
                return;
            }
            if ((MultiValueAlpha.this.validMask & this.myMask) == 0) {
                this.others = 1.0f;
                for (AlphaProperty alphaProperty : MultiValueAlpha.this.properties) {
                    if (alphaProperty != this) {
                        float f11 = this.others;
                        k.j(alphaProperty);
                        this.others = f11 * alphaProperty.prevValue;
                    }
                }
            }
            MultiValueAlpha.this.validMask = this.myMask;
            this.prevValue = f10;
            MultiValueAlpha.this.mView.setAlpha(this.others * f10);
            if (MultiValueAlpha.this.updateVisibility) {
                updateVisibility(MultiValueAlpha.this.mView);
            }
            Consumer<Float> consumer = this.consumer;
            if (consumer != null) {
                consumer.accept(Float.valueOf(this.prevValue));
            }
        }

        public String toString() {
            return String.valueOf(this.prevValue);
        }
    }

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(kotlin.jvm.internal.f fVar) {
            this();
        }

        public final FloatProperty<AlphaProperty> getVALUE() {
            return MultiValueAlpha.VALUE;
        }
    }

    public MultiValueAlpha(View view, int i6) {
        k.m(view, "mView");
        this.mView = view;
        AlphaProperty[] alphaPropertyArr = new AlphaProperty[i6];
        for (int i10 = 0; i10 < i6; i10++) {
            int i11 = 1 << i10;
            this.validMask |= i11;
            alphaPropertyArr[i10] = new AlphaProperty(i11);
        }
        this.properties = alphaPropertyArr;
    }

    public final AlphaProperty getProperty(int i6) {
        return this.properties[i6];
    }

    public final void setUpdateVisibility(boolean z2) {
        this.updateVisibility = z2;
    }

    public String toString() {
        String string = Arrays.toString(this.properties);
        k.l(string, "toString(this)");
        return string;
    }
}
