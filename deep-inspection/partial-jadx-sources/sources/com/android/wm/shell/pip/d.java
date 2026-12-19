package com.android.wm.shell.pip;

import android.app.PictureInPictureParams;
import android.content.ComponentName;
import android.content.pm.ActivityInfo;
import android.graphics.Rect;
import android.os.IInterface;
import android.view.SurfaceControl;

/* JADX INFO: loaded from: classes.dex */
public interface d extends IInterface {
    void B(int i6, ComponentName componentName, Rect rect, SurfaceControl surfaceControl);

    void C();

    void H(int i6);

    void I(int i6, boolean z2);

    void Q(int i6, ComponentName componentName);

    void a(int i6, boolean z2);

    void b(g gVar);

    Rect m(ComponentName componentName, ActivityInfo activityInfo, PictureInPictureParams pictureInPictureParams, int i6, Rect rect);
}
