package com.google.gson.internal.bind;

import com.google.gson.a0;
import com.google.gson.b0;
import com.google.gson.internal.l;
import com.google.gson.j;
import com.google.gson.reflect.TypeToken;
import com.google.gson.u;
import com.google.gson.y;
import com.google.gson.z;
import java.io.IOException;
import java.io.Serializable;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class ObjectTypeAdapter extends a0 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final b0 f5635c = new AnonymousClass1(y.f5802e);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final j f5636a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final z f5637b;

    /* JADX INFO: renamed from: com.google.gson.internal.bind.ObjectTypeAdapter$1, reason: invalid class name */
    class AnonymousClass1 implements b0 {

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final /* synthetic */ z f5638e;

        public AnonymousClass1(u uVar) {
            this.f5638e = uVar;
        }

        @Override // com.google.gson.b0
        public final a0 a(j jVar, TypeToken typeToken) {
            if (typeToken.getRawType() == Object.class) {
                return new ObjectTypeAdapter(jVar, this.f5638e);
            }
            return null;
        }
    }

    public ObjectTypeAdapter(j jVar, z zVar) {
        this.f5636a = jVar;
        this.f5637b = zVar;
    }

    public static b0 d(u uVar) {
        return uVar == y.f5802e ? f5635c : new AnonymousClass1(uVar);
    }

    public static Serializable f(c8.a aVar, int i6) throws IOException {
        if (i6 == 0) {
            throw null;
        }
        int i10 = i6 - 1;
        if (i10 == 0) {
            aVar.N();
            return new ArrayList();
        }
        if (i10 != 2) {
            return null;
        }
        aVar.U();
        return new l(true);
    }

    @Override // com.google.gson.a0
    public final Object b(c8.a aVar) throws IOException {
        int iR0 = aVar.r0();
        Object objF = f(aVar, iR0);
        if (objF == null) {
            return e(aVar, iR0);
        }
        ArrayDeque arrayDeque = new ArrayDeque();
        while (true) {
            if (aVar.e0()) {
                String strL0 = objF instanceof Map ? aVar.l0() : null;
                int iR1 = aVar.r0();
                Serializable serializableF = f(aVar, iR1);
                boolean z2 = serializableF != null;
                Serializable serializableE = serializableF == null ? e(aVar, iR1) : serializableF;
                if (objF instanceof List) {
                    ((List) objF).add(serializableE);
                } else {
                    ((Map) objF).put(strL0, serializableE);
                }
                if (z2) {
                    arrayDeque.addLast(objF);
                    objF = serializableE;
                }
            } else {
                if (objF instanceof List) {
                    aVar.a0();
                } else {
                    aVar.b0();
                }
                if (arrayDeque.isEmpty()) {
                    return objF;
                }
                objF = arrayDeque.removeLast();
            }
        }
    }

    @Override // com.google.gson.a0
    public final void c(c8.b bVar, Object obj) throws IOException {
        if (obj == null) {
            bVar.e0();
            return;
        }
        Class<?> cls = obj.getClass();
        j jVar = this.f5636a;
        jVar.getClass();
        a0 a0VarD = jVar.d(TypeToken.get((Class) cls));
        if (!(a0VarD instanceof ObjectTypeAdapter)) {
            a0VarD.c(bVar, obj);
        } else {
            bVar.Y();
            bVar.b0();
        }
    }

    public final Serializable e(c8.a aVar, int i6) throws IOException {
        if (i6 == 0) {
            throw null;
        }
        int i10 = i6 - 1;
        if (i10 == 5) {
            return aVar.p0();
        }
        if (i10 == 6) {
            return this.f5637b.a(aVar);
        }
        if (i10 == 7) {
            return Boolean.valueOf(aVar.h0());
        }
        if (i10 != 8) {
            throw new IllegalStateException("Unexpected token: ".concat(android.support.v4.media.e.F(i6)));
        }
        aVar.n0();
        return null;
    }
}
