package com.google.gson;

import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class l extends m implements Iterable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ArrayList f5796e = new ArrayList();

    public final boolean equals(Object obj) {
        return obj == this || ((obj instanceof l) && ((l) obj).f5796e.equals(this.f5796e));
    }

    public final int hashCode() {
        return this.f5796e.hashCode();
    }

    @Override // java.lang.Iterable
    public final Iterator iterator() {
        return this.f5796e.iterator();
    }

    @Override // com.google.gson.m
    public final String s() {
        ArrayList arrayList = this.f5796e;
        int size = arrayList.size();
        if (size == 1) {
            return ((m) arrayList.get(0)).s();
        }
        throw new IllegalStateException(android.support.v4.media.e.l("Array must have size 1, but has size ", size));
    }
}
