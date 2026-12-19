package com.android.launcher3;

import android.content.Context;
import dagger.hilt.android.EntryPointAccessors;
import gl.t;
import kotlin.jvm.internal.k;
import q8.g;

/* JADX INFO: loaded from: classes.dex */
public final class a extends k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ LauncherFacadeProviderID f4830e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(LauncherFacadeProviderID launcherFacadeProviderID) {
        super(0);
        this.f4830e = launcherFacadeProviderID;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        EntryPointAccessors entryPointAccessors = EntryPointAccessors.INSTANCE;
        Context context = this.f4830e.getContext();
        gi.k.j(context);
        Context applicationContext = context.getApplicationContext();
        gi.k.l(applicationContext, "context!!.applicationContext");
        return (g) ((t) ((LauncherFacadeProviderID.a) EntryPointAccessors.fromApplication(applicationContext, LauncherFacadeProviderID.a.class))).f12537v.get();
    }
}
