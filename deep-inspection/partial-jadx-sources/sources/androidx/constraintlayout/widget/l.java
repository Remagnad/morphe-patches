package androidx.constraintlayout.widget;

import android.content.Context;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import android.util.SparseIntArray;

/* JADX INFO: loaded from: classes.dex */
public final class l {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final SparseIntArray f1601j;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f1602a = -1;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f1603b = 0;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f1604c = -1;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public float f1605d = Float.NaN;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public float f1606e = Float.NaN;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public float f1607f = Float.NaN;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f1608g = -1;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public String f1609h = null;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f1610i = -1;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f1601j = sparseIntArray;
        sparseIntArray.append(3, 1);
        sparseIntArray.append(5, 2);
        sparseIntArray.append(9, 3);
        sparseIntArray.append(2, 4);
        sparseIntArray.append(1, 5);
        sparseIntArray.append(0, 6);
        sparseIntArray.append(4, 7);
        sparseIntArray.append(8, 8);
        sparseIntArray.append(7, 9);
        sparseIntArray.append(6, 10);
    }

    public final void a(Context context, AttributeSet attributeSet) {
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, r.f1640f);
        int indexCount = typedArrayObtainStyledAttributes.getIndexCount();
        for (int i6 = 0; i6 < indexCount; i6++) {
            int index = typedArrayObtainStyledAttributes.getIndex(i6);
            switch (f1601j.get(index)) {
                case 1:
                    this.f1606e = typedArrayObtainStyledAttributes.getFloat(index, this.f1606e);
                    break;
                case 2:
                    this.f1604c = typedArrayObtainStyledAttributes.getInt(index, this.f1604c);
                    break;
                case 3:
                    if (typedArrayObtainStyledAttributes.peekValue(index).type == 3) {
                        typedArrayObtainStyledAttributes.getString(index);
                    } else {
                        String str = zn.a.f26455e[typedArrayObtainStyledAttributes.getInteger(index, 0)];
                    }
                    break;
                case 4:
                    typedArrayObtainStyledAttributes.getInt(index, 0);
                    break;
                case 5:
                    this.f1602a = o.h(typedArrayObtainStyledAttributes, index, this.f1602a);
                    break;
                case 6:
                    this.f1603b = typedArrayObtainStyledAttributes.getInteger(index, this.f1603b);
                    break;
                case 7:
                    this.f1605d = typedArrayObtainStyledAttributes.getFloat(index, this.f1605d);
                    break;
                case 8:
                    this.f1608g = typedArrayObtainStyledAttributes.getInteger(index, this.f1608g);
                    break;
                case 9:
                    this.f1607f = typedArrayObtainStyledAttributes.getFloat(index, this.f1607f);
                    break;
                case 10:
                    int i10 = typedArrayObtainStyledAttributes.peekValue(index).type;
                    if (i10 == 1) {
                        this.f1610i = typedArrayObtainStyledAttributes.getResourceId(index, -1);
                    } else if (i10 == 3) {
                        String string = typedArrayObtainStyledAttributes.getString(index);
                        this.f1609h = string;
                        if (string.indexOf("/") > 0) {
                            this.f1610i = typedArrayObtainStyledAttributes.getResourceId(index, -1);
                        }
                    } else {
                        typedArrayObtainStyledAttributes.getInteger(index, this.f1610i);
                    }
                    break;
            }
        }
        typedArrayObtainStyledAttributes.recycle();
    }
}
