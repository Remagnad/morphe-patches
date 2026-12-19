package com.android.systemui.shared.shadow;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.util.AttributeSet;
import android.widget.TextClock;
import com.android.systemui.shared.R;
import kotlin.jvm.internal.f;
import kotlin.jvm.internal.k;
import mm.n;
import um.a;

/* JADX INFO: loaded from: classes.dex */
public final class DoubleShadowTextClock extends TextClock {
    private final DoubleShadowTextHelper.ShadowInfo mAmbientShadowInfo;
    private final DoubleShadowTextHelper.ShadowInfo mKeyShadowInfo;

    /* JADX INFO: renamed from: com.android.systemui.shared.shadow.DoubleShadowTextClock$onDraw$1, reason: invalid class name */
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
            m56invoke();
            return n.f17980a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m56invoke() {
            DoubleShadowTextClock.super.onDraw(this.$canvas);
        }
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public DoubleShadowTextClock(Context context) {
        this(context, null, 0, 0, 14, null);
        gi.k.m(context, "context");
    }

    @Override // android.widget.TextView, android.view.View
    public void onDraw(Canvas canvas) {
        gi.k.m(canvas, "canvas");
        DoubleShadowTextHelper.INSTANCE.applyShadows(this.mKeyShadowInfo, this.mAmbientShadowInfo, this, canvas, new AnonymousClass1(canvas));
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public DoubleShadowTextClock(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0, 0, 12, null);
        gi.k.m(context, "context");
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public DoubleShadowTextClock(Context context, AttributeSet attributeSet, int i6) {
        this(context, attributeSet, i6, 0, 8, null);
        gi.k.m(context, "context");
    }

    public /* synthetic */ DoubleShadowTextClock(Context context, AttributeSet attributeSet, int i6, int i10, int i11, f fVar) {
        this(context, (i11 & 2) != 0 ? null : attributeSet, (i11 & 4) != 0 ? 0 : i6, (i11 & 8) != 0 ? 0 : i10);
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public DoubleShadowTextClock(Context context, AttributeSet attributeSet, int i6, int i10) {
        super(context, attributeSet, i6, i10);
        gi.k.m(context, "context");
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, R.styleable.DoubleShadowTextClock, i6, i10);
        try {
            this.mKeyShadowInfo = new DoubleShadowTextHelper.ShadowInfo(typedArrayObtainStyledAttributes.getDimensionPixelSize(R.styleable.DoubleShadowTextClock_keyShadowBlur, 0), typedArrayObtainStyledAttributes.getDimensionPixelSize(R.styleable.DoubleShadowTextClock_keyShadowOffsetX, 0), typedArrayObtainStyledAttributes.getDimensionPixelSize(R.styleable.DoubleShadowTextClock_keyShadowOffsetY, 0), typedArrayObtainStyledAttributes.getFloat(R.styleable.DoubleShadowTextClock_keyShadowAlpha, 0.0f));
            this.mAmbientShadowInfo = new DoubleShadowTextHelper.ShadowInfo(typedArrayObtainStyledAttributes.getDimensionPixelSize(R.styleable.DoubleShadowTextClock_ambientShadowBlur, 0), typedArrayObtainStyledAttributes.getDimensionPixelSize(R.styleable.DoubleShadowTextClock_ambientShadowOffsetX, 0), typedArrayObtainStyledAttributes.getDimensionPixelSize(R.styleable.DoubleShadowTextClock_ambientShadowOffsetY, 0), typedArrayObtainStyledAttributes.getFloat(R.styleable.DoubleShadowTextClock_ambientShadowAlpha, 0.0f));
            boolean z2 = typedArrayObtainStyledAttributes.getBoolean(R.styleable.DoubleShadowTextClock_removeTextDescent, false);
            int dimensionPixelSize = typedArrayObtainStyledAttributes.getDimensionPixelSize(R.styleable.DoubleShadowTextClock_textDescentExtraPadding, 0);
            if (z2) {
                setPaddingRelative(0, 0, 0, dimensionPixelSize - ((int) Math.floor(getPaint().getFontMetrics().descent)));
            }
        } finally {
            typedArrayObtainStyledAttributes.recycle();
        }
    }
}
