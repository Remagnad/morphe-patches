package com.google.gson.internal;

import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class k implements Map.Entry {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public k f5729e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public k f5730h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public k f5731i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public k f5732j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public k f5733k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final Object f5734l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final boolean f5735m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public Object f5736n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f5737o;

    public k(boolean z2) {
        this.f5734l = null;
        this.f5735m = z2;
        this.f5733k = this;
        this.f5732j = this;
    }

    @Override // java.util.Map.Entry
    public final boolean equals(Object obj) {
        if (!(obj instanceof Map.Entry)) {
            return false;
        }
        Map.Entry entry = (Map.Entry) obj;
        Object obj2 = this.f5734l;
        if (obj2 == null) {
            if (entry.getKey() != null) {
                return false;
            }
        } else if (!obj2.equals(entry.getKey())) {
            return false;
        }
        Object obj3 = this.f5736n;
        if (obj3 == null) {
            if (entry.getValue() != null) {
                return false;
            }
        } else if (!obj3.equals(entry.getValue())) {
            return false;
        }
        return true;
    }

    @Override // java.util.Map.Entry
    public final Object getKey() {
        return this.f5734l;
    }

    @Override // java.util.Map.Entry
    public final Object getValue() {
        return this.f5736n;
    }

    @Override // java.util.Map.Entry
    public final int hashCode() {
        Object obj = this.f5734l;
        int iHashCode = obj == null ? 0 : obj.hashCode();
        Object obj2 = this.f5736n;
        return iHashCode ^ (obj2 != null ? obj2.hashCode() : 0);
    }

    @Override // java.util.Map.Entry
    public final Object setValue(Object obj) {
        if (obj == null && !this.f5735m) {
            throw new NullPointerException("value == null");
        }
        Object obj2 = this.f5736n;
        this.f5736n = obj;
        return obj2;
    }

    public final String toString() {
        return this.f5734l + "=" + this.f5736n;
    }

    public k(boolean z2, k kVar, Object obj, k kVar2, k kVar3) {
        this.f5729e = kVar;
        this.f5734l = obj;
        this.f5735m = z2;
        this.f5737o = 1;
        this.f5732j = kVar2;
        this.f5733k = kVar3;
        kVar3.f5732j = this;
        kVar2.f5733k = this;
    }
}
