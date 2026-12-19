package com.sec.android.app.launcher.bnr;

import android.content.Context;
import dagger.hilt.android.EntryPointAccessors;
import gl.t;
import kotlin.jvm.internal.k;
import q8.g;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ SCloudBnrFront f8145e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(SCloudBnrFront sCloudBnrFront) {
        super(0);
        this.f8145e = sCloudBnrFront;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        EntryPointAccessors entryPointAccessors = EntryPointAccessors.INSTANCE;
        Context applicationContext = this.f8145e.getContext().getApplicationContext();
        gi.k.l(applicationContext, "context.applicationContext");
        return (g) ((t) ((SCloudBnrFront.a) EntryPointAccessors.fromApplication(applicationContext, SCloudBnrFront.a.class))).f12537v.get();
    }
}
