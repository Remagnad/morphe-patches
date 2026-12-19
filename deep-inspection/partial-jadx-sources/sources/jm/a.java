package jm;

import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import q7.d0;
import xn.s;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends s {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final HashSet f15749l = new HashSet();

    static {
        Map mapEmptyMap = Collections.emptyMap();
        Map mapEmptyMap2 = Collections.emptyMap();
        uh.a.i(mapEmptyMap, "numbersOfLatencySampledSpans");
        Map mapUnmodifiableMap = Collections.unmodifiableMap(new HashMap(mapEmptyMap));
        uh.a.i(mapEmptyMap2, "numbersOfErrorSampledSpans");
        Map mapUnmodifiableMap2 = Collections.unmodifiableMap(new HashMap(mapEmptyMap2));
        if (mapUnmodifiableMap == null) {
            throw new NullPointerException("Null numbersOfLatencySampledSpans");
        }
        if (mapUnmodifiableMap2 == null) {
            throw new NullPointerException("Null numbersOfErrorSampledSpans");
        }
    }

    @Override // xn.s
    public final void Z(d0 d0Var) {
        if (d0Var == null) {
            throw new NullPointerException("spanNames");
        }
        synchronized (this.f15749l) {
            this.f15749l.addAll(d0Var);
        }
    }
}
