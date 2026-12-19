package androidx.datastore.preferences.protobuf;

import java.nio.charset.Charset;
import java.util.Arrays;
import java.util.Collections;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public final class o0 extends LinkedHashMap {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final o0 f1835h;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f1836e;

    static {
        o0 o0Var = new o0();
        f1835h = o0Var;
        o0Var.f1836e = false;
    }

    public o0() {
        this.f1836e = true;
    }

    public final void a() {
        if (!this.f1836e) {
            throw new UnsupportedOperationException();
        }
    }

    public final o0 b() {
        return isEmpty() ? new o0() : new o0(this);
    }

    @Override // java.util.LinkedHashMap, java.util.HashMap, java.util.AbstractMap, java.util.Map
    public final void clear() {
        a();
        super.clear();
    }

    @Override // java.util.LinkedHashMap, java.util.HashMap, java.util.AbstractMap, java.util.Map
    public final Set entrySet() {
        return isEmpty() ? Collections.emptySet() : super.entrySet();
    }

    @Override // java.util.AbstractMap, java.util.Map
    public final boolean equals(Object obj) {
        boolean z2;
        if (!(obj instanceof Map)) {
            return false;
        }
        Map map = (Map) obj;
        if (this != map) {
            if (size() == map.size()) {
                Iterator it = entrySet().iterator();
                while (true) {
                    if (it.hasNext()) {
                        Map.Entry entry = (Map.Entry) it.next();
                        if (map.containsKey(entry.getKey())) {
                            Object value = entry.getValue();
                            Object obj2 = map.get(entry.getKey());
                            if (!(((value instanceof byte[]) && (obj2 instanceof byte[])) ? Arrays.equals((byte[]) value, (byte[]) obj2) : value.equals(obj2))) {
                            }
                        }
                    } else {
                        z2 = true;
                    }
                }
            }
            z2 = false;
        } else {
            z2 = true;
        }
        return z2;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public final int hashCode() {
        int iHashCode;
        int i6 = 0;
        for (Map.Entry entry : entrySet()) {
            Object key = entry.getKey();
            int iHashCode2 = 1;
            if (key instanceof byte[]) {
                byte[] bArr = (byte[]) key;
                Charset charset = b0.f1730a;
                int length = bArr.length;
                iHashCode = length;
                for (int i10 = 0; i10 < 0 + length; i10++) {
                    iHashCode = (iHashCode * 31) + bArr[i10];
                }
                if (iHashCode == 0) {
                    iHashCode = 1;
                }
            } else {
                iHashCode = key.hashCode();
            }
            Object value = entry.getValue();
            if (value instanceof byte[]) {
                byte[] bArr2 = (byte[]) value;
                Charset charset2 = b0.f1730a;
                int length2 = bArr2.length;
                int i11 = length2;
                for (int i12 = 0; i12 < 0 + length2; i12++) {
                    i11 = (i11 * 31) + bArr2[i12];
                }
                if (i11 != 0) {
                    iHashCode2 = i11;
                }
            } else {
                iHashCode2 = value.hashCode();
            }
            i6 += iHashCode2 ^ iHashCode;
        }
        return i6;
    }

    @Override // java.util.HashMap, java.util.AbstractMap, java.util.Map
    public final Object put(Object obj, Object obj2) {
        a();
        Charset charset = b0.f1730a;
        obj.getClass();
        obj2.getClass();
        return super.put(obj, obj2);
    }

    @Override // java.util.HashMap, java.util.AbstractMap, java.util.Map
    public final void putAll(Map map) {
        a();
        for (Object obj : map.keySet()) {
            Charset charset = b0.f1730a;
            obj.getClass();
            map.get(obj).getClass();
        }
        super.putAll(map);
    }

    @Override // java.util.HashMap, java.util.AbstractMap, java.util.Map
    public final Object remove(Object obj) {
        a();
        return super.remove(obj);
    }

    public o0(Map map) {
        super(map);
        this.f1836e = true;
    }
}
