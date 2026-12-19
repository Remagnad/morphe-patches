package com.android.systemui.unfold.util;

import gi.k;
import java.lang.ref.WeakReference;
import javax.inject.Inject;
import javax.inject.Singleton;
import um.a;

/* JADX INFO: loaded from: classes.dex */
@Singleton
public final class UnfoldKeyguardVisibilityManagerImpl implements UnfoldKeyguardVisibilityProvider, UnfoldKeyguardVisibilityManager {
    private WeakReference<a> delegatedProvider;

    @Inject
    public UnfoldKeyguardVisibilityManagerImpl() {
    }

    @Override // com.android.systemui.unfold.util.UnfoldKeyguardVisibilityProvider
    public Boolean isKeyguardVisible() {
        a aVar;
        WeakReference<a> weakReference = this.delegatedProvider;
        if (weakReference == null || (aVar = weakReference.get()) == null) {
            return null;
        }
        return (Boolean) aVar.mo181invoke();
    }

    @Override // com.android.systemui.unfold.util.UnfoldKeyguardVisibilityManager
    public void setKeyguardVisibleDelegate(a aVar) {
        k.m(aVar, "delegate");
        this.delegatedProvider = new WeakReference<>(aVar);
    }
}
