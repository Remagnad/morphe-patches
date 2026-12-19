package com.android.systemui.shared.launcher;

import android.graphics.HardwareRenderer;
import android.view.SurfaceControl;
import android.view.View;
import android.view.ViewRootImpl;
import java.util.function.LongConsumer;

/* JADX INFO: loaded from: classes.dex */
public class ViewRootImplCompat {
    private final ViewRootImpl mViewRoot;

    public ViewRootImplCompat(View view) {
        this.mViewRoot = view == null ? null : view.getViewRootImpl();
    }

    public SurfaceControl getRenderSurfaceControl() {
        ViewRootImpl viewRootImpl = this.mViewRoot;
        if (viewRootImpl == null) {
            return null;
        }
        return viewRootImpl.getSurfaceControl();
    }

    public View getView() {
        ViewRootImpl viewRootImpl = this.mViewRoot;
        if (viewRootImpl == null) {
            return null;
        }
        return viewRootImpl.getView();
    }

    public boolean isValid() {
        return this.mViewRoot != null;
    }

    public void mergeWithNextTransaction(SurfaceControl.Transaction transaction, long j10) {
        ViewRootImpl viewRootImpl = this.mViewRoot;
        if (viewRootImpl != null) {
            viewRootImpl.mergeWithNextTransaction(transaction, j10);
        } else {
            transaction.apply();
        }
    }

    public void registerRtFrameCallback(final LongConsumer longConsumer) {
        ViewRootImpl viewRootImpl = this.mViewRoot;
        if (viewRootImpl != null) {
            viewRootImpl.registerRtFrameCallback(new HardwareRenderer.FrameDrawingCallback() { // from class: com.android.systemui.shared.launcher.ViewRootImplCompat.1
                public void onFrameDraw(long j10) {
                    longConsumer.accept(j10);
                }
            });
        }
    }
}
