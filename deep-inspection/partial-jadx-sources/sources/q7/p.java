package q7;

import com.android.systemui.shared.system.QuickStepContract;
import java.io.Serializable;
import java.util.Collection;
import java.util.Map;
import java.util.Set;
import javax.inject.Provider;

/* JADX INFO: loaded from: classes.dex */
public abstract class p implements Map, Serializable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public transient f0 f20762e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public transient g0 f20763h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public transient h0 f20764i;

    public static i0 a(String str, Provider provider, String str2, Provider provider2, String str3, Provider provider3, String str4, Provider provider4) {
        k9.c.h(str, provider);
        k9.c.h(str2, provider2);
        k9.c.h(str3, provider3);
        k9.c.h(str4, provider4);
        return i0.b(4, new Object[]{str, provider, str2, provider2, str3, provider3, str4, provider4});
    }

    @Override // java.util.Map
    public final void clear() {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.Map
    public final boolean containsKey(Object obj) {
        return get(obj) != null;
    }

    @Override // java.util.Map
    public final boolean containsValue(Object obj) {
        h0 h0Var = this.f20764i;
        if (h0Var == null) {
            i0 i0Var = (i0) this;
            h0 h0Var2 = new h0(i0Var.f20737k, 1, i0Var.f20738l);
            this.f20764i = h0Var2;
            h0Var = h0Var2;
        }
        return h0Var.contains(obj);
    }

    @Override // java.util.Map
    public final Set entrySet() {
        f0 f0Var = this.f20762e;
        if (f0Var != null) {
            return f0Var;
        }
        i0 i0Var = (i0) this;
        f0 f0Var2 = new f0(i0Var, i0Var.f20737k, i0Var.f20738l);
        this.f20762e = f0Var2;
        return f0Var2;
    }

    @Override // java.util.Map
    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof Map) {
            return entrySet().equals(((Map) obj).entrySet());
        }
        return false;
    }

    @Override // java.util.Map
    public abstract Object get(Object obj);

    @Override // java.util.Map
    public final Object getOrDefault(Object obj, Object obj2) {
        Object obj3 = get(obj);
        return obj3 != null ? obj3 : obj2;
    }

    @Override // java.util.Map
    public final int hashCode() {
        f0 f0Var = this.f20762e;
        if (f0Var == null) {
            i0 i0Var = (i0) this;
            f0 f0Var2 = new f0(i0Var, i0Var.f20737k, i0Var.f20738l);
            this.f20762e = f0Var2;
            f0Var = f0Var2;
        }
        return k9.c.i0(f0Var);
    }

    @Override // java.util.Map
    public final boolean isEmpty() {
        return ((i0) this).f20738l == 0;
    }

    @Override // java.util.Map
    public final Set keySet() {
        g0 g0Var = this.f20763h;
        if (g0Var != null) {
            return g0Var;
        }
        i0 i0Var = (i0) this;
        g0 g0Var2 = new g0(i0Var, new h0(i0Var.f20737k, 0, i0Var.f20738l));
        this.f20763h = g0Var2;
        return g0Var2;
    }

    @Override // java.util.Map
    public final Object put(Object obj, Object obj2) {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.Map
    public final void putAll(Map map) {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.Map
    public final Object remove(Object obj) {
        throw new UnsupportedOperationException();
    }

    public final String toString() {
        int i6 = ((i0) this).f20738l;
        k9.c.i(i6, "size");
        StringBuilder sb2 = new StringBuilder((int) Math.min(((long) i6) * 8, QuickStepContract.SYSUI_STATE_NOTIFICATION_PANEL_VISIBLE));
        sb2.append('{');
        boolean z2 = true;
        for (Map.Entry entry : (f0) entrySet()) {
            if (!z2) {
                sb2.append(", ");
            }
            sb2.append(entry.getKey());
            sb2.append('=');
            sb2.append(entry.getValue());
            z2 = false;
        }
        sb2.append('}');
        return sb2.toString();
    }

    @Override // java.util.Map
    public final Collection values() {
        h0 h0Var = this.f20764i;
        if (h0Var != null) {
            return h0Var;
        }
        i0 i0Var = (i0) this;
        h0 h0Var2 = new h0(i0Var.f20737k, 1, i0Var.f20738l);
        this.f20764i = h0Var2;
        return h0Var2;
    }
}
