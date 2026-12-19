package com.honeyspace.core.repository;

import com.honeyspace.sdk.source.entity.ComponentKey;

/* JADX INFO: loaded from: classes.dex */
public final class m0 extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f6015e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ r0 f6016h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ m0(r0 r0Var, int i6) {
        super(1);
        this.f6015e = i6;
        this.f6016h = r0Var;
    }

    public final Boolean invoke(ComponentKey componentKey) {
        int i6 = this.f6015e;
        r0 r0Var = this.f6016h;
        switch (i6) {
            case 0:
                gi.k.m(componentKey, "it");
                break;
            default:
                gi.k.m(componentKey, "it");
                break;
        }
        return Boolean.valueOf(r0Var.f6096p.contains(componentKey));
    }

    @Override // um.c
    public final /* bridge */ /* synthetic */ Object invoke(Object obj) {
        switch (this.f6015e) {
            case 0:
                break;
            default:
                break;
        }
        return invoke((ComponentKey) obj);
    }
}
