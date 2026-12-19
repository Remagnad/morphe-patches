package com.android.systemui.flags;

import android.content.ContentResolver;
import android.database.ContentObserver;
import android.provider.Settings;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class FlagSettingsHelper {
    private final ContentResolver contentResolver;

    public FlagSettingsHelper(ContentResolver contentResolver) {
        k.m(contentResolver, "contentResolver");
        this.contentResolver = contentResolver;
    }

    public final String getString(String str) {
        k.m(str, "key");
        return Settings.Global.getString(this.contentResolver, str);
    }

    public final String getStringFromSecure(String str) {
        k.m(str, "key");
        return Settings.Secure.getString(this.contentResolver, str);
    }

    public final void registerContentObserver(String str, boolean z2, ContentObserver contentObserver) {
        k.m(str, FlagManager.EXTRA_NAME);
        k.m(contentObserver, "observer");
        this.contentResolver.registerContentObserver(Settings.Secure.getUriFor(str), z2, contentObserver);
    }

    public final void unregisterContentObserver(ContentObserver contentObserver) {
        k.m(contentObserver, "observer");
        this.contentResolver.unregisterContentObserver(contentObserver);
    }
}
