package com.honeyspace.data.db;

import f3.d0;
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
import w8.h0;
import w8.i;

/* JADX INFO: loaded from: classes.dex */
public final class SpaceListDB_Impl extends SpaceListDB {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public volatile h0 f6207m;

    @Override // f3.d0
    public final u e() {
        return new u(this, new HashMap(0), new HashMap(0), "space");
    }

    @Override // f3.d0
    public final f f(k kVar) {
        k0 k0Var = new k0(kVar, new i(this, 1, 3), "5755316b02ed9e93787822423d03314f", "dffa626934a13e546a80b3f334a7c3ca");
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
        map.put(h0.class, Collections.emptyList());
        return map;
    }

    @Override // com.honeyspace.data.db.SpaceListDB
    public final h0 r() {
        h0 h0Var;
        if (this.f6207m != null) {
            return this.f6207m;
        }
        synchronized (this) {
            if (this.f6207m == null) {
                this.f6207m = new h0((d0) this);
            }
            h0Var = this.f6207m;
        }
        return h0Var;
    }
}
