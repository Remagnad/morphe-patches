package com.honeyspace.data.db;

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
import k3.f;
import qh.a;
import w8.c0;
import w8.d;
import w8.i;

/* JADX INFO: loaded from: classes.dex */
public final class SpaceDB_Impl extends SpaceDB {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public volatile c0 f6205m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public volatile d f6206n;

    @Override // f3.d0
    public final u e() {
        return new u(this, new HashMap(0), new HashMap(0), ParserConstants.TAG_ITEM, "item_group", "item_style", "item_group_style", "multi_display_position");
    }

    @Override // f3.d0
    public final f f(k kVar) {
        k0 k0Var = new k0(kVar, new i(this, 2, 2), "56a2d28aafec158d2701338f7d7b5934", "bc910dcb61f736809769b200f103bac8");
        c cVarA = k3.d.a(kVar.f10227a);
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
        map.put(c0.class, Collections.emptyList());
        map.put(d.class, Collections.emptyList());
        return map;
    }

    @Override // com.honeyspace.data.db.SpaceDB
    public final d r() {
        d dVar;
        if (this.f6206n != null) {
            return this.f6206n;
        }
        synchronized (this) {
            if (this.f6206n == null) {
                this.f6206n = new d(this);
            }
            dVar = this.f6206n;
        }
        return dVar;
    }

    @Override // com.honeyspace.data.db.SpaceDB
    public final c0 s() {
        c0 c0Var;
        if (this.f6205m != null) {
            return this.f6205m;
        }
        synchronized (this) {
            if (this.f6205m == null) {
                this.f6205m = new c0(this);
            }
            c0Var = this.f6205m;
        }
        return c0Var;
    }
}
