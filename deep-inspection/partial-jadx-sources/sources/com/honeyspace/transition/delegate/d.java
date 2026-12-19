package com.honeyspace.transition.delegate;

import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class d implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f6418e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ um.a f6419h;

    public /* synthetic */ d(int i6, um.a aVar) {
        this.f6418e = i6;
        this.f6419h = aVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f6418e;
        um.a aVar = this.f6419h;
        switch (i6) {
            case 0:
                TaskLaunchAnimationDelegate.setInfo$lambda$3$lambda$2(aVar);
                break;
            default:
                k.m(aVar, "$callback");
                aVar.mo181invoke();
                break;
        }
    }
}
