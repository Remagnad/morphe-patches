package com.google.gson;

import java.io.Serializable;
import java.math.BigInteger;
import java.util.Objects;

/* JADX INFO: loaded from: classes.dex */
public final class q extends m {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Serializable f5799e;

    public q(Boolean bool) {
        Objects.requireNonNull(bool);
        this.f5799e = bool;
    }

    public static boolean u(q qVar) {
        Serializable serializable = qVar.f5799e;
        if (serializable instanceof Number) {
            Number number = (Number) serializable;
            if ((number instanceof BigInteger) || (number instanceof Long) || (number instanceof Integer) || (number instanceof Short) || (number instanceof Byte)) {
                return true;
            }
        }
        return false;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || q.class != obj.getClass()) {
            return false;
        }
        q qVar = (q) obj;
        Serializable serializable = this.f5799e;
        Serializable serializable2 = qVar.f5799e;
        if (serializable == null) {
            return serializable2 == null;
        }
        if (u(this) && u(qVar)) {
            return t().longValue() == qVar.t().longValue();
        }
        if (!(serializable instanceof Number) || !(serializable2 instanceof Number)) {
            return serializable.equals(serializable2);
        }
        double dDoubleValue = t().doubleValue();
        double dDoubleValue2 = qVar.t().doubleValue();
        if (dDoubleValue != dDoubleValue2) {
            return Double.isNaN(dDoubleValue) && Double.isNaN(dDoubleValue2);
        }
        return true;
    }

    public final int hashCode() {
        long jDoubleToLongBits;
        Serializable serializable = this.f5799e;
        if (serializable == null) {
            return 31;
        }
        if (u(this)) {
            jDoubleToLongBits = t().longValue();
        } else {
            if (!(serializable instanceof Number)) {
                return serializable.hashCode();
            }
            jDoubleToLongBits = Double.doubleToLongBits(t().doubleValue());
        }
        return (int) (jDoubleToLongBits ^ (jDoubleToLongBits >>> 32));
    }

    @Override // com.google.gson.m
    public final String s() {
        Serializable serializable = this.f5799e;
        if (serializable instanceof String) {
            return (String) serializable;
        }
        if (serializable instanceof Number) {
            return t().toString();
        }
        if (serializable instanceof Boolean) {
            return ((Boolean) serializable).toString();
        }
        throw new AssertionError("Unexpected value type: " + serializable.getClass());
    }

    public final Number t() {
        Serializable serializable = this.f5799e;
        if (serializable instanceof Number) {
            return (Number) serializable;
        }
        if (serializable instanceof String) {
            return new com.google.gson.internal.g((String) serializable);
        }
        throw new UnsupportedOperationException("Primitive is neither a number nor a string");
    }

    public q(Number number) {
        Objects.requireNonNull(number);
        this.f5799e = number;
    }

    public q(String str) {
        Objects.requireNonNull(str);
        this.f5799e = str;
    }
}
