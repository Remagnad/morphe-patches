package com.google.gson;

import com.google.gson.internal.bind.SerializationDelegatingTypeAdapter;

/* JADX INFO: loaded from: classes.dex */
class Gson$FutureTypeAdapter<T> extends SerializationDelegatingTypeAdapter<T> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public a0 f5595a;

    @Override // com.google.gson.a0
    public final Object b(c8.a aVar) {
        a0 a0Var = this.f5595a;
        if (a0Var != null) {
            return a0Var.b(aVar);
        }
        throw new IllegalStateException("Delegate has not been set yet");
    }

    @Override // com.google.gson.a0
    public final void c(c8.b bVar, Object obj) {
        a0 a0Var = this.f5595a;
        if (a0Var == null) {
            throw new IllegalStateException("Delegate has not been set yet");
        }
        a0Var.c(bVar, obj);
    }

    @Override // com.google.gson.internal.bind.SerializationDelegatingTypeAdapter
    public final a0 d() {
        a0 a0Var = this.f5595a;
        if (a0Var != null) {
            return a0Var;
        }
        throw new IllegalStateException("Delegate has not been set yet");
    }
}
