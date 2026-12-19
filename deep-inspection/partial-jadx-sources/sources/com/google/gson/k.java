package com.google.gson;

import com.google.gson.internal.Excluder;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.LinkedList;

/* JADX INFO: loaded from: classes.dex */
public final class k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public Excluder f5782a = Excluder.f5599l;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final r f5783b = t.f5800e;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final a f5784c = h.f5597e;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final HashMap f5785d = new HashMap();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ArrayList f5786e = new ArrayList();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final ArrayList f5787f = new ArrayList();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f5788g = 2;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f5789h = 2;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final boolean f5790i = true;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f5791j = false;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final boolean f5792k = true;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final u f5793l = y.f5802e;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final v f5794m = y.f5803h;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final LinkedList f5795n = new LinkedList();

    public final j a() {
        int i6;
        b0 b0VarA;
        b0 b0VarA2;
        ArrayList arrayList = this.f5786e;
        int size = arrayList.size();
        ArrayList arrayList2 = this.f5787f;
        ArrayList arrayList3 = new ArrayList(arrayList2.size() + size + 3);
        arrayList3.addAll(arrayList);
        Collections.reverse(arrayList3);
        ArrayList arrayList4 = new ArrayList(arrayList2);
        Collections.reverse(arrayList4);
        arrayList3.addAll(arrayList4);
        boolean z2 = com.google.gson.internal.sql.b.f5760a;
        com.google.gson.internal.bind.a aVar = com.google.gson.internal.bind.b.f5668b;
        int i10 = this.f5788g;
        if (i10 != 2 && (i6 = this.f5789h) != 2) {
            b0 b0VarA3 = aVar.a(i10, i6);
            if (z2) {
                b0VarA = com.google.gson.internal.sql.b.f5762c.a(i10, i6);
                b0VarA2 = com.google.gson.internal.sql.b.f5761b.a(i10, i6);
            } else {
                b0VarA = null;
                b0VarA2 = null;
            }
            arrayList3.add(b0VarA3);
            if (z2) {
                arrayList3.add(b0VarA);
                arrayList3.add(b0VarA2);
            }
        }
        return new j(this.f5782a, this.f5784c, new HashMap(this.f5785d), this.f5790i, this.f5791j, this.f5792k, this.f5783b, new ArrayList(arrayList), new ArrayList(arrayList2), arrayList3, this.f5793l, this.f5794m, new ArrayList(this.f5795n));
    }

    public final void b() {
        if (Double.isNaN(1.0d)) {
            throw new IllegalArgumentException("Invalid version: 1.0");
        }
        Excluder excluderClone = this.f5782a.clone();
        excluderClone.f5600e = 1.0d;
        this.f5782a = excluderClone;
    }
}
