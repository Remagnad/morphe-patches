package kotlin.jvm.internal;

import java.util.List;
import jc.q1;

/* JADX INFO: loaded from: classes2.dex */
public final class c0 implements bn.p {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final bn.d f16607e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final List f16608h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f16609i;

    public c0(e eVar, List list) {
        gi.k.m(list, "arguments");
        this.f16607e = eVar;
        this.f16608h = list;
        this.f16609i = 0;
    }

    public final String a(boolean z2) {
        String name;
        bn.d dVar = this.f16607e;
        bn.c cVar = dVar instanceof bn.c ? (bn.c) dVar : null;
        Class clsE = cVar != null ? tm.a.E(cVar) : null;
        int i6 = this.f16609i;
        if (clsE == null) {
            name = dVar.toString();
        } else if ((i6 & 4) != 0) {
            name = "kotlin.Nothing";
        } else if (clsE.isArray()) {
            if (gi.k.d(clsE, boolean[].class)) {
                name = "kotlin.BooleanArray";
            } else if (gi.k.d(clsE, char[].class)) {
                name = "kotlin.CharArray";
            } else if (gi.k.d(clsE, byte[].class)) {
                name = "kotlin.ByteArray";
            } else if (gi.k.d(clsE, short[].class)) {
                name = "kotlin.ShortArray";
            } else if (gi.k.d(clsE, int[].class)) {
                name = "kotlin.IntArray";
            } else if (gi.k.d(clsE, float[].class)) {
                name = "kotlin.FloatArray";
            } else if (gi.k.d(clsE, long[].class)) {
                name = "kotlin.LongArray";
            } else {
                name = gi.k.d(clsE, double[].class) ? "kotlin.DoubleArray" : "kotlin.Array";
            }
        } else if (z2 && clsE.isPrimitive()) {
            gi.k.k(dVar, "null cannot be cast to non-null type kotlin.reflect.KClass<*>");
            name = tm.a.F((bn.c) dVar).getName();
        } else {
            name = clsE.getName();
        }
        return com.honeyspace.ui.common.parser.a.k(name, this.f16608h.isEmpty() ? "" : nm.m.M0(this.f16608h, ", ", "<", ">", new q1(18, this), 24), (i6 & 1) != 0 ? "?" : "");
    }

    public final boolean equals(Object obj) {
        if (obj instanceof c0) {
            c0 c0Var = (c0) obj;
            if (gi.k.d(this.f16607e, c0Var.f16607e)) {
                if (gi.k.d(this.f16608h, c0Var.f16608h) && gi.k.d(null, null) && this.f16609i == c0Var.f16609i) {
                    return true;
                }
            }
        }
        return false;
    }

    public final int hashCode() {
        return Integer.hashCode(this.f16609i) + com.honeyspace.ui.common.parser.a.d(this.f16608h, this.f16607e.hashCode() * 31, 31);
    }

    public final String toString() {
        return a(false) + " (Kotlin reflection is not available)";
    }
}
