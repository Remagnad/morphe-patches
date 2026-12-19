package androidx.appcompat.widget;

import android.content.res.TypedArray;
import android.text.InputFilter;
import android.util.AttributeSet;
import android.widget.TextView;

/* JADX INFO: loaded from: classes.dex */
public final class y {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final TextView f1359a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final f.u0 f1360b;

    public y(TextView textView) {
        this.f1359a = textView;
        this.f1360b = new f.u0(textView);
    }

    public final InputFilter[] a(InputFilter[] inputFilterArr) {
        return ((w6.e) this.f1360b.f10108h).c(inputFilterArr);
    }

    public final void b(AttributeSet attributeSet, int i6) {
        TypedArray typedArrayObtainStyledAttributes = this.f1359a.getContext().obtainStyledAttributes(attributeSet, d.a.f8213i, i6, 0);
        try {
            boolean z2 = typedArrayObtainStyledAttributes.hasValue(14) ? typedArrayObtainStyledAttributes.getBoolean(14, true) : true;
            typedArrayObtainStyledAttributes.recycle();
            d(z2);
        } catch (Throwable th2) {
            typedArrayObtainStyledAttributes.recycle();
            throw th2;
        }
    }

    public final void c(boolean z2) {
        ((w6.e) this.f1360b.f10108h).k(z2);
    }

    public final void d(boolean z2) {
        ((w6.e) this.f1360b.f10108h).n(z2);
    }
}
