package com.google.gson.internal;

import java.io.Serializable;
import java.lang.reflect.Type;
import java.lang.reflect.WildcardType;
import java.util.Objects;

/* JADX INFO: loaded from: classes.dex */
public final class c implements WildcardType, Serializable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Type f5713e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Type f5714h;

    public c(Type[] typeArr, Type[] typeArr2) {
        k9.a.h(typeArr2.length <= 1);
        k9.a.h(typeArr.length == 1);
        if (typeArr2.length != 1) {
            Objects.requireNonNull(typeArr[0]);
            tm.a.h(typeArr[0]);
            this.f5714h = null;
            this.f5713e = tm.a.f(typeArr[0]);
            return;
        }
        Objects.requireNonNull(typeArr2[0]);
        tm.a.h(typeArr2[0]);
        k9.a.h(typeArr[0] == Object.class);
        this.f5714h = tm.a.f(typeArr2[0]);
        this.f5713e = Object.class;
    }

    public final boolean equals(Object obj) {
        return (obj instanceof WildcardType) && tm.a.x(this, (WildcardType) obj);
    }

    @Override // java.lang.reflect.WildcardType
    public final Type[] getLowerBounds() {
        Type type = this.f5714h;
        return type != null ? new Type[]{type} : tm.a.f23322e;
    }

    @Override // java.lang.reflect.WildcardType
    public final Type[] getUpperBounds() {
        return new Type[]{this.f5713e};
    }

    public final int hashCode() {
        Type type = this.f5714h;
        return (this.f5713e.hashCode() + 31) ^ (type != null ? type.hashCode() + 31 : 1);
    }

    public final String toString() {
        Type type = this.f5714h;
        if (type != null) {
            return "? super " + tm.a.u0(type);
        }
        Type type2 = this.f5713e;
        if (type2 == Object.class) {
            return "?";
        }
        return "? extends " + tm.a.u0(type2);
    }
}
