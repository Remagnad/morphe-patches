package com.google.gson.internal;

/* JADX INFO: loaded from: classes.dex */
public final class d implements m {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public String f5715e;

    public d() {
    }

    public final void a(String str) {
        this.f5715e = android.support.v4.media.e.r("[605062][", str, "] ");
    }

    @Override // com.google.gson.internal.m
    public final Object e() {
        throw new com.google.gson.n(this.f5715e);
    }

    public d(String str) {
        this.f5715e = str;
    }
}
