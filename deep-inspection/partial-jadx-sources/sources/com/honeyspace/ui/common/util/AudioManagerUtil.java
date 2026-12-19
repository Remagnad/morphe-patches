package com.honeyspace.ui.common.util;

import android.content.Context;
import android.media.AudioManager;
import com.honeyspace.common.di.HoneySpaceScoped;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes2.dex */
@HoneySpaceScoped
public final class AudioManagerUtil {
    private final AudioManager audioManager;
    private final Context context;

    @Inject
    public AudioManagerUtil(@ApplicationContext Context context) {
        k.m(context, "context");
        this.context = context;
        Object systemService = context.getSystemService("audio");
        this.audioManager = systemService instanceof AudioManager ? (AudioManager) systemService : null;
    }

    public final void playSoundEffectForDragAndDrop() {
        AudioManager audioManager = this.audioManager;
        if (audioManager != null) {
            audioManager.playSoundEffect(106);
        }
    }
}
