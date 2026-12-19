package com.honeyspace.ui.common.quickoption;

import com.honeyspace.sdk.source.entity.ComponentKey;
import gi.k;
import java.util.function.Function;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class c implements Function {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f6563a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ um.c f6564b;

    public /* synthetic */ c(int i6, um.c cVar) {
        this.f6563a = i6;
        this.f6564b = cVar;
    }

    @Override // java.util.function.Function
    public final Object apply(Object obj) {
        int i6 = this.f6563a;
        um.c cVar = this.f6564b;
        switch (i6) {
            case 0:
                return GlobalOptionView._init_$lambda$1(cVar, obj);
            case 1:
                k.m(cVar, "$tmp0");
                return (ComponentKey) cVar.invoke(obj);
            case 2:
                k.m(cVar, "$tmp0");
                return (ComponentKey) cVar.invoke(obj);
            default:
                k.m(cVar, "$tmp0");
                return (String) cVar.invoke(obj);
        }
    }
}
