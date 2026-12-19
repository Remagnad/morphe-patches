package com.honeyspace.ui.honeypots.tasklist.data.db;

import f3.k;
import f3.k0;
import f3.u;
import fe.g;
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
import w8.i;

/* JADX INFO: loaded from: classes2.dex */
public final class TaskLockDB_Impl extends TaskLockDB {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public volatile g f7273m;

    @Override // f3.d0
    public final u e() {
        return new u(this, new HashMap(0), new HashMap(0), "tasklock");
    }

    @Override // f3.d0
    public final f f(k kVar) {
        k0 k0Var = new k0(kVar, new i(this, 1, 5), "0ad6a9f669371fe9c0d70172c892e6a0", "ba4c5ca958f53a9cec531436af774708");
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
        map.put(g.class, Collections.emptyList());
        return map;
    }

    @Override // com.honeyspace.ui.honeypots.tasklist.data.db.TaskLockDB
    public final g r() {
        g gVar;
        if (this.f7273m != null) {
            return this.f7273m;
        }
        synchronized (this) {
            if (this.f7273m == null) {
                this.f7273m = new g(this);
            }
            gVar = this.f7273m;
        }
        return gVar;
    }
}
