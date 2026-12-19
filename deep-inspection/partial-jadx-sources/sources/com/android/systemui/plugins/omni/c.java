package com.android.systemui.plugins.omni;

import com.android.systemui.shared.system.ActivityManagerWrapper;
import java.util.function.Function;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class c implements Function {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f4868a;

    public /* synthetic */ c(int i6) {
        this.f4868a = i6;
    }

    @Override // java.util.function.Function
    public final Object apply(Object obj) {
        switch (this.f4868a) {
            case 0:
                return AssistStateManager.lambda$updateIsOmniAvailableFromAppSearch$5((Throwable) obj);
            case 1:
                return ((ActivityManagerWrapper) obj).getRunningTask();
            default:
                return ((vh.c) obj).f24563b;
        }
    }
}
