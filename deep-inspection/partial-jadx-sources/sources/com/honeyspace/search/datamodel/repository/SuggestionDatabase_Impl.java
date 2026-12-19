package com.honeyspace.search.datamodel.repository;

import com.samsung.android.honeyboard.plugins.board.BoardRequestInfo;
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
import w8.i;

/* JADX INFO: loaded from: classes.dex */
public final class SuggestionDatabase_Impl extends SuggestionDatabase {
    @Override // f3.d0
    public final u e() {
        return new u(this, new HashMap(0), new HashMap(0), BoardRequestInfo.VALUE_BOARD_SEARCH_PREVIEW_TYPE_SUGGESTION, "request_time");
    }

    @Override // f3.d0
    public final f f(k kVar) {
        k0 k0Var = new k0(kVar, new i(this, 0, 4), "660e6e1aa177ebe5e5550ea67595febb", "0aea369c7e9038ba8c6e63a26fedd219");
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
        map.put(k9.c.class, Collections.emptyList());
        map.put(k9.a.class, Collections.emptyList());
        return map;
    }
}
