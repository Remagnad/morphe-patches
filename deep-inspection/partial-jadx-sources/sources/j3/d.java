package j3;

import android.R;
import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Paint;
import android.util.AttributeSet;
import android.view.ViewGroup;

/* JADX INFO: loaded from: classes.dex */
public final class d extends ViewGroup.MarginLayoutParams {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final int[] f14724e = {R.attr.layout_weight};

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public float f14725a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f14726b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f14727c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public Paint f14728d;

    public d() {
        super(-1, -1);
        this.f14725a = 0.0f;
    }

    public d(int i6) {
        super(i6, -1);
        this.f14725a = 0.0f;
    }

    public d(ViewGroup.LayoutParams layoutParams) {
        super(layoutParams);
        this.f14725a = 0.0f;
    }

    public d(ViewGroup.MarginLayoutParams marginLayoutParams) {
        super(marginLayoutParams);
        this.f14725a = 0.0f;
    }

    public d(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f14725a = 0.0f;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, f14724e);
        this.f14725a = typedArrayObtainStyledAttributes.getFloat(0, 0.0f);
        typedArrayObtainStyledAttributes.recycle();
    }
}
