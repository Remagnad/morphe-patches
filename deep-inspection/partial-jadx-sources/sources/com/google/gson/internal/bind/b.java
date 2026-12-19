package com.google.gson.internal.bind;

import com.google.gson.b0;
import java.util.Date;

/* JADX INFO: loaded from: classes.dex */
public abstract class b {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final a f5668b = new a();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Class f5669a;

    public b(Class cls) {
        this.f5669a = cls;
    }

    public final b0 a(int i6, int i10) {
        DefaultDateTypeAdapter defaultDateTypeAdapter = new DefaultDateTypeAdapter(this, i6, i10);
        b0 b0Var = g.f5688a;
        return new TypeAdapters$31(this.f5669a, defaultDateTypeAdapter);
    }

    public abstract Date b(Date date);
}
