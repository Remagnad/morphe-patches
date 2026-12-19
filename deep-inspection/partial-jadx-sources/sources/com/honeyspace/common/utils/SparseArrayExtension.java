package com.honeyspace.common.utils;

import android.util.SparseArray;
import android.util.SparseIntArray;
import gi.k;
import hk.r;
import java.util.ArrayList;
import x0.f;
import x0.g;

/* JADX INFO: loaded from: classes.dex */
public final class SparseArrayExtension {
    public static final SparseArrayExtension INSTANCE = new SparseArrayExtension();

    private SparseArrayExtension() {
    }

    public final ArrayList<Integer> getValueArray(SparseIntArray sparseIntArray) {
        k.m(sparseIntArray, "<this>");
        g gVar = new g(sparseIntArray);
        ArrayList<Integer> arrayList = new ArrayList<>();
        while (gVar.hasNext()) {
            arrayList.add(Integer.valueOf(gVar.a()));
        }
        return arrayList;
    }

    public final <T> ArrayList<T> getValueArray(SparseArray<T> sparseArray) {
        k.m(sparseArray, "<this>");
        f fVar = new f(0, sparseArray);
        r rVar = (ArrayList<T>) new ArrayList();
        while (fVar.hasNext()) {
            rVar.add(fVar.next());
        }
        return rVar;
    }
}
