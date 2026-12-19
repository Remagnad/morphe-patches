package androidx.cardview.widget;

import android.R;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.Color;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.support.v4.media.n;
import android.util.AttributeSet;
import android.widget.FrameLayout;
import oc.a;

/* JADX INFO: loaded from: classes.dex */
public class CardView extends FrameLayout {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final int[] f1391l = {R.attr.colorBackground};

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final a f1392m = new a();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f1393e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f1394h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Rect f1395i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final Rect f1396j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final n f1397k;

    public CardView(Context context, AttributeSet attributeSet) {
        ColorStateList colorStateListValueOf;
        super(context, attributeSet, com.sec.android.app.launcher.R.attr.cardViewStyle);
        Rect rect = new Rect();
        this.f1395i = rect;
        this.f1396j = new Rect();
        n nVar = new n(this);
        this.f1397k = nVar;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, o.a.f18530a, com.sec.android.app.launcher.R.attr.cardViewStyle, com.sec.android.app.launcher.R.style.CardView);
        if (typedArrayObtainStyledAttributes.hasValue(2)) {
            colorStateListValueOf = typedArrayObtainStyledAttributes.getColorStateList(2);
        } else {
            TypedArray typedArrayObtainStyledAttributes2 = getContext().obtainStyledAttributes(f1391l);
            int color = typedArrayObtainStyledAttributes2.getColor(0, 0);
            typedArrayObtainStyledAttributes2.recycle();
            float[] fArr = new float[3];
            Color.colorToHSV(color, fArr);
            colorStateListValueOf = ColorStateList.valueOf(fArr[2] > 0.5f ? getResources().getColor(com.sec.android.app.launcher.R.color.cardview_light_background) : getResources().getColor(com.sec.android.app.launcher.R.color.cardview_dark_background));
        }
        float dimension = typedArrayObtainStyledAttributes.getDimension(3, 0.0f);
        float dimension2 = typedArrayObtainStyledAttributes.getDimension(4, 0.0f);
        float dimension3 = typedArrayObtainStyledAttributes.getDimension(5, 0.0f);
        this.f1393e = typedArrayObtainStyledAttributes.getBoolean(7, false);
        this.f1394h = typedArrayObtainStyledAttributes.getBoolean(6, true);
        int dimensionPixelSize = typedArrayObtainStyledAttributes.getDimensionPixelSize(8, 0);
        rect.left = typedArrayObtainStyledAttributes.getDimensionPixelSize(10, dimensionPixelSize);
        rect.top = typedArrayObtainStyledAttributes.getDimensionPixelSize(12, dimensionPixelSize);
        rect.right = typedArrayObtainStyledAttributes.getDimensionPixelSize(11, dimensionPixelSize);
        rect.bottom = typedArrayObtainStyledAttributes.getDimensionPixelSize(9, dimensionPixelSize);
        dimension3 = dimension2 > dimension3 ? dimension2 : dimension3;
        typedArrayObtainStyledAttributes.getDimensionPixelSize(0, 0);
        typedArrayObtainStyledAttributes.getDimensionPixelSize(1, 0);
        typedArrayObtainStyledAttributes.recycle();
        a aVar = f1392m;
        p.a aVar2 = new p.a(dimension, colorStateListValueOf);
        nVar.f587h = aVar2;
        ((CardView) nVar.f588i).setBackgroundDrawable(aVar2);
        CardView cardView = (CardView) nVar.f588i;
        cardView.setClipToOutline(true);
        cardView.setElevation(dimension2);
        aVar.y(nVar, dimension3);
    }

    public final void b(int i6, int i10, int i11, int i12) {
        this.f1395i.set(i6, i10, i11, i12);
        f1392m.F(this.f1397k);
    }

    public ColorStateList getCardBackgroundColor() {
        return ((p.a) ((Drawable) this.f1397k.f587h)).f19569h;
    }

    public float getCardElevation() {
        return ((CardView) this.f1397k.f588i).getElevation();
    }

    public int getContentPaddingBottom() {
        return this.f1395i.bottom;
    }

    public int getContentPaddingLeft() {
        return this.f1395i.left;
    }

    public int getContentPaddingRight() {
        return this.f1395i.right;
    }

    public int getContentPaddingTop() {
        return this.f1395i.top;
    }

    public float getMaxCardElevation() {
        return ((p.a) ((Drawable) this.f1397k.f587h)).f19566e;
    }

    public boolean getPreventCornerOverlap() {
        return this.f1394h;
    }

    public float getRadius() {
        return ((p.a) ((Drawable) this.f1397k.f587h)).f19562a;
    }

    public boolean getUseCompatPadding() {
        return this.f1393e;
    }

    @Override // android.widget.FrameLayout, android.view.View
    public final void onMeasure(int i6, int i10) {
        super.onMeasure(i6, i10);
    }

    public void setCardBackgroundColor(int i6) {
        ColorStateList colorStateListValueOf = ColorStateList.valueOf(i6);
        p.a aVar = (p.a) ((Drawable) this.f1397k.f587h);
        aVar.b(colorStateListValueOf);
        aVar.invalidateSelf();
    }

    public void setCardElevation(float f10) {
        ((CardView) this.f1397k.f588i).setElevation(f10);
    }

    public void setMaxCardElevation(float f10) {
        f1392m.y(this.f1397k, f10);
    }

    @Override // android.view.View
    public void setMinimumHeight(int i6) {
        super.setMinimumHeight(i6);
    }

    @Override // android.view.View
    public void setMinimumWidth(int i6) {
        super.setMinimumWidth(i6);
    }

    @Override // android.view.View
    public final void setPadding(int i6, int i10, int i11, int i12) {
    }

    @Override // android.view.View
    public final void setPaddingRelative(int i6, int i10, int i11, int i12) {
    }

    public void setPreventCornerOverlap(boolean z2) {
        if (z2 != this.f1394h) {
            this.f1394h = z2;
            a aVar = f1392m;
            n nVar = this.f1397k;
            aVar.y(nVar, ((p.a) ((Drawable) nVar.f587h)).f19566e);
        }
    }

    public void setRadius(float f10) {
        p.a aVar = (p.a) ((Drawable) this.f1397k.f587h);
        if (f10 == aVar.f19562a) {
            return;
        }
        aVar.f19562a = f10;
        aVar.c(null);
        aVar.invalidateSelf();
    }

    public void setUseCompatPadding(boolean z2) {
        if (this.f1393e != z2) {
            this.f1393e = z2;
            a aVar = f1392m;
            n nVar = this.f1397k;
            aVar.y(nVar, ((p.a) ((Drawable) nVar.f587h)).f19566e);
        }
    }

    public void setCardBackgroundColor(ColorStateList colorStateList) {
        p.a aVar = (p.a) ((Drawable) this.f1397k.f587h);
        aVar.b(colorStateList);
        aVar.invalidateSelf();
    }
}
