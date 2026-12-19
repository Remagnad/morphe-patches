package com.android.systemui.plugins;

import android.graphics.drawable.Drawable;
import gi.k;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public interface ClockProvider {

    public static final class DefaultImpls {
        public static ClockController createClock(ClockProvider clockProvider, String str) {
            k.m(str, "id");
            return clockProvider.createClock(new ClockSettings(str, null));
        }
    }

    ClockController createClock(ClockSettings clockSettings);

    ClockController createClock(String str);

    Drawable getClockThumbnail(String str);

    List<ClockMetadata> getClocks();
}
