package u3;

import android.content.Context;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import android.view.ViewGroup;
import androidx.viewpager.widget.ViewPager;

/* JADX INFO: loaded from: classes.dex */
public final class d extends ViewGroup.LayoutParams {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public boolean f23498a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f23499b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public float f23500c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f23501d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f23502e;

    public d() {
        super(-1, -1);
        this.f23500c = 0.0f;
    }

    public d(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f23500c = 0.0f;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, ViewPager.f3568j0);
        this.f23499b = typedArrayObtainStyledAttributes.getInteger(0, 48);
        typedArrayObtainStyledAttributes.recycle();
    }
}
