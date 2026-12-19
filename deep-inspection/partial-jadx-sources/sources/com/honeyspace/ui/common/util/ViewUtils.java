package com.honeyspace.ui.common.util;

import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.util.Log;
import android.view.View;
import com.android.systemui.shared.launcher.ViewRootImplCompat;
import gi.k;
import java.util.function.BooleanSupplier;
import java.util.function.LongConsumer;

/* JADX INFO: loaded from: classes2.dex */
public final class ViewUtils {
    public static final ViewUtils INSTANCE = new ViewUtils();

    public static final class FrameHandler implements LongConsumer {
        public static final Companion Companion = new Companion(null);
        public static final int MAX_AWAIT_TIME_FOR_DRAWN = 500;
        private final BooleanSupplier mCancelled;
        private int mDeferFrameCount;
        private Runnable mFinishCallback;
        private final Handler mHandler;
        private final ViewRootImplCompat mViewRoot;

        public static final class Companion {
            private Companion() {
            }

            public /* synthetic */ Companion(kotlin.jvm.internal.f fVar) {
                this();
            }
        }

        public FrameHandler(View view, Runnable runnable, BooleanSupplier booleanSupplier) {
            k.m(booleanSupplier, "cancelled");
            this.mDeferFrameCount = 1;
            this.mViewRoot = new ViewRootImplCompat(view);
            this.mFinishCallback = runnable;
            this.mCancelled = booleanSupplier;
            Handler handler = new Handler(Looper.getMainLooper());
            this.mHandler = handler;
            handler.postDelayed(new f(this, 0), 500L);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void _init_$lambda$0(FrameHandler frameHandler) {
            k.m(frameHandler, "this$0");
            if (frameHandler.mFinishCallback != null) {
                Log.e("FrameHandler", "run FinishCallback to force");
                Runnable runnable = frameHandler.mFinishCallback;
                k.j(runnable);
                runnable.run();
                frameHandler.mFinishCallback = null;
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void accept$lambda$1(FrameHandler frameHandler) {
            k.m(frameHandler, "this$0");
            frameHandler.onFrame();
        }

        private final void onFrame() {
            if (this.mCancelled.getAsBoolean()) {
                return;
            }
            int i6 = this.mDeferFrameCount;
            if (i6 > 0) {
                this.mDeferFrameCount = i6 - 1;
                schedule();
                return;
            }
            Runnable runnable = this.mFinishCallback;
            if (runnable != null) {
                runnable.run();
                this.mFinishCallback = null;
            }
        }

        private final void postAsyncCallback(Handler handler, Runnable runnable) {
            Message messageObtain = Message.obtain(handler, runnable);
            messageObtain.setAsynchronous(true);
            handler.sendMessage(messageObtain);
        }

        @Override // java.util.function.LongConsumer
        public void accept(long j10) {
            postAsyncCallback(this.mHandler, new f(this, 1));
        }

        @Override // java.util.function.LongConsumer
        public LongConsumer andThen(LongConsumer longConsumer) {
            k.m(longConsumer, "after");
            LongConsumer longConsumerAndThen = super.andThen(longConsumer);
            k.l(longConsumerAndThen, "super.andThen(after)");
            return longConsumerAndThen;
        }

        public final BooleanSupplier getMCancelled() {
            return this.mCancelled;
        }

        public final int getMDeferFrameCount() {
            return this.mDeferFrameCount;
        }

        public final Runnable getMFinishCallback() {
            return this.mFinishCallback;
        }

        public final Handler getMHandler() {
            return this.mHandler;
        }

        public final ViewRootImplCompat getMViewRoot() {
            return this.mViewRoot;
        }

        public final boolean schedule() {
            ViewRootImplCompat viewRootImplCompat = this.mViewRoot;
            if ((viewRootImplCompat != null ? viewRootImplCompat.getView() : null) == null) {
                this.mFinishCallback = null;
                return false;
            }
            this.mViewRoot.registerRtFrameCallback(this);
            this.mViewRoot.getView().invalidate();
            return true;
        }

        public final void setMDeferFrameCount(int i6) {
            this.mDeferFrameCount = i6;
        }

        public final void setMFinishCallback(Runnable runnable) {
            this.mFinishCallback = runnable;
        }
    }

    private ViewUtils() {
    }

    public static /* synthetic */ boolean postFrameDrawn$default(ViewUtils viewUtils, View view, Runnable runnable, BooleanSupplier booleanSupplier, int i6, Object obj) {
        if ((i6 & 4) != 0) {
            booleanSupplier = new BooleanSupplier() { // from class: com.honeyspace.ui.common.util.e
                @Override // java.util.function.BooleanSupplier
                public final boolean getAsBoolean() {
                    return ViewUtils.postFrameDrawn$lambda$0();
                }
            };
        }
        return viewUtils.postFrameDrawn(view, runnable, booleanSupplier);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean postFrameDrawn$lambda$0() {
        return false;
    }

    public final boolean postFrameDrawn(View view, Runnable runnable) {
        return postFrameDrawn$default(this, view, runnable, null, 4, null);
    }

    public final boolean postFrameDrawn(View view, Runnable runnable, BooleanSupplier booleanSupplier) {
        k.m(booleanSupplier, "canceled");
        return new FrameHandler(view, runnable, booleanSupplier).schedule();
    }
}
