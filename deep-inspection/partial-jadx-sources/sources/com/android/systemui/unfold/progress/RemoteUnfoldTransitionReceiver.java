package com.android.systemui.unfold.progress;

import android.util.Log;
import com.android.systemui.unfold.UnfoldTransitionProgressProvider;
import com.android.systemui.unfold.dagger.UnfoldMain;
import com.android.systemui.unfold.dagger.UseReceivingFilter;
import gi.k;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.Set;
import java.util.concurrent.Executor;
import javax.inject.Inject;
import mm.n;
import um.a;

/* JADX INFO: loaded from: classes.dex */
public final class RemoteUnfoldTransitionReceiver extends IUnfoldTransitionListener.Stub implements UnfoldTransitionProgressProvider {
    private final Executor executor;
    private final UnfoldTransitionProgressProvider.TransitionProgressListener filter;
    private final Set<UnfoldTransitionProgressProvider.TransitionProgressListener> listeners;
    private final ProcessedProgressListener outputProgressListener;

    public final class ProcessedProgressListener implements UnfoldTransitionProgressProvider.TransitionProgressListener {
        public ProcessedProgressListener() {
        }

        @Override // com.android.systemui.unfold.UnfoldTransitionProgressProvider.TransitionProgressListener
        public void onTransitionFinished() {
            RemoteUnfoldTransitionReceiver.this.log(RemoteUnfoldTransitionReceiver$ProcessedProgressListener$onTransitionFinished$1.INSTANCE);
            Iterator it = RemoteUnfoldTransitionReceiver.this.listeners.iterator();
            while (it.hasNext()) {
                ((UnfoldTransitionProgressProvider.TransitionProgressListener) it.next()).onTransitionFinished();
            }
        }

        @Override // com.android.systemui.unfold.UnfoldTransitionProgressProvider.TransitionProgressListener
        public void onTransitionProgress(float f10) {
            RemoteUnfoldTransitionReceiver.this.log(RemoteUnfoldTransitionReceiver$ProcessedProgressListener$onTransitionProgress$1.INSTANCE);
            Iterator it = RemoteUnfoldTransitionReceiver.this.listeners.iterator();
            while (it.hasNext()) {
                ((UnfoldTransitionProgressProvider.TransitionProgressListener) it.next()).onTransitionProgress(f10);
            }
        }

        @Override // com.android.systemui.unfold.UnfoldTransitionProgressProvider.TransitionProgressListener
        public void onTransitionStarted() {
            RemoteUnfoldTransitionReceiver.this.log(RemoteUnfoldTransitionReceiver$ProcessedProgressListener$onTransitionStarted$1.INSTANCE);
            Iterator it = RemoteUnfoldTransitionReceiver.this.listeners.iterator();
            while (it.hasNext()) {
                ((UnfoldTransitionProgressProvider.TransitionProgressListener) it.next()).onTransitionStarted();
            }
        }
    }

    @Inject
    public RemoteUnfoldTransitionReceiver(@UseReceivingFilter boolean z2, @UnfoldMain Executor executor) {
        k.m(executor, "executor");
        this.executor = executor;
        this.listeners = new LinkedHashSet();
        ProcessedProgressListener processedProgressListener = new ProcessedProgressListener();
        this.outputProgressListener = processedProgressListener;
        this.filter = z2 ? new UnfoldRemoteFilter(processedProgressListener) : null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void log(a aVar) {
        if (RemoteUnfoldTransitionReceiverKt.DEBUG) {
            Log.d("RemoteUnfoldReceiver", (String) aVar.mo181invoke());
        }
    }

    @Override // com.android.systemui.unfold.UnfoldTransitionProgressProvider
    public void destroy() {
        this.listeners.clear();
    }

    @Override // com.android.systemui.unfold.progress.IUnfoldTransitionListener
    public void onTransitionFinished() {
        this.executor.execute(new Runnable() { // from class: com.android.systemui.unfold.progress.RemoteUnfoldTransitionReceiver.onTransitionFinished.1
            @Override // java.lang.Runnable
            public final void run() {
                n nVar;
                UnfoldTransitionProgressProvider.TransitionProgressListener transitionProgressListener = RemoteUnfoldTransitionReceiver.this.filter;
                if (transitionProgressListener != null) {
                    transitionProgressListener.onTransitionFinished();
                    nVar = n.f17980a;
                } else {
                    nVar = null;
                }
                if (nVar == null) {
                    RemoteUnfoldTransitionReceiver.this.outputProgressListener.onTransitionFinished();
                }
            }
        });
    }

    @Override // com.android.systemui.unfold.progress.IUnfoldTransitionListener
    public void onTransitionProgress(final float f10) {
        this.executor.execute(new Runnable() { // from class: com.android.systemui.unfold.progress.RemoteUnfoldTransitionReceiver.onTransitionProgress.1
            @Override // java.lang.Runnable
            public final void run() {
                n nVar;
                UnfoldTransitionProgressProvider.TransitionProgressListener transitionProgressListener = RemoteUnfoldTransitionReceiver.this.filter;
                if (transitionProgressListener != null) {
                    transitionProgressListener.onTransitionProgress(f10);
                    nVar = n.f17980a;
                } else {
                    nVar = null;
                }
                if (nVar == null) {
                    RemoteUnfoldTransitionReceiver.this.outputProgressListener.onTransitionProgress(f10);
                }
            }
        });
    }

    @Override // com.android.systemui.unfold.progress.IUnfoldTransitionListener
    public void onTransitionStarted() {
        this.executor.execute(new Runnable() { // from class: com.android.systemui.unfold.progress.RemoteUnfoldTransitionReceiver.onTransitionStarted.1
            @Override // java.lang.Runnable
            public final void run() {
                n nVar;
                UnfoldTransitionProgressProvider.TransitionProgressListener transitionProgressListener = RemoteUnfoldTransitionReceiver.this.filter;
                if (transitionProgressListener != null) {
                    transitionProgressListener.onTransitionStarted();
                    nVar = n.f17980a;
                } else {
                    nVar = null;
                }
                if (nVar == null) {
                    RemoteUnfoldTransitionReceiver.this.outputProgressListener.onTransitionStarted();
                }
            }
        });
    }

    @Override // com.android.systemui.unfold.util.CallbackController
    public void addCallback(UnfoldTransitionProgressProvider.TransitionProgressListener transitionProgressListener) {
        k.m(transitionProgressListener, "listener");
        this.listeners.add(transitionProgressListener);
    }

    @Override // com.android.systemui.unfold.util.CallbackController
    public void removeCallback(UnfoldTransitionProgressProvider.TransitionProgressListener transitionProgressListener) {
        k.m(transitionProgressListener, "listener");
        this.listeners.remove(transitionProgressListener);
    }
}
