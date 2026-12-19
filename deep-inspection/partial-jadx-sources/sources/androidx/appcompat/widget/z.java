package androidx.appcompat.widget;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.widget.ImageView;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public final class z {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ImageView f1384a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public j4 f1385b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f1386c = 0;

    public z(ImageView imageView) {
        this.f1384a = imageView;
    }

    public final void a() {
        j4 j4Var;
        ImageView imageView = this.f1384a;
        Drawable drawable = imageView.getDrawable();
        if (drawable != null) {
            Rect rect = h1.f1054a;
        }
        if (drawable == null || (j4Var = this.f1385b) == null) {
            return;
        }
        v.d(drawable, j4Var, imageView.getDrawableState());
    }

    public final void b(AttributeSet attributeSet, int i6) {
        int i10;
        ImageView imageView = this.f1384a;
        Context context = imageView.getContext();
        int[] iArr = d.a.f8210f;
        x2 x2VarM = x2.m(context, attributeSet, iArr, i6);
        Context context2 = imageView.getContext();
        TypedArray typedArray = x2VarM.f1357b;
        WeakHashMap weakHashMap = y0.y0.f25901a;
        y0.v0.c(imageView, context2, iArr, attributeSet, typedArray, i6, 0);
        try {
            Drawable drawable = imageView.getDrawable();
            if (drawable == null && (i10 = x2VarM.i(1, -1)) != -1 && (drawable = k9.c.E(imageView.getContext(), i10)) != null) {
                imageView.setImageDrawable(drawable);
            }
            if (drawable != null) {
                Rect rect = h1.f1054a;
            }
            if (x2VarM.l(2)) {
                c1.f.c(imageView, x2VarM.b(2));
            }
            if (x2VarM.l(3)) {
                c1.f.d(imageView, h1.b(x2VarM.h(3, -1), null));
            }
        } finally {
            x2VarM.n();
        }
    }

    public final void c(int i6) {
        ImageView imageView = this.f1384a;
        if (i6 != 0) {
            Drawable drawableE = k9.c.E(imageView.getContext(), i6);
            if (drawableE != null) {
                Rect rect = h1.f1054a;
            }
            imageView.setImageDrawable(drawableE);
        } else {
            imageView.setImageDrawable(null);
        }
        a();
    }
}
