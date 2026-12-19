package androidx.customview.widget;

import android.os.Bundle;
import android.view.accessibility.AccessibilityNodeInfo;
import z0.k;

/* JADX INFO: loaded from: classes.dex */
public final class a extends k {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ b f1697b;

    public a(b bVar) {
        this.f1697b = bVar;
    }

    @Override // z0.k
    public final z0.g a(int i6) {
        return new z0.g(AccessibilityNodeInfo.obtain(this.f1697b.obtainAccessibilityNodeInfo(i6).f26202a));
    }

    @Override // z0.k
    public final z0.g b(int i6) {
        b bVar = this.f1697b;
        int i10 = i6 == 2 ? bVar.mAccessibilityFocusedVirtualViewId : bVar.mKeyboardFocusedVirtualViewId;
        if (i10 == Integer.MIN_VALUE) {
            return null;
        }
        return a(i10);
    }

    @Override // z0.k
    public final boolean c(int i6, int i10, Bundle bundle) {
        return this.f1697b.performAction(i6, i10, bundle);
    }
}
