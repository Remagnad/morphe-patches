package com.google.gson.internal;

import com.google.gson.a0;
import com.google.gson.b0;
import com.google.gson.reflect.TypeToken;
import java.io.IOException;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class Excluder implements b0, Cloneable {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final Excluder f5599l = new Excluder();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public double f5600e = -1.0d;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f5601h = 136;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final boolean f5602i = true;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final List f5603j = Collections.emptyList();

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final List f5604k = Collections.emptyList();

    public static boolean e(Class cls) {
        if (Enum.class.isAssignableFrom(cls)) {
            return false;
        }
        if ((cls.getModifiers() & 8) != 0) {
            return false;
        }
        return cls.isAnonymousClass() || cls.isLocalClass();
    }

    @Override // com.google.gson.b0
    public final a0 a(final com.google.gson.j jVar, final TypeToken typeToken) {
        final boolean z2;
        final boolean z3;
        boolean zC = c(typeToken.getRawType());
        if (zC) {
            z2 = true;
        } else {
            d(true);
            z2 = false;
        }
        if (zC) {
            z3 = true;
        } else {
            d(false);
            z3 = false;
        }
        if (z2 || z3) {
            return new a0() { // from class: com.google.gson.internal.Excluder.1

                /* JADX INFO: renamed from: a, reason: collision with root package name */
                public a0 f5605a;

                @Override // com.google.gson.a0
                public final Object b(c8.a aVar) throws IOException {
                    if (z3) {
                        aVar.x0();
                        return null;
                    }
                    a0 a0VarE = this.f5605a;
                    if (a0VarE == null) {
                        a0VarE = jVar.e(Excluder.this, typeToken);
                        this.f5605a = a0VarE;
                    }
                    return a0VarE.b(aVar);
                }

                @Override // com.google.gson.a0
                public final void c(c8.b bVar, Object obj) throws IOException {
                    if (z2) {
                        bVar.e0();
                        return;
                    }
                    a0 a0VarE = this.f5605a;
                    if (a0VarE == null) {
                        a0VarE = jVar.e(Excluder.this, typeToken);
                        this.f5605a = a0VarE;
                    }
                    a0VarE.c(bVar, obj);
                }
            };
        }
        return null;
    }

    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public final Excluder clone() {
        try {
            return (Excluder) super.clone();
        } catch (CloneNotSupportedException e3) {
            throw new AssertionError(e3);
        }
    }

    /* JADX WARN: Code duplicated, block: B:17:0x003a  */
    public final boolean c(Class cls) {
        boolean z2;
        if (this.f5600e != -1.0d && !f((z7.c) cls.getAnnotation(z7.c.class), (z7.d) cls.getAnnotation(z7.d.class))) {
            return true;
        }
        if (!this.f5602i) {
            if (cls.isMemberClass()) {
                if ((cls.getModifiers() & 8) != 0) {
                    z2 = false;
                } else {
                    z2 = true;
                }
            } else {
                z2 = false;
            }
            if (z2) {
                return true;
            }
        }
        return e(cls);
    }

    public final void d(boolean z2) {
        Iterator it = (z2 ? this.f5603j : this.f5604k).iterator();
        if (it.hasNext()) {
            android.support.v4.media.e.w(it.next());
            throw null;
        }
    }

    /* JADX WARN: Code duplicated, block: B:15:0x0023  */
    /* JADX WARN: Code duplicated, block: B:8:0x0011  */
    public final boolean f(z7.c cVar, z7.d dVar) {
        boolean z2;
        boolean z3;
        if (cVar != null) {
            if (this.f5600e >= cVar.value()) {
                z2 = true;
            } else {
                z2 = false;
            }
        } else {
            z2 = true;
        }
        if (!z2) {
            return false;
        }
        if (dVar != null) {
            if (this.f5600e < dVar.value()) {
                z3 = true;
            } else {
                z3 = false;
            }
        } else {
            z3 = true;
        }
        return z3;
    }
}
