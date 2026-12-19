package com.google.gson;

import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
class TypeAdapter$1 extends a0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ a0 f5596a;

    public TypeAdapter$1(a0 a0Var) {
        this.f5596a = a0Var;
    }

    @Override // com.google.gson.a0
    public final Object b(c8.a aVar) throws IOException {
        if (aVar.r0() != 9) {
            return this.f5596a.b(aVar);
        }
        aVar.n0();
        return null;
    }

    @Override // com.google.gson.a0
    public final void c(c8.b bVar, Object obj) throws IOException {
        if (obj == null) {
            bVar.e0();
        } else {
            this.f5596a.c(bVar, obj);
        }
    }
}
