package com.honeyspace.transition.delegate;

import bn.f;
import kotlin.jvm.internal.j;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class b implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f6412e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ f f6413h;

    public /* synthetic */ b(j jVar, int i6) {
        this.f6412e = i6;
        this.f6413h = jVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f6412e;
        f fVar = this.f6413h;
        switch (i6) {
            case 0:
                AppLaunchAnimationDelegate.onAnimationStart$lambda$0(fVar);
                break;
            default:
                AppWidgetLaunchAnimationDelegate.onAnimationStart$lambda$0(fVar);
                break;
        }
    }
}
