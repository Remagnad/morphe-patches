package com.samsung.android.rubin.sdk.common;

import android.net.Uri;
import gi.k;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public interface UsingUri {
    public static final Companion Companion = Companion.$$INSTANCE;

    public static final class Companion {
        static final /* synthetic */ Companion $$INSTANCE = new Companion();
        private static final Uri NOT_USING_URI;

        static {
            Uri uri = Uri.EMPTY;
            k.l(uri, "EMPTY");
            NOT_USING_URI = uri;
        }

        private Companion() {
        }

        public final Uri getNOT_USING_URI() {
            return NOT_USING_URI;
        }
    }

    List<Uri> getUris();
}
