package com.android.systemui.shared.launcher;

import android.media.session.MediaSessionManager;
import android.view.KeyEvent;

/* JADX INFO: loaded from: classes.dex */
public class MediaSessionManagerCompat {
    public static void dispatchVolumeKeyEventAsSystemService(MediaSessionManager mediaSessionManager, KeyEvent keyEvent, int i6) {
        mediaSessionManager.dispatchVolumeKeyEventAsSystemService(keyEvent, i6);
    }
}
