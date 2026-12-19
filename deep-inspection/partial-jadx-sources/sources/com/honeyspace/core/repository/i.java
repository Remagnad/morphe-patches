package com.honeyspace.core.repository;

import android.content.pm.LauncherApps;
import android.os.UserHandle;
import java.util.LinkedHashMap;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class i extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public j f5962e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public UserHandle f5963h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public LauncherApps f5964i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public LinkedHashMap f5965j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public /* synthetic */ Object f5966k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ j f5967l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f5968m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i(j jVar, Continuation continuation) {
        super(continuation);
        this.f5967l = jVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f5966k = obj;
        this.f5968m |= Integer.MIN_VALUE;
        return this.f5967l.updateDeepShortcutPinnedState(null, this);
    }
}
