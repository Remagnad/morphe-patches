package j6;

import android.view.View;
import com.google.android.material.bottomsheet.BottomSheetBehavior;
import java.lang.ref.WeakReference;
import java.util.AbstractMap;
import java.util.Arrays;
import java.util.Comparator;
import java.util.Map;
import java.util.WeakHashMap;
import q7.c0;
import q7.h;
import q7.i0;
import y0.k0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f14864a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f14865b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final androidx.activity.e f14866c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public Object f14867d;

    public d(int i6) {
        this.f14867d = new Object[i6 * 2];
        this.f14864a = 0;
        this.f14865b = false;
    }

    public final i0 a() {
        int i6;
        Comparator comparator = (Comparator) this.f14866c;
        if (comparator != null) {
            if (this.f14865b) {
                this.f14867d = Arrays.copyOf((Object[]) this.f14867d, this.f14864a * 2);
            }
            Map.Entry[] entryArr = new Map.Entry[this.f14864a];
            int i10 = 0;
            while (true) {
                i6 = this.f14864a;
                if (i10 >= i6) {
                    break;
                }
                Object[] objArr = (Object[]) this.f14867d;
                int i11 = i10 * 2;
                entryArr[i10] = new AbstractMap.SimpleImmutableEntry(objArr[i11], objArr[i11 + 1]);
                i10++;
            }
            Arrays.sort(entryArr, 0, i6, new q7.g(comparator instanceof c0 ? (c0) comparator : new h(comparator)));
            for (int i12 = 0; i12 < this.f14864a; i12++) {
                int i13 = i12 * 2;
                ((Object[]) this.f14867d)[i13] = entryArr[i12].getKey();
                ((Object[]) this.f14867d)[i13 + 1] = entryArr[i12].getValue();
            }
        }
        this.f14865b = true;
        return i0.b(this.f14864a, (Object[]) this.f14867d);
    }

    public final void b(int i6) {
        WeakReference weakReference = ((BottomSheetBehavior) this.f14867d).S;
        if (weakReference == null || weakReference.get() == null) {
            return;
        }
        this.f14864a = i6;
        if (this.f14865b) {
            return;
        }
        View view = (View) ((BottomSheetBehavior) this.f14867d).S.get();
        WeakHashMap weakHashMap = y0.f25901a;
        k0.m(view, this.f14866c);
        this.f14865b = true;
    }

    public final void c(Object obj, Object obj2) {
        int i6 = (this.f14864a + 1) * 2;
        Object[] objArr = (Object[]) this.f14867d;
        if (i6 > objArr.length) {
            int length = objArr.length;
            if (i6 < 0) {
                throw new AssertionError("cannot store more than MAX_VALUE elements");
            }
            int iHighestOneBit = length + (length >> 1) + 1;
            if (iHighestOneBit < i6) {
                iHighestOneBit = Integer.highestOneBit(i6 - 1) << 1;
            }
            if (iHighestOneBit < 0) {
                iHighestOneBit = Integer.MAX_VALUE;
            }
            this.f14867d = Arrays.copyOf(objArr, iHighestOneBit);
            this.f14865b = false;
        }
        k9.c.h(obj, obj2);
        Object[] objArr2 = (Object[]) this.f14867d;
        int i10 = this.f14864a;
        int i11 = i10 * 2;
        objArr2[i11] = obj;
        objArr2[i11 + 1] = obj2;
        this.f14864a = i10 + 1;
    }

    public d(BottomSheetBehavior bottomSheetBehavior) {
        this.f14867d = bottomSheetBehavior;
        this.f14866c = new androidx.activity.e(21, this);
    }
}
