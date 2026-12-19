package com.honeyspace.transition.utils;

import android.os.Handler;
import android.os.Message;
import android.view.SurfaceControl;
import android.view.View;
import com.android.systemui.shared.launcher.ScTransactionCompat;
import com.android.systemui.shared.launcher.ViewRootImplCompat;
import gi.k;
import java.util.function.Consumer;
import java.util.function.LongConsumer;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public class SurfaceTransactionApplier extends ReleaseCheck {
    public static final Companion Companion = new Companion(null);
    private static final int MSG_UPDATE_SEQUENCE_NUMBER = 0;
    private final Handler applyHandler;
    private final SurfaceControl barrierSurfaceControl;
    private int lastSequenceNumber;
    private final ViewRootImplCompat targetViewRootImpl;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public final void create(final View view, final Consumer<SurfaceTransactionApplier> consumer) {
            k.m(consumer, "callback");
            if (view == null) {
                consumer.accept(null);
            } else if (view.isAttachedToWindow()) {
                consumer.accept(new SurfaceTransactionApplier(view));
            } else {
                view.addOnAttachStateChangeListener(new View.OnAttachStateChangeListener() { // from class: com.honeyspace.transition.utils.SurfaceTransactionApplier$Companion$create$1
                    @Override // android.view.View.OnAttachStateChangeListener
                    public void onViewAttachedToWindow(View view2) {
                        k.m(view2, "v");
                        view.removeOnAttachStateChangeListener(this);
                        consumer.accept(new SurfaceTransactionApplier(view));
                    }

                    @Override // android.view.View.OnAttachStateChangeListener
                    public void onViewDetachedFromWindow(View view2) {
                        k.m(view2, "v");
                    }
                });
            }
        }
    }

    public SurfaceTransactionApplier(View view) {
        k.m(view, "targetView");
        ViewRootImplCompat viewRootImplCompat = new ViewRootImplCompat(view);
        this.targetViewRootImpl = viewRootImplCompat;
        this.barrierSurfaceControl = viewRootImplCompat.getRenderSurfaceControl();
        this.applyHandler = new Handler(new Handler.Callback() { // from class: com.honeyspace.transition.utils.c
            @Override // android.os.Handler.Callback
            public final boolean handleMessage(Message message) {
                return SurfaceTransactionApplier._init_$lambda$0(this.f6481e, message);
            }
        });
        setCanRelease(true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean _init_$lambda$0(SurfaceTransactionApplier surfaceTransactionApplier, Message message) {
        k.m(surfaceTransactionApplier, "this$0");
        k.m(message, "msg");
        return surfaceTransactionApplier.onApplyMessage(message);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void scheduleApply$lambda$1(SurfaceTransactionApplier surfaceTransactionApplier, int i6, ScTransactionCompat scTransactionCompat, long j10) {
        k.m(surfaceTransactionApplier, "this$0");
        k.m(scTransactionCompat, "$t");
        SurfaceControl surfaceControl = surfaceTransactionApplier.barrierSurfaceControl;
        if (surfaceControl == null || !surfaceControl.isValid()) {
            Message.obtain(surfaceTransactionApplier.applyHandler, 0, i6, 0).sendToTarget();
        } else {
            surfaceTransactionApplier.targetViewRootImpl.mergeWithNextTransaction(scTransactionCompat.mTransaction, j10);
            Message.obtain(surfaceTransactionApplier.applyHandler, 0, i6, 0).sendToTarget();
        }
    }

    public final boolean onApplyMessage(Message message) {
        k.m(message, "msg");
        if (message.what != 0) {
            return false;
        }
        setCanRelease(message.arg1 == this.lastSequenceNumber);
        return true;
    }

    public final void scheduleApply(SurfaceTransaction surfaceTransaction) {
        k.m(surfaceTransaction, "params");
        View view = this.targetViewRootImpl.getView();
        if (view == null) {
            return;
        }
        final ScTransactionCompat transaction = surfaceTransaction.getTransaction();
        final int i6 = this.lastSequenceNumber + 1;
        this.lastSequenceNumber = i6;
        setCanRelease(false);
        this.targetViewRootImpl.registerRtFrameCallback(new LongConsumer() { // from class: com.honeyspace.transition.utils.b
            @Override // java.util.function.LongConsumer
            public final void accept(long j10) {
                SurfaceTransactionApplier.scheduleApply$lambda$1(this.f6478a, i6, transaction, j10);
            }
        });
        view.invalidate();
    }
}
