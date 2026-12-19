package com.android.systemui.unfold.util;

import android.os.Trace;
import com.android.systemui.unfold.UnfoldTransitionProgressProvider;
import gi.k;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes.dex */
public final class ATraceLoggerTransitionProgressListener implements UnfoldTransitionProgressProvider.TransitionProgressListener {
    private final String traceName;

    @Inject
    public ATraceLoggerTransitionProgressListener(@UnfoldTransitionATracePrefix String str) {
        k.m(str, "tracePrefix");
        this.traceName = str.concat("#FoldUnfoldTransitionInProgress");
    }

    @Override // com.android.systemui.unfold.UnfoldTransitionProgressProvider.TransitionProgressListener
    public void onTransitionFinished() {
        Trace.endAsyncSection(this.traceName, 0);
    }

    @Override // com.android.systemui.unfold.UnfoldTransitionProgressProvider.TransitionProgressListener
    public void onTransitionProgress(float f10) {
        Trace.setCounter(this.traceName, (long) (f10 * 100));
    }

    @Override // com.android.systemui.unfold.UnfoldTransitionProgressProvider.TransitionProgressListener
    public void onTransitionStarted() {
        Trace.beginAsyncSection(this.traceName, 0);
    }
}
