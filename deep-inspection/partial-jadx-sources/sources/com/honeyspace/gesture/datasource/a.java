package com.honeyspace.gesture.datasource;

import java.util.function.Predicate;
import um.c;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class a implements Predicate {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f6212a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ c f6213b;

    public /* synthetic */ a(int i6, c cVar) {
        this.f6212a = i6;
        this.f6213b = cVar;
    }

    @Override // java.util.function.Predicate
    public final boolean test(Object obj) {
        int i6 = this.f6212a;
        c cVar = this.f6213b;
        switch (i6) {
            case 0:
                return TopTaskSource$1$listener$1$onTaskRemoved$1.invokeSuspend$lambda$2$lambda$1(cVar, obj);
            default:
                return TopTaskSourceKt.moveToFirst$lambda$2$lambda$1(cVar, obj);
        }
    }
}
