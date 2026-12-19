package androidx.recyclerview.widget;

import android.os.Bundle;
import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityEvent;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public final class u2 extends y0.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final v2 f3477e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final WeakHashMap f3478h = new WeakHashMap();

    public u2(v2 v2Var) {
        this.f3477e = v2Var;
    }

    @Override // y0.c
    public final boolean dispatchPopulateAccessibilityEvent(View view, AccessibilityEvent accessibilityEvent) {
        y0.c cVar = (y0.c) this.f3478h.get(view);
        return cVar != null ? cVar.dispatchPopulateAccessibilityEvent(view, accessibilityEvent) : super.dispatchPopulateAccessibilityEvent(view, accessibilityEvent);
    }

    @Override // y0.c
    public final z0.k getAccessibilityNodeProvider(View view) {
        y0.c cVar = (y0.c) this.f3478h.get(view);
        return cVar != null ? cVar.getAccessibilityNodeProvider(view) : super.getAccessibilityNodeProvider(view);
    }

    @Override // y0.c
    public final void onInitializeAccessibilityEvent(View view, AccessibilityEvent accessibilityEvent) {
        y0.c cVar = (y0.c) this.f3478h.get(view);
        if (cVar != null) {
            cVar.onInitializeAccessibilityEvent(view, accessibilityEvent);
        } else {
            super.onInitializeAccessibilityEvent(view, accessibilityEvent);
        }
    }

    @Override // y0.c
    public final void onInitializeAccessibilityNodeInfo(View view, z0.g gVar) {
        v2 v2Var = this.f3477e;
        if (!v2Var.f3486e.hasPendingAdapterUpdates()) {
            RecyclerView recyclerView = v2Var.f3486e;
            if (recyclerView.getLayoutManager() != null) {
                recyclerView.getLayoutManager().b0(view, gVar);
                y0.c cVar = (y0.c) this.f3478h.get(view);
                if (cVar != null) {
                    cVar.onInitializeAccessibilityNodeInfo(view, gVar);
                    return;
                } else {
                    super.onInitializeAccessibilityNodeInfo(view, gVar);
                    return;
                }
            }
        }
        super.onInitializeAccessibilityNodeInfo(view, gVar);
    }

    @Override // y0.c
    public final void onPopulateAccessibilityEvent(View view, AccessibilityEvent accessibilityEvent) {
        y0.c cVar = (y0.c) this.f3478h.get(view);
        if (cVar != null) {
            cVar.onPopulateAccessibilityEvent(view, accessibilityEvent);
        } else {
            super.onPopulateAccessibilityEvent(view, accessibilityEvent);
        }
    }

    @Override // y0.c
    public final boolean onRequestSendAccessibilityEvent(ViewGroup viewGroup, View view, AccessibilityEvent accessibilityEvent) {
        y0.c cVar = (y0.c) this.f3478h.get(viewGroup);
        return cVar != null ? cVar.onRequestSendAccessibilityEvent(viewGroup, view, accessibilityEvent) : super.onRequestSendAccessibilityEvent(viewGroup, view, accessibilityEvent);
    }

    @Override // y0.c
    public final boolean performAccessibilityAction(View view, int i6, Bundle bundle) {
        v2 v2Var = this.f3477e;
        if (!v2Var.f3486e.hasPendingAdapterUpdates()) {
            RecyclerView recyclerView = v2Var.f3486e;
            if (recyclerView.getLayoutManager() != null) {
                y0.c cVar = (y0.c) this.f3478h.get(view);
                if (cVar != null) {
                    if (cVar.performAccessibilityAction(view, i6, bundle)) {
                        return true;
                    }
                } else if (super.performAccessibilityAction(view, i6, bundle)) {
                    return true;
                }
                f2 f2Var = recyclerView.getLayoutManager().f3504h.mRecycler;
                return false;
            }
        }
        return super.performAccessibilityAction(view, i6, bundle);
    }

    @Override // y0.c
    public final void sendAccessibilityEvent(View view, int i6) {
        y0.c cVar = (y0.c) this.f3478h.get(view);
        if (cVar != null) {
            cVar.sendAccessibilityEvent(view, i6);
        } else {
            super.sendAccessibilityEvent(view, i6);
        }
    }

    @Override // y0.c
    public final void sendAccessibilityEventUnchecked(View view, AccessibilityEvent accessibilityEvent) {
        y0.c cVar = (y0.c) this.f3478h.get(view);
        if (cVar != null) {
            cVar.sendAccessibilityEventUnchecked(view, accessibilityEvent);
        } else {
            super.sendAccessibilityEventUnchecked(view, accessibilityEvent);
        }
    }
}
