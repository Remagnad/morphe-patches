package com.android.systemui.unfold;

import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class RemoteTransitionProgress {
    private final UnfoldTransitionProgressProvider localProvider;
    private final UnfoldTransitionProgressProvider.TransitionProgressListener remoteReceiver;

    public RemoteTransitionProgress(UnfoldTransitionProgressProvider unfoldTransitionProgressProvider, UnfoldTransitionProgressProvider.TransitionProgressListener transitionProgressListener) {
        k.m(unfoldTransitionProgressProvider, "localProvider");
        k.m(transitionProgressListener, "remoteReceiver");
        this.localProvider = unfoldTransitionProgressProvider;
        this.remoteReceiver = transitionProgressListener;
    }

    public static /* synthetic */ RemoteTransitionProgress copy$default(RemoteTransitionProgress remoteTransitionProgress, UnfoldTransitionProgressProvider unfoldTransitionProgressProvider, UnfoldTransitionProgressProvider.TransitionProgressListener transitionProgressListener, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            unfoldTransitionProgressProvider = remoteTransitionProgress.localProvider;
        }
        if ((i6 & 2) != 0) {
            transitionProgressListener = remoteTransitionProgress.remoteReceiver;
        }
        return remoteTransitionProgress.copy(unfoldTransitionProgressProvider, transitionProgressListener);
    }

    public final UnfoldTransitionProgressProvider component1() {
        return this.localProvider;
    }

    public final UnfoldTransitionProgressProvider.TransitionProgressListener component2() {
        return this.remoteReceiver;
    }

    public final RemoteTransitionProgress copy(UnfoldTransitionProgressProvider unfoldTransitionProgressProvider, UnfoldTransitionProgressProvider.TransitionProgressListener transitionProgressListener) {
        k.m(unfoldTransitionProgressProvider, "localProvider");
        k.m(transitionProgressListener, "remoteReceiver");
        return new RemoteTransitionProgress(unfoldTransitionProgressProvider, transitionProgressListener);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof RemoteTransitionProgress)) {
            return false;
        }
        RemoteTransitionProgress remoteTransitionProgress = (RemoteTransitionProgress) obj;
        return k.d(this.localProvider, remoteTransitionProgress.localProvider) && k.d(this.remoteReceiver, remoteTransitionProgress.remoteReceiver);
    }

    public final UnfoldTransitionProgressProvider getLocalProvider() {
        return this.localProvider;
    }

    public final UnfoldTransitionProgressProvider.TransitionProgressListener getRemoteReceiver() {
        return this.remoteReceiver;
    }

    public int hashCode() {
        return this.remoteReceiver.hashCode() + (this.localProvider.hashCode() * 31);
    }

    public String toString() {
        return "RemoteTransitionProgress(localProvider=" + this.localProvider + ", remoteReceiver=" + this.remoteReceiver + ')';
    }
}
