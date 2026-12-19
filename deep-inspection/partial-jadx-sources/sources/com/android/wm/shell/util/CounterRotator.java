package com.android.wm.shell.util;

import android.graphics.Point;
import android.util.RotationUtils;
import android.view.SurfaceControl;

/* JADX INFO: loaded from: classes.dex */
public class CounterRotator {
    private SurfaceControl mSurface = null;

    public void addChild(SurfaceControl.Transaction transaction, SurfaceControl surfaceControl) {
        SurfaceControl surfaceControl2 = this.mSurface;
        if (surfaceControl2 == null) {
            return;
        }
        transaction.reparent(surfaceControl, surfaceControl2);
    }

    public void cleanUp(SurfaceControl.Transaction transaction) {
        SurfaceControl surfaceControl = this.mSurface;
        if (surfaceControl == null) {
            return;
        }
        transaction.remove(surfaceControl);
    }

    public SurfaceControl getSurface() {
        return this.mSurface;
    }

    public void setup(SurfaceControl.Transaction transaction, SurfaceControl surfaceControl, int i6, float f10, float f11) {
        if (i6 == 0) {
            return;
        }
        SurfaceControl surfaceControlBuild = new SurfaceControl.Builder().setName("Transition Unrotate").setContainerLayer().setParent(surfaceControl).build();
        this.mSurface = surfaceControlBuild;
        RotationUtils.rotateSurface(transaction, surfaceControlBuild, i6);
        Point point = new Point(0, 0);
        if (i6 % 2 != 0) {
            f11 = f10;
            f10 = f11;
        }
        RotationUtils.rotatePoint(point, i6, (int) f10, (int) f11);
        transaction.setPosition(this.mSurface, point.x, point.y);
        transaction.show(this.mSurface);
    }
}
