package com.google.gson.internal;

import java.io.Serializable;
import java.lang.reflect.GenericArrayType;
import java.lang.reflect.Type;
import java.util.Objects;

/* JADX INFO: loaded from: classes.dex */
public final class a implements GenericArrayType, Serializable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Type f5611e;

    public a(Type type) {
        Objects.requireNonNull(type);
        this.f5611e = tm.a.f(type);
    }

    public final boolean equals(Object obj) {
        return (obj instanceof GenericArrayType) && tm.a.x(this, (GenericArrayType) obj);
    }

    @Override // java.lang.reflect.GenericArrayType
    public final Type getGenericComponentType() {
        return this.f5611e;
    }

    public final int hashCode() {
        return this.f5611e.hashCode();
    }

    public final String toString() {
        return tm.a.u0(this.f5611e) + "[]";
    }
}
