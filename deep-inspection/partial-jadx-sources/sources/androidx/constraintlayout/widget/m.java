package androidx.constraintlayout.widget;

import android.content.Context;
import android.content.res.TypedArray;
import android.util.AttributeSet;

/* JADX INFO: loaded from: classes.dex */
public final class m {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f1611a = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f1612b = 0;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public float f1613c = 1.0f;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public float f1614d = Float.NaN;

    public final void a(Context context, AttributeSet attributeSet) {
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, r.f1641g);
        int indexCount = typedArrayObtainStyledAttributes.getIndexCount();
        for (int i6 = 0; i6 < indexCount; i6++) {
            int index = typedArrayObtainStyledAttributes.getIndex(i6);
            if (index == 1) {
                this.f1613c = typedArrayObtainStyledAttributes.getFloat(index, this.f1613c);
            } else if (index == 0) {
                int i10 = typedArrayObtainStyledAttributes.getInt(index, this.f1611a);
                this.f1611a = i10;
                this.f1611a = o.f1629d[i10];
            } else if (index == 4) {
                this.f1612b = typedArrayObtainStyledAttributes.getInt(index, this.f1612b);
            } else if (index == 3) {
                this.f1614d = typedArrayObtainStyledAttributes.getFloat(index, this.f1614d);
            }
        }
        typedArrayObtainStyledAttributes.recycle();
    }
}
