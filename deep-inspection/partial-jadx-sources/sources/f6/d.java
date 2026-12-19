package f6;

import android.content.Context;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import android.view.ViewGroup;
import android.widget.FrameLayout;

/* JADX INFO: loaded from: classes.dex */
public final class d extends FrameLayout.LayoutParams {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f10341a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public float f10342b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean f10343c;

    public d(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f10341a = 0;
        this.f10342b = 0.5f;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, d6.a.f8344j);
        this.f10341a = typedArrayObtainStyledAttributes.getInt(1, 0);
        this.f10342b = typedArrayObtainStyledAttributes.getFloat(2, 0.5f);
        this.f10343c = typedArrayObtainStyledAttributes.getBoolean(0, false);
        typedArrayObtainStyledAttributes.recycle();
    }

    public d() {
        super(-1, -1);
        this.f10341a = 0;
        this.f10342b = 0.5f;
    }

    public d(ViewGroup.LayoutParams layoutParams) {
        super(layoutParams);
        this.f10341a = 0;
        this.f10342b = 0.5f;
    }
}
