package com.google.gson.internal;

import java.io.Serializable;
import java.util.AbstractMap;
import java.util.Comparator;
import java.util.Map;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public final class l extends AbstractMap implements Serializable {

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final k0.i f5738o = new k0.i(5);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Comparator f5739e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final boolean f5740h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public k f5741i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f5742j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f5743k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final k f5744l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public i f5745m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public i f5746n;

    public l(boolean z2) {
        k0.i iVar = f5738o;
        this.f5742j = 0;
        this.f5743k = 0;
        this.f5739e = iVar;
        this.f5740h = z2;
        this.f5744l = new k(z2);
    }

    public final k a(Object obj, boolean z2) {
        int iCompareTo;
        k kVar;
        k kVar2 = this.f5741i;
        k0.i iVar = f5738o;
        Comparator comparator = this.f5739e;
        if (kVar2 != null) {
            Comparable comparable = comparator == iVar ? (Comparable) obj : null;
            while (true) {
                Object obj2 = kVar2.f5734l;
                iCompareTo = comparable != null ? comparable.compareTo(obj2) : comparator.compare(obj, obj2);
                if (iCompareTo == 0) {
                    return kVar2;
                }
                k kVar3 = iCompareTo < 0 ? kVar2.f5730h : kVar2.f5731i;
                if (kVar3 == null) {
                    break;
                }
                kVar2 = kVar3;
            }
        } else {
            iCompareTo = 0;
        }
        if (!z2) {
            return null;
        }
        k kVar4 = this.f5744l;
        if (kVar2 != null) {
            kVar = new k(this.f5740h, kVar2, obj, kVar4, kVar4.f5733k);
            if (iCompareTo < 0) {
                kVar2.f5730h = kVar;
            } else {
                kVar2.f5731i = kVar;
            }
            c(kVar2, true);
        } else {
            if (comparator == iVar && !(obj instanceof Comparable)) {
                throw new ClassCastException(obj.getClass().getName().concat(" is not Comparable"));
            }
            kVar = new k(this.f5740h, kVar2, obj, kVar4, kVar4.f5733k);
            this.f5741i = kVar;
        }
        this.f5742j++;
        this.f5743k++;
        return kVar;
    }

    public final k b(Map.Entry entry) {
        k kVarA;
        Object key = entry.getKey();
        boolean z2 = false;
        if (key != null) {
            try {
                kVarA = a(key, false);
            } catch (ClassCastException unused) {
                kVarA = null;
            }
        } else {
            kVarA = null;
        }
        if (kVarA != null) {
            Object obj = kVarA.f5736n;
            Object value = entry.getValue();
            if (obj == value || (obj != null && obj.equals(value))) {
                z2 = true;
            }
        }
        if (z2) {
            return kVarA;
        }
        return null;
    }

    public final void c(k kVar, boolean z2) {
        while (kVar != null) {
            k kVar2 = kVar.f5730h;
            k kVar3 = kVar.f5731i;
            int i6 = kVar2 != null ? kVar2.f5737o : 0;
            int i10 = kVar3 != null ? kVar3.f5737o : 0;
            int i11 = i6 - i10;
            if (i11 == -2) {
                k kVar4 = kVar3.f5730h;
                k kVar5 = kVar3.f5731i;
                int i12 = (kVar4 != null ? kVar4.f5737o : 0) - (kVar5 != null ? kVar5.f5737o : 0);
                if (i12 == -1 || (i12 == 0 && !z2)) {
                    f(kVar);
                } else {
                    g(kVar3);
                    f(kVar);
                }
                if (z2) {
                    return;
                }
            } else if (i11 == 2) {
                k kVar6 = kVar2.f5730h;
                k kVar7 = kVar2.f5731i;
                int i13 = (kVar6 != null ? kVar6.f5737o : 0) - (kVar7 != null ? kVar7.f5737o : 0);
                if (i13 == 1 || (i13 == 0 && !z2)) {
                    g(kVar);
                } else {
                    f(kVar2);
                    g(kVar);
                }
                if (z2) {
                    return;
                }
            } else if (i11 == 0) {
                kVar.f5737o = i6 + 1;
                if (z2) {
                    return;
                }
            } else {
                kVar.f5737o = Math.max(i6, i10) + 1;
                if (!z2) {
                    return;
                }
            }
            kVar = kVar.f5729e;
        }
    }

    @Override // java.util.AbstractMap, java.util.Map
    public final void clear() {
        this.f5741i = null;
        this.f5742j = 0;
        this.f5743k++;
        k kVar = this.f5744l;
        kVar.f5733k = kVar;
        kVar.f5732j = kVar;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public final boolean containsKey(Object obj) {
        k kVarA;
        if (obj != null) {
            try {
                kVarA = a(obj, false);
            } catch (ClassCastException unused) {
                kVarA = null;
            }
        } else {
            kVarA = null;
        }
        return kVarA != null;
    }

    public final void d(k kVar, boolean z2) {
        k kVar2;
        k kVar3;
        int i6;
        if (z2) {
            k kVar4 = kVar.f5733k;
            kVar4.f5732j = kVar.f5732j;
            kVar.f5732j.f5733k = kVar4;
        }
        k kVar5 = kVar.f5730h;
        k kVar6 = kVar.f5731i;
        k kVar7 = kVar.f5729e;
        int i10 = 0;
        if (kVar5 == null || kVar6 == null) {
            if (kVar5 != null) {
                e(kVar, kVar5);
                kVar.f5730h = null;
            } else if (kVar6 != null) {
                e(kVar, kVar6);
                kVar.f5731i = null;
            } else {
                e(kVar, null);
            }
            c(kVar7, false);
            this.f5742j--;
            this.f5743k++;
            return;
        }
        if (kVar5.f5737o > kVar6.f5737o) {
            k kVar8 = kVar5.f5731i;
            while (true) {
                k kVar9 = kVar8;
                kVar3 = kVar5;
                kVar5 = kVar9;
                if (kVar5 == null) {
                    break;
                } else {
                    kVar8 = kVar5.f5731i;
                }
            }
        } else {
            k kVar10 = kVar6.f5730h;
            while (true) {
                kVar2 = kVar6;
                kVar6 = kVar10;
                if (kVar6 == null) {
                    break;
                } else {
                    kVar10 = kVar6.f5730h;
                }
            }
            kVar3 = kVar2;
        }
        d(kVar3, false);
        k kVar11 = kVar.f5730h;
        if (kVar11 != null) {
            i6 = kVar11.f5737o;
            kVar3.f5730h = kVar11;
            kVar11.f5729e = kVar3;
            kVar.f5730h = null;
        } else {
            i6 = 0;
        }
        k kVar12 = kVar.f5731i;
        if (kVar12 != null) {
            i10 = kVar12.f5737o;
            kVar3.f5731i = kVar12;
            kVar12.f5729e = kVar3;
            kVar.f5731i = null;
        }
        kVar3.f5737o = Math.max(i6, i10) + 1;
        e(kVar, kVar3);
    }

    public final void e(k kVar, k kVar2) {
        k kVar3 = kVar.f5729e;
        kVar.f5729e = null;
        if (kVar2 != null) {
            kVar2.f5729e = kVar3;
        }
        if (kVar3 == null) {
            this.f5741i = kVar2;
        } else if (kVar3.f5730h == kVar) {
            kVar3.f5730h = kVar2;
        } else {
            kVar3.f5731i = kVar2;
        }
    }

    @Override // java.util.AbstractMap, java.util.Map
    public final Set entrySet() {
        i iVar = this.f5745m;
        if (iVar != null) {
            return iVar;
        }
        i iVar2 = new i(this, 0);
        this.f5745m = iVar2;
        return iVar2;
    }

    public final void f(k kVar) {
        k kVar2 = kVar.f5730h;
        k kVar3 = kVar.f5731i;
        k kVar4 = kVar3.f5730h;
        k kVar5 = kVar3.f5731i;
        kVar.f5731i = kVar4;
        if (kVar4 != null) {
            kVar4.f5729e = kVar;
        }
        e(kVar, kVar3);
        kVar3.f5730h = kVar;
        kVar.f5729e = kVar3;
        int iMax = Math.max(kVar2 != null ? kVar2.f5737o : 0, kVar4 != null ? kVar4.f5737o : 0) + 1;
        kVar.f5737o = iMax;
        kVar3.f5737o = Math.max(iMax, kVar5 != null ? kVar5.f5737o : 0) + 1;
    }

    public final void g(k kVar) {
        k kVar2 = kVar.f5730h;
        k kVar3 = kVar.f5731i;
        k kVar4 = kVar2.f5730h;
        k kVar5 = kVar2.f5731i;
        kVar.f5730h = kVar5;
        if (kVar5 != null) {
            kVar5.f5729e = kVar;
        }
        e(kVar, kVar2);
        kVar2.f5731i = kVar;
        kVar.f5729e = kVar2;
        int iMax = Math.max(kVar3 != null ? kVar3.f5737o : 0, kVar5 != null ? kVar5.f5737o : 0) + 1;
        kVar.f5737o = iMax;
        kVar2.f5737o = Math.max(iMax, kVar4 != null ? kVar4.f5737o : 0) + 1;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public final Object get(Object obj) {
        k kVarA;
        if (obj != null) {
            try {
                kVarA = a(obj, false);
            } catch (ClassCastException unused) {
                kVarA = null;
            }
        } else {
            kVarA = null;
        }
        if (kVarA != null) {
            return kVarA.f5736n;
        }
        return null;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public final Set keySet() {
        i iVar = this.f5746n;
        if (iVar != null) {
            return iVar;
        }
        i iVar2 = new i(this, 1);
        this.f5746n = iVar2;
        return iVar2;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public final Object put(Object obj, Object obj2) {
        if (obj == null) {
            throw new NullPointerException("key == null");
        }
        if (obj2 == null && !this.f5740h) {
            throw new NullPointerException("value == null");
        }
        k kVarA = a(obj, true);
        Object obj3 = kVarA.f5736n;
        kVarA.f5736n = obj2;
        return obj3;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public final Object remove(Object obj) {
        k kVarA;
        if (obj != null) {
            try {
                kVarA = a(obj, false);
            } catch (ClassCastException unused) {
                kVarA = null;
            }
        } else {
            kVarA = null;
        }
        if (kVarA != null) {
            d(kVarA, true);
        }
        if (kVarA != null) {
            return kVarA.f5736n;
        }
        return null;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public final int size() {
        return this.f5742j;
    }
}
