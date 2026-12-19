package com.android.systemui.shared.shadow;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.widget.TextView;
import com.android.systemui.shared.R;
import kotlin.jvm.internal.f;
import kotlin.jvm.internal.k;
import mm.n;
import um.a;

/* JADX INFO: loaded from: classes.dex */
public class DoubleShadowTextView extends TextView {
    private final DoubleShadowTextHelper.ShadowInfo mAmbientShadowInfo;
    private final DoubleShadowTextHelper.ShadowInfo mKeyShadowInfo;
    private boolean shadowDisabled;

    /* JADX INFO: renamed from: com.android.systemui.shared.shadow.DoubleShadowTextView$onDraw$1, reason: invalid class name */
    public static final class AnonymousClass1 extends k implements a {
        final /* synthetic */ Canvas $canvas;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(Canvas canvas) {
            super(0);
            this.$canvas = canvas;
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m58invoke();
            return n.f17980a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m58invoke() {
            DoubleShadowTextView.super.onDraw(this.$canvas);
        }
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public DoubleShadowTextView(Context context) {
        this(context, null, 0, 0, 14, null);
        gi.k.m(context, "context");
    }

    @Override // android.widget.TextView, android.view.View
    public void onDraw(Canvas canvas) {
        gi.k.m(canvas, "canvas");
        if (this.shadowDisabled) {
            super.onDraw(canvas);
        } else {
            DoubleShadowTextHelper.INSTANCE.applyShadows(this.mKeyShadowInfo, this.mAmbientShadowInfo, this, canvas, new AnonymousClass1(canvas));
        }
    }

    public final void setShadowDisabled(boolean z2) {
        this.shadowDisabled = z2;
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public DoubleShadowTextView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0, 0, 12, null);
        gi.k.m(context, "context");
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public DoubleShadowTextView(Context context, AttributeSet attributeSet, int i6) {
        this(context, attributeSet, i6, 0, 8, null);
        gi.k.m(context, "context");
    }

    public /* synthetic */ DoubleShadowTextView(Context context, AttributeSet attributeSet, int i6, int i10, int i11, f fVar) {
        this(context, (i11 & 2) != 0 ? null : attributeSet, (i11 & 4) != 0 ? 0 : i6, (i11 & 8) != 0 ? 0 : i10);
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public DoubleShadowTextView(Context context, AttributeSet attributeSet, int i6, int i10) {
        int i11;
        super(context, attributeSet, i6, i10);
        gi.k.m(context, "context");
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, R.styleable.DoubleShadowTextView, i6, i10);
        try {
            this.mKeyShadowInfo = new DoubleShadowTextHelper.ShadowInfo(typedArrayObtainStyledAttributes.getDimension(R.styleable.DoubleShadowTextView_keyShadowBlur, 0.0f), typedArrayObtainStyledAttributes.getDimension(R.styleable.DoubleShadowTextView_keyShadowOffsetX, 0.0f), typedArrayObtainStyledAttributes.getDimension(R.styleable.DoubleShadowTextView_keyShadowOffsetY, 0.0f), typedArrayObtainStyledAttributes.getFloat(R.styleable.DoubleShadowTextView_keyShadowAlpha, 0.0f));
            this.mAmbientShadowInfo = new DoubleShadowTextHelper.ShadowInfo(typedArrayObtainStyledAttributes.getDimension(R.styleable.DoubleShadowTextView_ambientShadowBlur, 0.0f), typedArrayObtainStyledAttributes.getDimension(R.styleable.DoubleShadowTextView_ambientShadowOffsetX, 0.0f), typedArrayObtainStyledAttributes.getDimension(R.styleable.DoubleShadowTextView_ambientShadowOffsetY, 0.0f), typedArrayObtainStyledAttributes.getFloat(R.styleable.DoubleShadowTextView_ambientShadowAlpha, 0.0f));
            int dimensionPixelSize = typedArrayObtainStyledAttributes.getDimensionPixelSize(R.styleable.DoubleShadowTextView_drawableIconSize, 0);
            int dimensionPixelSize2 = typedArrayObtainStyledAttributes.getDimensionPixelSize(R.styleable.DoubleShadowTextView_drawableIconInsetSize, 0);
            typedArrayObtainStyledAttributes.recycle();
            Drawable[] drawableArr = new Drawable[4];
            drawableArr[0] = null;
            drawableArr[1] = null;
            drawableArr[2] = null;
            drawableArr[3] = null;
            Drawable[] compoundDrawablesRelative = getCompoundDrawablesRelative();
            gi.k.l(compoundDrawablesRelative, "compoundDrawablesRelative");
            int length = compoundDrawablesRelative.length;
            int i12 = 0;
            while (i12 < length) {
                Drawable drawable = compoundDrawablesRelative[i12];
                if (drawable != null) {
                    i11 = i12;
                    drawableArr[i11] = new DoubleShadowIconDrawable(this.mKeyShadowInfo, this.mAmbientShadowInfo, drawable, dimensionPixelSize, dimensionPixelSize2);
                } else {
                    i11 = i12;
                }
                i12 = i11 + 1;
            }
            setCompoundDrawablesRelative(drawableArr[0], drawableArr[1], drawableArr[2], drawableArr[3]);
        } catch (Throwable th2) {
            typedArrayObtainStyledAttributes.recycle();
            throw th2;
        }
    }
}
