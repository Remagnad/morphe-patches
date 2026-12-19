package com.google.gson;

/* JADX INFO: loaded from: classes.dex */
public final class p extends m {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final com.google.gson.internal.l f5798e = new com.google.gson.internal.l(false);

    public final boolean equals(Object obj) {
        return obj == this || ((obj instanceof p) && ((p) obj).f5798e.equals(this.f5798e));
    }

    public final int hashCode() {
        return this.f5798e.hashCode();
    }
}
