package com.samsung.app.honeyspace.edge.fromrecent.database;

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
import mk.b;
import qh.a;
import w8.i;

/* JADX INFO: loaded from: classes2.dex */
public final class MostUsedAppsDatabase_Impl extends MostUsedAppsDatabase {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public volatile b f8016m;

    @Override // f3.d0
    public final u e() {
        return new u(this, new HashMap(0), new HashMap(0), "apps");
    }

    @Override // f3.d0
    public final f f(k kVar) {
        k0 k0Var = new k0(kVar, new i(this, 1, 7), "137d8d169a591e01e0c1dbcec416e2b5", "c70b8244f87038e2228c4085e781dd00");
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
        map.put(mk.a.class, Collections.emptyList());
        return map;
    }

    @Override // com.samsung.app.honeyspace.edge.fromrecent.database.MostUsedAppsDatabase
    public final mk.a r() {
        b bVar;
        if (this.f8016m != null) {
            return this.f8016m;
        }
        synchronized (this) {
            if (this.f8016m == null) {
                this.f8016m = new b(this);
            }
            bVar = this.f8016m;
        }
        return bVar;
    }
}
