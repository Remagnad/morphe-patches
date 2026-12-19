package r1;

import android.content.Context;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import android.view.ViewGroup;
import android.widget.RelativeLayout;

/* JADX INFO: loaded from: classes.dex */
public final class d extends RelativeLayout.LayoutParams implements b {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public a f21102e;

    public d(Context context, AttributeSet attributeSet) {
        a aVar;
        super(context, attributeSet);
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, q1.a.f20494a);
        float fraction = typedArrayObtainStyledAttributes.getFraction(9, 1, 1, -1.0f);
        if (fraction != -1.0f) {
            aVar = new a();
            aVar.f21090a = fraction;
        } else {
            aVar = null;
        }
        float fraction2 = typedArrayObtainStyledAttributes.getFraction(1, 1, 1, -1.0f);
        if (fraction2 != -1.0f) {
            aVar = aVar == null ? new a() : aVar;
            aVar.f21091b = fraction2;
        }
        float fraction3 = typedArrayObtainStyledAttributes.getFraction(5, 1, 1, -1.0f);
        if (fraction3 != -1.0f) {
            aVar = aVar == null ? new a() : aVar;
            aVar.f21092c = fraction3;
            aVar.f21093d = fraction3;
            aVar.f21094e = fraction3;
            aVar.f21095f = fraction3;
        }
        float fraction4 = typedArrayObtainStyledAttributes.getFraction(4, 1, 1, -1.0f);
        if (fraction4 != -1.0f) {
            aVar = aVar == null ? new a() : aVar;
            aVar.f21092c = fraction4;
        }
        float fraction5 = typedArrayObtainStyledAttributes.getFraction(8, 1, 1, -1.0f);
        if (fraction5 != -1.0f) {
            aVar = aVar == null ? new a() : aVar;
            aVar.f21093d = fraction5;
        }
        float fraction6 = typedArrayObtainStyledAttributes.getFraction(6, 1, 1, -1.0f);
        if (fraction6 != -1.0f) {
            aVar = aVar == null ? new a() : aVar;
            aVar.f21094e = fraction6;
        }
        float fraction7 = typedArrayObtainStyledAttributes.getFraction(2, 1, 1, -1.0f);
        if (fraction7 != -1.0f) {
            aVar = aVar == null ? new a() : aVar;
            aVar.f21095f = fraction7;
        }
        float fraction8 = typedArrayObtainStyledAttributes.getFraction(7, 1, 1, -1.0f);
        if (fraction8 != -1.0f) {
            aVar = aVar == null ? new a() : aVar;
            aVar.f21096g = fraction8;
        }
        float fraction9 = typedArrayObtainStyledAttributes.getFraction(3, 1, 1, -1.0f);
        if (fraction9 != -1.0f) {
            aVar = aVar == null ? new a() : aVar;
            aVar.f21097h = fraction9;
        }
        float fraction10 = typedArrayObtainStyledAttributes.getFraction(0, 1, 1, -1.0f);
        if (fraction10 != -1.0f) {
            aVar = aVar == null ? new a() : aVar;
            aVar.f21098i = fraction10;
        }
        typedArrayObtainStyledAttributes.recycle();
        this.f21102e = aVar;
    }

    @Override // android.view.ViewGroup.LayoutParams
    public final void setBaseAttributes(TypedArray typedArray, int i6, int i10) {
        ((ViewGroup.LayoutParams) this).width = typedArray.getLayoutDimension(i6, 0);
        ((ViewGroup.LayoutParams) this).height = typedArray.getLayoutDimension(i10, 0);
    }

    public d() {
        super(-1, -1);
    }
}
