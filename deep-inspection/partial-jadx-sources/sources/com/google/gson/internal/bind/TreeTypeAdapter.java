package com.google.gson.internal.bind;

import com.google.gson.a0;
import com.google.gson.b0;
import com.google.gson.j;
import com.google.gson.reflect.TypeToken;

/* JADX INFO: loaded from: classes.dex */
public final class TreeTypeAdapter<T> extends SerializationDelegatingTypeAdapter<T> {

    public static final class SingleTypeFactory implements b0 {
        @Override // com.google.gson.b0
        public final a0 a(j jVar, TypeToken typeToken) {
            typeToken.getRawType();
            throw null;
        }
    }

    @Override // com.google.gson.a0
    public final Object b(c8.a aVar) {
        return e().b(aVar);
    }

    @Override // com.google.gson.a0
    public final void c(c8.b bVar, Object obj) {
        e().c(bVar, obj);
    }

    @Override // com.google.gson.internal.bind.SerializationDelegatingTypeAdapter
    public final a0 d() {
        throw null;
    }

    public final a0 e() {
        throw null;
    }
}
