package com.samsung.app.honeyspace.edge.appsedge.data.db;

import com.honeyspace.common.constants.ParserConstants;
import f3.k;
import f3.k0;
import f3.u;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import k3.c;
import k3.d;
import k3.f;
import qh.a;
import ui.b;
import ui.h;
import w8.i;

/* JADX INFO: loaded from: classes2.dex */
public final class AppsEdgeDatabase_Impl extends AppsEdgeDatabase {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public volatile h f7750m;

    @Override // f3.d0
    public final u e() {
        return new u(this, new HashMap(0), new HashMap(0), ParserConstants.TAG_ITEM);
    }

    @Override // f3.d0
    public final f f(k kVar) {
        k0 k0Var = new k0(kVar, new i(this, 2, 6), "b38b67d1dc49b08eacc8a35dc75ecc73", "7d58f9c55ccb7be7654184096349be56");
        c cVarA = d.a(kVar.f10227a);
        cVarA.f16047b = kVar.f10228b;
        cVarA.f16048c = k0Var;
        return ((a) kVar.f10229c).r(cVarA.a());
    }

    @Override // f3.d0
    public final List g(LinkedHashMap linkedHashMap) {
        return Arrays.asList(new vi.a[0]);
    }

    @Override // f3.d0
    public final Set i() {
        return new HashSet();
    }

    @Override // f3.d0
    public final Map j() {
        HashMap map = new HashMap();
        map.put(b.class, Collections.emptyList());
        return map;
    }

    @Override // com.samsung.app.honeyspace.edge.appsedge.data.db.AppsEdgeDatabase
    public final b r() {
        h hVar;
        if (this.f7750m != null) {
            return this.f7750m;
        }
        synchronized (this) {
            if (this.f7750m == null) {
                this.f7750m = new h(this);
            }
            hVar = this.f7750m;
        }
        return hVar;
    }
}
