package com.android.systemui.shared.launcher;

import android.graphics.HardwareRenderer;
import android.graphics.Matrix;
import android.graphics.Rect;
import android.os.Handler;
import android.os.Message;
import android.os.Trace;
import android.view.SurfaceControl;
import android.view.View;
import android.view.ViewRootImpl;
import i4.e;
import java.util.function.Consumer;

/* JADX INFO: loaded from: classes.dex */
public class SyncRtSurfaceTransactionApplierCompat {
    public static final int FLAG_ALL = -1;
    public static final int FLAG_ALPHA = 1;
    public static final int FLAG_BACKGROUND_BLUR_RADIUS = 32;
    public static final int FLAG_CORNER_RADIUS = 16;
    public static final int FLAG_LAYER = 8;
    public static final int FLAG_MATRIX = 2;
    public static final int FLAG_RELATIVE_LAYER = 128;
    public static final int FLAG_SHADOW_RADIUS = 256;
    public static final int FLAG_VISIBILITY = 64;
    public static final int FLAG_WINDOW_CROP = 4;
    private static final int MSG_UPDATE_SEQUENCE_NUMBER = 0;
    private Runnable mAfterApplyCallback;
    private final Handler mApplyHandler;
    private final SurfaceControl mBarrierSurfaceControl;
    private final ViewRootImpl mTargetViewRootImpl;
    private int mSequenceNumber = 0;
    private int mPendingSequenceNumber = 0;

    public static class SurfaceParams {
        public final float alpha;
        public final int backgroundBlurRadius;
        public final float cornerRadius;
        private final int flags;
        public final int layer;
        private final float[] mTmpValues;
        public final Matrix matrix;
        public final int relativeLayer;
        public final SurfaceControl relativeTo;
        public final float shadowRadius;
        public final SurfaceControl surface;
        public final boolean visible;
        public final Rect windowCrop;

        public static class Builder {
            float alpha;
            int backgroundBlurRadius;
            float cornerRadius;
            int flags;
            int layer;
            Matrix matrix;
            int relativeLayer;
            SurfaceControl relativeTo;
            float shadowRadius;
            final SurfaceControl surface;
            boolean visible;
            Rect windowCrop;

            public Builder(SurfaceControl surfaceControl) {
                this.surface = surfaceControl;
            }

            public SurfaceParams build() {
                return new SurfaceParams(this.surface, this.flags, this.alpha, this.matrix, this.windowCrop, this.layer, this.relativeTo, this.relativeLayer, this.cornerRadius, this.backgroundBlurRadius, this.visible, this.shadowRadius, 0);
            }

            public Builder withAlpha(float f10) {
                this.alpha = f10;
                this.flags |= 1;
                return this;
            }

            public Builder withBackgroundBlur(int i6) {
                this.backgroundBlurRadius = i6;
                this.flags |= 32;
                return this;
            }

            public Builder withCornerRadius(float f10) {
                this.cornerRadius = f10;
                this.flags |= 16;
                return this;
            }

            public Builder withLayer(int i6) {
                this.layer = i6;
                this.flags |= 8;
                return this;
            }

            public Builder withMatrix(Matrix matrix) {
                this.matrix = new Matrix(matrix);
                this.flags |= 2;
                return this;
            }

            public Builder withRelativeLayerTo(SurfaceControl surfaceControl, int i6) {
                this.relativeTo = surfaceControl;
                this.relativeLayer = i6;
                this.flags |= 128;
                return this;
            }

            public Builder withShadowRadius(float f10) {
                this.shadowRadius = f10;
                this.flags |= 256;
                return this;
            }

            public Builder withVisibility(boolean z2) {
                this.visible = z2;
                this.flags |= 64;
                return this;
            }

            public Builder withWindowCrop(Rect rect) {
                this.windowCrop = new Rect(rect);
                this.flags |= 4;
                return this;
            }
        }

        public /* synthetic */ SurfaceParams(SurfaceControl surfaceControl, int i6, float f10, Matrix matrix, Rect rect, int i10, SurfaceControl surfaceControl2, int i11, float f11, int i12, boolean z2, float f12, int i13) {
            this(surfaceControl, i6, f10, matrix, rect, i10, surfaceControl2, i11, f11, i12, z2, f12);
        }

        public void applyTo(SurfaceControl.Transaction transaction) {
            if ((this.flags & 2) != 0) {
                transaction.setMatrix(this.surface, this.matrix, this.mTmpValues);
            }
            if ((this.flags & 4) != 0) {
                transaction.setWindowCrop(this.surface, this.windowCrop);
            }
            if ((this.flags & 1) != 0) {
                transaction.setAlpha(this.surface, this.alpha);
            }
            if ((this.flags & 8) != 0) {
                transaction.setLayer(this.surface, this.layer);
            }
            if ((this.flags & 16) != 0) {
                transaction.setCornerRadius(this.surface, this.cornerRadius);
            }
            if ((this.flags & 32) != 0) {
                transaction.setBackgroundBlurRadius(this.surface, this.backgroundBlurRadius);
            }
            if ((this.flags & 64) != 0) {
                if (this.visible) {
                    transaction.show(this.surface);
                } else {
                    transaction.hide(this.surface);
                }
            }
            if ((this.flags & 128) != 0) {
                transaction.setRelativeLayer(this.surface, this.relativeTo, this.relativeLayer);
            }
            if ((this.flags & 256) != 0) {
                transaction.setShadowRadius(this.surface, this.shadowRadius);
            }
        }

