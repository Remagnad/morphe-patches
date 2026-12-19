package com.google.gson.internal;

import java.io.Serializable;
import java.lang.reflect.Modifier;
import java.lang.reflect.ParameterizedType;
import java.lang.reflect.Type;
import java.util.Arrays;
import java.util.Objects;

/* JADX INFO: loaded from: classes.dex */
public final class b implements ParameterizedType, Serializable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Type f5612e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Type f5613h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Type[] f5614i;

    public b(Type type, Type type2, Type... typeArr) {
        Objects.requireNonNull(type2);
        if (type2 instanceof Class) {
            Class cls = (Class) type2;
            boolean z2 = true;
            boolean z3 = Modifier.isStatic(cls.getModifiers()) || cls.getEnclosingClass() == null;
            if (type == null && !z3) {
                z2 = false;
            }
            k9.a.h(z2);
        }
        this.f5612e = type == null ? null : tm.a.f(type);
        this.f5613h = tm.a.f(type2);
        Type[] typeArr2 = (Type[]) typeArr.clone();
        this.f5614i = typeArr2;
        int length = typeArr2.length;
        for (int i6 = 0; i6 < length; i6++) {
            Objects.requireNonNull(this.f5614i[i6]);
            tm.a.h(this.f5614i[i6]);
            Type[] typeArr3 = this.f5614i;
            typeArr3[i6] = tm.a.f(typeArr3[i6]);
        }
    }

    public final boolean equals(Object obj) {
        return (obj instanceof ParameterizedType) && tm.a.x(this, (ParameterizedType) obj);
    }

    @Override // java.lang.reflect.ParameterizedType
    public final Type[] getActualTypeArguments() {
        return (Type[]) this.f5614i.clone();
    }

    @Override // java.lang.reflect.ParameterizedType
    public final Type getOwnerType() {
        return this.f5612e;
    }

    @Override // java.lang.reflect.ParameterizedType
    public final Type getRawType() {
        return this.f5613h;
    }

    public final int hashCode() {
        int iHashCode = Arrays.hashCode(this.f5614i) ^ this.f5613h.hashCode();
        Type type = this.f5612e;
        return (type != null ? type.hashCode() : 0) ^ iHashCode;
    }

    public final String toString() {
        Type[] typeArr = this.f5614i;
        int length = typeArr.length;
        Type type = this.f5613h;
        if (length == 0) {
            return tm.a.u0(type);
        }
        StringBuilder sb2 = new StringBuilder((length + 1) * 30);
        sb2.append(tm.a.u0(type));
        sb2.append("<");
        sb2.append(tm.a.u0(typeArr[0]));
        for (int i6 = 1; i6 < length; i6++) {
            sb2.append(", ");
            sb2.append(tm.a.u0(typeArr[i6]));
        }
        sb2.append(">");
        return sb2.toString();
    }
}
