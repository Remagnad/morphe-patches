package com.android.systemui.unfold.util;

import com.android.systemui.dagger.qualifiers.Main;
import com.android.systemui.unfold.UnfoldTransitionProgressProvider;
import com.android.systemui.unfold.updates.FoldProvider;
import gi.k;
import java.util.concurrent.Executor;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class UnfoldOnlyProgressProvider implements UnfoldTransitionProgressProvider {
    private final Executor executor;
    private boolean isFolded;
    private final ScopedUnfoldTransitionProgressProvider scopedProvider;
    private final UnfoldTransitionProgressProvider sourceProvider;

    public final class FoldListener implements FoldProvider.FoldCallback {
        public FoldListener() {
        }

        @Override // com.android.systemui.unfold.updates.FoldProvider.FoldCallback
        public void onFoldUpdated(boolean z2) {
            if (z2) {
                UnfoldOnlyProgressProvider.this.scopedProvider.setReadyToHandleTransition(true);
            }
            UnfoldOnlyProgressProvider.this.isFolded = z2;
        }
    }

    public final class SourceTransitionListener implements UnfoldTransitionProgressProvider.TransitionProgressListener {
        public SourceTransitionListener() {
        }

        @Override // com.android.systemui.unfold.UnfoldTransitionProgressProvider.TransitionProgressListener
        public void onTransitionFinished() {
            if (UnfoldOnlyProgressProvider.this.isFolded) {
                return;
            }
            UnfoldOnlyProgressProvider.this.scopedProvider.setReadyToHandleTransition(false);
        }
    }

    public UnfoldOnlyProgressProvider(FoldProvider foldProvider, @Main Executor executor, UnfoldTransitionProgressProvider unfoldTransitionProgressProvider, ScopedUnfoldTransitionProgressProvider scopedUnfoldTransitionProgressProvider) {
        k.m(foldProvider, "foldProvider");
        k.m(executor, "executor");
        k.m(unfoldTransitionProgressProvider, "sourceProvider");
        k.m(scopedUnfoldTransitionProgressProvider, "scopedProvider");
        this.executor = executor;
        this.sourceProvider = unfoldTransitionProgressProvider;
        this.scopedProvider = scopedUnfoldTransitionProgressProvider;
        foldProvider.registerCallback(new FoldListener(), executor);
        unfoldTransitionProgressProvider.addCallback(new SourceTransitionListener());
    }

    @Override // com.android.systemui.unfold.util.CallbackController
    public void addCallback(UnfoldTransitionProgressProvider.TransitionProgressListener transitionProgressListener) {
        k.m(transitionProgressListener, "listener");
        this.scopedProvider.addCallback(transitionProgressListener);
    }

    @Override // com.android.systemui.unfold.UnfoldTransitionProgressProvider
    public void destroy() {
        this.scopedProvider.destroy();
    }

    @Override // com.android.systemui.unfold.util.CallbackController
    public void removeCallback(UnfoldTransitionProgressProvider.TransitionProgressListener transitionProgressListener) {
        k.m(transitionProgressListener, "listener");
        this.scopedProvider.removeCallback(transitionProgressListener);
    }

    public /* synthetic */ UnfoldOnlyProgressProvider(FoldProvider foldProvider, Executor executor, UnfoldTransitionProgressProvider unfoldTransitionProgressProvider, ScopedUnfoldTransitionProgressProvider scopedUnfoldTransitionProgressProvider, int i6, f fVar) {
        this(foldProvider, executor, unfoldTransitionProgressProvider, (i6 & 8) != 0 ? new ScopedUnfoldTransitionProgressProvider(unfoldTransitionProgressProvider) : scopedUnfoldTransitionProgressProvider);
    }
}
