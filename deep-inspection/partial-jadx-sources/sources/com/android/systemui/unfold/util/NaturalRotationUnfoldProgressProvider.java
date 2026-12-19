package com.android.systemui.unfold.util;

import android.content.Context;
import com.android.systemui.unfold.UnfoldTransitionProgressProvider;
import com.android.systemui.unfold.updates.RotationChangeProvider;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class NaturalRotationUnfoldProgressProvider implements UnfoldTransitionProgressProvider {
    private final Context context;
    private boolean isNaturalRotation;
    private final RotationChangeProvider rotationChangeProvider;
    private final RotationChangeProvider.RotationListener rotationListener;
    private final ScopedUnfoldTransitionProgressProvider scopedUnfoldTransitionProgressProvider;

    public NaturalRotationUnfoldProgressProvider(Context context, RotationChangeProvider rotationChangeProvider, UnfoldTransitionProgressProvider unfoldTransitionProgressProvider) {
        k.m(context, "context");
        k.m(rotationChangeProvider, "rotationChangeProvider");
        k.m(unfoldTransitionProgressProvider, "unfoldTransitionProgressProvider");
        this.context = context;
        this.rotationChangeProvider = rotationChangeProvider;
        this.scopedUnfoldTransitionProgressProvider = new ScopedUnfoldTransitionProgressProvider(unfoldTransitionProgressProvider);
        this.rotationListener = new RotationChangeProvider.RotationListener() { // from class: com.android.systemui.unfold.util.NaturalRotationUnfoldProgressProvider$rotationListener$1
            @Override // com.android.systemui.unfold.updates.RotationChangeProvider.RotationListener
            public final void onRotationChanged(int i6) {
                boolean z2 = i6 == 0 || i6 == 2;
                if (this.this$0.isNaturalRotation != z2) {
                    this.this$0.isNaturalRotation = z2;
                    this.this$0.scopedUnfoldTransitionProgressProvider.setReadyToHandleTransition(z2);
                }
            }
        };
    }

    @Override // com.android.systemui.unfold.UnfoldTransitionProgressProvider
    public void destroy() {
        this.rotationChangeProvider.removeCallback(this.rotationListener);
        this.scopedUnfoldTransitionProgressProvider.destroy();
    }

    public final void init() {
        this.rotationChangeProvider.addCallback(this.rotationListener);
        this.rotationListener.onRotationChanged(this.context.getDisplay().getRotation());
    }

    @Override // com.android.systemui.unfold.util.CallbackController
    public void addCallback(UnfoldTransitionProgressProvider.TransitionProgressListener transitionProgressListener) {
        k.m(transitionProgressListener, "listener");
        this.scopedUnfoldTransitionProgressProvider.addCallback(transitionProgressListener);
    }

    @Override // com.android.systemui.unfold.util.CallbackController
    public void removeCallback(UnfoldTransitionProgressProvider.TransitionProgressListener transitionProgressListener) {
        k.m(transitionProgressListener, "listener");
        this.scopedUnfoldTransitionProgressProvider.removeCallback(transitionProgressListener);
    }
}
