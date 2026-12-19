package com.google.gson.internal.bind;

import com.google.gson.a0;
import com.google.gson.b0;
import com.google.gson.j;
import com.google.gson.reflect.TypeToken;

/* JADX INFO: loaded from: classes.dex */
public final class JsonAdapterAnnotationTypeAdapterFactory implements b0 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final com.google.gson.internal.e f5625e;

    public JsonAdapterAnnotationTypeAdapterFactory(com.google.gson.internal.e eVar) {
        this.f5625e = eVar;
    }

    public static a0 b(com.google.gson.internal.e eVar, j jVar, TypeToken typeToken, z7.a aVar) {
        a0 a0VarA;
        Object objE = eVar.b(TypeToken.get(aVar.value())).e();
        boolean zNullSafe = aVar.nullSafe();
        if (objE instanceof a0) {
            a0VarA = (a0) objE;
        } else {
            if (!(objE instanceof b0)) {
                throw new IllegalArgumentException("Invalid attempt to bind an instance of " + objE.getClass().getName() + " as a @JsonAdapter for " + typeToken.toString() + ". @JsonAdapter value must be a TypeAdapter, TypeAdapterFactory, JsonSerializer or JsonDeserializer.");
            }
            a0VarA = ((b0) objE).a(jVar, typeToken);
        }
        return (a0VarA == null || !zNullSafe) ? a0VarA : a0VarA.a();
    }

    @Override // com.google.gson.b0
    public final a0 a(j jVar, TypeToken typeToken) {
        z7.a aVar = (z7.a) typeToken.getRawType().getAnnotation(z7.a.class);
        if (aVar == null) {
            return null;
        }
        return b(this.f5625e, jVar, typeToken, aVar);
    }
}
