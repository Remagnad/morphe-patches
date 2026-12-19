package f6;

import android.content.Context;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import android.view.ViewGroup;
import android.view.animation.AnimationUtils;
import android.view.animation.Interpolator;
import android.widget.LinearLayout;

/* JADX INFO: loaded from: classes.dex */
public final class b extends LinearLayout.LayoutParams {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f10338a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public android.support.v4.media.n f10339b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Interpolator f10340c;

    public b(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f10338a = 1;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, d6.a.f8336b);
        this.f10338a = typedArrayObtainStyledAttributes.getInt(1, 0);
        this.f10339b = typedArrayObtainStyledAttributes.getInt(0, 0) == 1 ? new android.support.v4.media.n(18, (Object) null) : null;
        if (typedArrayObtainStyledAttributes.hasValue(2)) {
            this.f10340c = AnimationUtils.loadInterpolator(context, typedArrayObtainStyledAttributes.getResourceId(2, 0));
        }
        typedArrayObtainStyledAttributes.recycle();
    }

    public b() {
        super(-1, -2);
        this.f10338a = 1;
    }

    public b(ViewGroup.LayoutParams layoutParams) {
        super(layoutParams);
        this.f10338a = 1;
    }

    public b(ViewGroup.MarginLayoutParams marginLayoutParams) {
        super(marginLayoutParams);
        this.f10338a = 1;
    }

    public b(LinearLayout.LayoutParams layoutParams) {
        super(layoutParams);
        this.f10338a = 1;
    }
}
