package androidx.constraintlayout.widget;

import android.content.Context;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import android.util.SparseIntArray;

/* JADX INFO: loaded from: classes.dex */
public final class n {

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final SparseIntArray f1615n;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public float f1616a = 0.0f;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public float f1617b = 0.0f;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public float f1618c = 0.0f;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public float f1619d = 1.0f;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public float f1620e = 1.0f;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public float f1621f = Float.NaN;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public float f1622g = Float.NaN;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f1623h = -1;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public float f1624i = 0.0f;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public float f1625j = 0.0f;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public float f1626k = 0.0f;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f1627l = false;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public float f1628m = 0.0f;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f1615n = sparseIntArray;
        sparseIntArray.append(6, 1);
        sparseIntArray.append(7, 2);
        sparseIntArray.append(8, 3);
        sparseIntArray.append(4, 4);
        sparseIntArray.append(5, 5);
        sparseIntArray.append(0, 6);
        sparseIntArray.append(1, 7);
        sparseIntArray.append(2, 8);
        sparseIntArray.append(3, 9);
        sparseIntArray.append(9, 10);
        sparseIntArray.append(10, 11);
        sparseIntArray.append(11, 12);
    }

    public final void a(Context context, AttributeSet attributeSet) {
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, r.f1643i);
        int indexCount = typedArrayObtainStyledAttributes.getIndexCount();
        for (int i6 = 0; i6 < indexCount; i6++) {
            int index = typedArrayObtainStyledAttributes.getIndex(i6);
            switch (f1615n.get(index)) {
                case 1:
                    this.f1616a = typedArrayObtainStyledAttributes.getFloat(index, this.f1616a);
                    break;
                case 2:
                    this.f1617b = typedArrayObtainStyledAttributes.getFloat(index, this.f1617b);
                    break;
                case 3:
                    this.f1618c = typedArrayObtainStyledAttributes.getFloat(index, this.f1618c);
                    break;
                case 4:
                    this.f1619d = typedArrayObtainStyledAttributes.getFloat(index, this.f1619d);
                    break;
                case 5:
                    this.f1620e = typedArrayObtainStyledAttributes.getFloat(index, this.f1620e);
                    break;
                case 6:
                    this.f1621f = typedArrayObtainStyledAttributes.getDimension(index, this.f1621f);
                    break;
                case 7:
                    this.f1622g = typedArrayObtainStyledAttributes.getDimension(index, this.f1622g);
                    break;
                case 8:
                    this.f1624i = typedArrayObtainStyledAttributes.getDimension(index, this.f1624i);
                    break;
                case 9:
                    this.f1625j = typedArrayObtainStyledAttributes.getDimension(index, this.f1625j);
                    break;
                case 10:
                    this.f1626k = typedArrayObtainStyledAttributes.getDimension(index, this.f1626k);
                    break;
                case 11:
                    this.f1627l = true;
                    this.f1628m = typedArrayObtainStyledAttributes.getDimension(index, this.f1628m);
                    break;
                case 12:
                    this.f1623h = o.h(typedArrayObtainStyledAttributes, index, this.f1623h);
                    break;
            }
        }
        typedArrayObtainStyledAttributes.recycle();
    }
}