        private SurfaceParams(SurfaceControl surfaceControl, int i6, float f10, Matrix matrix, Rect rect, int i10, SurfaceControl surfaceControl2, int i11, float f11, int i12, boolean z2, float f12) {
            this.mTmpValues = new float[9];
            this.flags = i6;
            this.surface = surfaceControl;
            this.alpha = f10;
            this.matrix = matrix;
            this.windowCrop = rect;
            this.layer = i10;
            this.relativeTo = surfaceControl2;
            this.relativeLayer = i11;
            this.cornerRadius = f11;
            this.backgroundBlurRadius = i12;
            this.visible = z2;
            this.shadowRadius = f12;
        }
    }

    public SyncRtSurfaceTransactionApplierCompat(View view) {
        ViewRootImpl viewRootImpl = view != null ? view.getViewRootImpl() : null;
        this.mTargetViewRootImpl = viewRootImpl;
        this.mBarrierSurfaceControl = viewRootImpl != null ? viewRootImpl.getSurfaceControl() : null;
        this.mApplyHandler = new Handler(new Handler.Callback() { // from class: com.android.systemui.shared.launcher.SyncRtSurfaceTransactionApplierCompat.1
            @Override // android.os.Handler.Callback
            public boolean handleMessage(Message message) {
                if (message.what != 0) {
                    return false;
                }
                SyncRtSurfaceTransactionApplierCompat.this.onApplyMessage(message.arg1);
                return true;
            }
        });
    }

    public static void applyParams(TransactionCompat transactionCompat, SurfaceParams surfaceParams) {
        surfaceParams.applyTo(transactionCompat.mTransaction);
    }

    public static void create(final View view, final Consumer<SyncRtSurfaceTransactionApplierCompat> consumer) {
        if (view == null) {
            consumer.accept(null);
        } else if (view.getViewRootImpl() != null) {
            consumer.accept(new SyncRtSurfaceTransactionApplierCompat(view));
        } else {
            view.addOnAttachStateChangeListener(new View.OnAttachStateChangeListener() { // from class: com.android.systemui.shared.launcher.SyncRtSurfaceTransactionApplierCompat.4
                @Override // android.view.View.OnAttachStateChangeListener
                public void onViewAttachedToWindow(View view2) {
                    view.removeOnAttachStateChangeListener(this);
                    consumer.accept(new SyncRtSurfaceTransactionApplierCompat(view));
                }

                @Override // android.view.View.OnAttachStateChangeListener
                public void onViewDetachedFromWindow(View view2) {
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void onApplyMessage(int i6) {
        Runnable runnable;
        this.mSequenceNumber = i6;
        if (i6 != this.mPendingSequenceNumber || (runnable = this.mAfterApplyCallback) == null) {
            return;
        }
        this.mAfterApplyCallback = null;
        runnable.run();
    }

    public void addAfterApplyCallback(final Runnable runnable) {
        if (this.mSequenceNumber == this.mPendingSequenceNumber) {
            runnable.run();
            return;
        }
        final Runnable runnable2 = this.mAfterApplyCallback;
        if (runnable2 == null) {
            this.mAfterApplyCallback = runnable;
        } else {
            this.mAfterApplyCallback = new Runnable() { // from class: com.android.systemui.shared.launcher.SyncRtSurfaceTransactionApplierCompat.3
                @Override // java.lang.Runnable
                public void run() {
                    runnable.run();
                    runnable2.run();
                }
            };
        }
    }

    public void scheduleApply(final SurfaceParams... surfaceParamsArr) {
        ViewRootImpl viewRootImpl = this.mTargetViewRootImpl;
        if (viewRootImpl == null || viewRootImpl.getView() == null) {
            return;
        }
        final int i6 = this.mPendingSequenceNumber + 1;
        this.mPendingSequenceNumber = i6;
        this.mTargetViewRootImpl.registerRtFrameCallback(new HardwareRenderer.FrameDrawingCallback() { // from class: com.android.systemui.shared.launcher.SyncRtSurfaceTransactionApplierCompat.2
            public void onFrameDraw(long j10) {
                if (SyncRtSurfaceTransactionApplierCompat.this.mBarrierSurfaceControl == null || !SyncRtSurfaceTransactionApplierCompat.this.mBarrierSurfaceControl.isValid()) {
                    Message.obtain(SyncRtSurfaceTransactionApplierCompat.this.mApplyHandler, 0, i6, 0).sendToTarget();
                    return;
                }
                Trace.traceBegin(8L, e.h("Sync transaction frameNumber=", j10));
                SurfaceControl.Transaction transaction = new SurfaceControl.Transaction();
                int length = surfaceParamsArr.length;
                while (true) {
                    length--;
                    if (length < 0) {
                        break;
                    } else {
                        surfaceParamsArr[length].applyTo(transaction);
                    }
                }
                if (SyncRtSurfaceTransactionApplierCompat.this.mTargetViewRootImpl != null) {
                    SyncRtSurfaceTransactionApplierCompat.this.mTargetViewRootImpl.mergeWithNextTransaction(transaction, j10);
                } else {
                    transaction.apply();
                }
                Trace.traceEnd(8L);
                Message.obtain(SyncRtSurfaceTransactionApplierCompat.this.mApplyHandler, 0, i6, 0).sendToTarget();
            }
        });
        this.mTargetViewRootImpl.getView().invalidate();
    }
}
