package com.honeyspace.search.plugin.honeyboard;

import android.net.Uri;
import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class NetflixBeeContent extends BeeContent {
    public static final Companion Companion = new Companion(null);
    private static final String PROVIDER_AUTHORITY = "com.samsung.android.app.galaxyfinder.honeyboard";
    private Uri iconUri;
    private final String link;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public NetflixBeeContent(String str, String str2, Uri uri) {
        super(null, str, "");
        k.m(str2, "link");
        k.m(uri, "iconUri");
        this.link = str2;
        this.iconUri = uri;
        setUri(convertUri());
    }

    private final Uri convertUri() {
        return Uri.parse("content://com.samsung.android.app.galaxyfinder.honeyboard").buildUpon().appendPath(this.iconUri.toString()).build();
    }

    public final String getLink() {
        return this.link;
    }
}
