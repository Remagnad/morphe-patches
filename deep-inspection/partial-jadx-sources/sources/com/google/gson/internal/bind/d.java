package com.google.gson.internal.bind;

import com.google.gson.l;
import com.google.gson.m;
import com.google.gson.o;
import com.google.gson.p;
import com.google.gson.q;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Objects;

/* JADX INFO: loaded from: classes.dex */
public final class d extends c8.b {

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public static final c f5670v = new c();
    public static final q w = new q("closed");

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final ArrayList f5671s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public String f5672t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public m f5673u;

    public d() {
        super(f5670v);
        this.f5671s = new ArrayList();
        this.f5673u = o.f5797e;
    }

    @Override // c8.b
    public final void U() {
        l lVar = new l();
        p0(lVar);
        this.f5671s.add(lVar);
    }

    @Override // c8.b
    public final void Y() {
        p pVar = new p();
        p0(pVar);
        this.f5671s.add(pVar);
    }

    @Override // c8.b
    public final void a0() {
        ArrayList arrayList = this.f5671s;
        if (arrayList.isEmpty() || this.f5672t != null) {
            throw new IllegalStateException();
        }
        if (!(o0() instanceof l)) {
            throw new IllegalStateException();
        }
        arrayList.remove(arrayList.size() - 1);
    }

    @Override // c8.b
    public final void b0() {
        ArrayList arrayList = this.f5671s;
        if (arrayList.isEmpty() || this.f5672t != null) {
            throw new IllegalStateException();
        }
        if (!(o0() instanceof p)) {
            throw new IllegalStateException();
        }
        arrayList.remove(arrayList.size() - 1);
    }

    @Override // c8.b
    public final void c0(String str) {
        Objects.requireNonNull(str, "name == null");
        if (this.f5671s.isEmpty() || this.f5672t != null) {
            throw new IllegalStateException();
        }
        if (!(o0() instanceof p)) {
            throw new IllegalStateException();
        }
        this.f5672t = str;
    }

    @Override // c8.b, java.io.Closeable, java.lang.AutoCloseable
    public final void close() throws IOException {
        ArrayList arrayList = this.f5671s;
        if (!arrayList.isEmpty()) {
            throw new IOException("Incomplete document");
        }
        arrayList.add(w);
    }

    @Override // c8.b
    public final c8.b e0() {
        p0(o.f5797e);
        return this;
    }

    @Override // c8.b, java.io.Flushable
    public final void flush() {
    }

    @Override // c8.b
    public final void h0(double d3) {
        if (this.f4167l || !(Double.isNaN(d3) || Double.isInfinite(d3))) {
            p0(new q(Double.valueOf(d3)));
        } else {
            throw new IllegalArgumentException("JSON forbids NaN and infinities: " + d3);
        }
    }

    @Override // c8.b
    public final void i0(long j10) {
        p0(new q(Long.valueOf(j10)));
    }

    @Override // c8.b
    public final void j0(Boolean bool) {
        if (bool == null) {
            p0(o.f5797e);
        } else {
            p0(new q(bool));
        }
    }

    @Override // c8.b
    public final void k0(Number number) {
        if (number == null) {
            p0(o.f5797e);
            return;
        }
        if (!this.f4167l) {
            double dDoubleValue = number.doubleValue();
            if (Double.isNaN(dDoubleValue) || Double.isInfinite(dDoubleValue)) {
                throw new IllegalArgumentException("JSON forbids NaN and infinities: " + number);
            }
        }
        p0(new q(number));
    }

    @Override // c8.b
    public final void l0(String str) {
        if (str == null) {
            p0(o.f5797e);
        } else {
            p0(new q(str));
        }
    }

    @Override // c8.b
    public final void m0(boolean z2) {
        p0(new q(Boolean.valueOf(z2)));
    }

    public final m o0() {
        ArrayList arrayList = this.f5671s;
        return (m) arrayList.get(arrayList.size() - 1);
    }

    public final void p0(m mVar) {
        if (this.f5672t != null) {
            if (!(mVar instanceof o) || this.f4170o) {
                p pVar = (p) o0();
                pVar.f5798e.put(this.f5672t, mVar);
            }
            this.f5672t = null;
            return;
        }
        if (this.f5671s.isEmpty()) {
            this.f5673u = mVar;
            return;
        }
        m mVarO0 = o0();
        if (!(mVarO0 instanceof l)) {
            throw new IllegalStateException();
        }
        ((l) mVarO0).f5796e.add(mVar);
    }
}
