package androidx.recyclerview.widget;

import android.util.Log;
import android.util.SparseArray;
import java.util.ArrayList;
import java.util.Collections;
import java.util.IdentityHashMap;
import java.util.Iterator;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public final class e2 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final SparseArray f3195a = new SparseArray();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f3196b = 0;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Set f3197c = Collections.newSetFromMap(new IdentityHashMap());

    public final void a() {
        int i6 = 0;
        while (true) {
            SparseArray sparseArray = this.f3195a;
            if (i6 >= sparseArray.size()) {
                return;
            }
            d2 d2Var = (d2) sparseArray.valueAt(i6);
            if (d2Var != null) {
                ArrayList arrayList = d2Var.f3169a;
                Iterator it = arrayList.iterator();
                while (it.hasNext()) {
                    gi.k.f(((t2) it.next()).itemView);
                }
                arrayList.clear();
            } else {
                Log.e("SeslRecyclerView", "clear() wasn't executed because RecycledViewPool.mScrap was invalid");
            }
            i6++;
        }
    }

    public final d2 b(int i6) {
        SparseArray sparseArray = this.f3195a;
        d2 d2Var = (d2) sparseArray.get(i6);
        if (d2Var != null) {
            return d2Var;
        }
        d2 d2Var2 = new d2();
        sparseArray.put(i6, d2Var2);
        return d2Var2;
    }
}
