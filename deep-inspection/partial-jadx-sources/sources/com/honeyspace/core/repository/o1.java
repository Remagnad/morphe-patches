package com.honeyspace.core.repository;

import android.os.UserHandle;
import com.honeyspace.sdk.source.entity.ComponentKey;

/* JADX INFO: loaded from: classes.dex */
public final class o1 extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f6043e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ UserHandle f6044h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ o1(UserHandle userHandle, int i6) {
        super(1);
        this.f6043e = i6;
        this.f6044h = userHandle;
    }

    public final Boolean invoke(ComponentKey componentKey) {
        int i6 = this.f6043e;
        UserHandle userHandle = this.f6044h;
        switch (i6) {
            case 0:
                gi.k.m(componentKey, "it");
                break;
            default:
                gi.k.m(componentKey, "key");
                break;
        }
        return Boolean.valueOf(gi.k.d(componentKey.getUser(), userHandle));
    }

    @Override // um.c
    public final /* bridge */ /* synthetic */ Object invoke(Object obj) {
        switch (this.f6043e) {
            case 0:
                break;
            default:
                break;
        }
        return invoke((ComponentKey) obj);
    }
}
