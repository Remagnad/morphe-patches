package androidx.appcompat.widget;

import android.content.Context;
import android.graphics.RectF;
import android.widget.TextView;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.concurrent.ConcurrentHashMap;

/* JADX INFO: loaded from: classes.dex */
public final class b1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f967a = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f968b = false;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public float f969c = -1.0f;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public float f970d = -1.0f;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public float f971e = -1.0f;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int[] f972f = new int[0];

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f973g = false;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final TextView f974h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Context f975i;

    static {
        new RectF();
        new ConcurrentHashMap();
        new ConcurrentHashMap();
    }

    public b1(TextView textView) {
        this.f974h = textView;
        this.f975i = textView.getContext();
        new z0();
    }

    public static int[] a(int[] iArr) {
        int length = iArr.length;
        if (length == 0) {
            return iArr;
        }
        Arrays.sort(iArr);
        ArrayList arrayList = new ArrayList();
        for (int i6 : iArr) {
            if (i6 > 0 && Collections.binarySearch(arrayList, Integer.valueOf(i6)) < 0) {
                arrayList.add(Integer.valueOf(i6));
            }
        }
        if (length == arrayList.size()) {
            return iArr;
        }
        int size = arrayList.size();
        int[] iArr2 = new int[size];
        for (int i10 = 0; i10 < size; i10++) {
            iArr2[i10] = ((Integer) arrayList.get(i10)).intValue();
        }
        return iArr2;
    }

    public final boolean b() {
        if (d() && this.f967a == 1) {
            if (!this.f973g || this.f972f.length == 0) {
                int iFloor = ((int) Math.floor((this.f971e - this.f970d) / this.f969c)) + 1;
                int[] iArr = new int[iFloor];
                for (int i6 = 0; i6 < iFloor; i6++) {
                    iArr[i6] = Math.round((i6 * this.f969c) + this.f970d);
                }
                this.f972f = a(iArr);
            }
            this.f968b = true;
        } else {
            this.f968b = false;
        }
        return this.f968b;
    }

    public final boolean c() {
        int[] iArr = this.f972f;
        int length = iArr.length;
        boolean z2 = length > 0;
        this.f973g = z2;
        if (z2) {
            this.f967a = 1;
            this.f970d = iArr[0];
            this.f971e = iArr[length - 1];
            this.f969c = -1.0f;
        }
        return z2;
    }

    public final boolean d() {
        return !(this.f974h instanceof x);
    }

    public final void e(float f10, float f11, float f12) {
        if (f10 <= 0.0f) {
            throw new IllegalArgumentException("Minimum auto-size text size (" + f10 + "px) is less or equal to (0px)");
        }
        if (f11 <= f10) {
            throw new IllegalArgumentException("Maximum auto-size text size (" + f11 + "px) is less or equal to minimum auto-size text size (" + f10 + "px)");
        }
        if (f12 <= 0.0f) {
            throw new IllegalArgumentException("The auto-size step granularity (" + f12 + "px) is less or equal to (0px)");
        }
        this.f967a = 1;
        this.f970d = f10;
        this.f971e = f11;
        this.f969c = f12;
        this.f973g = false;
    }
}
