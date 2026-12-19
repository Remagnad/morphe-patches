package com.honeyspace.search.plugin.honeyboard;

import android.net.Uri;
import android.text.TextUtils;
import c9.h;
import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class ContactsBeeContent extends BeeContent {
    public static final Companion Companion = new Companion(null);
    private static final String PROVIDER_AUTHORITY = "com.samsung.android.app.galaxyfinder.honeyboard";

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ContactsBeeContent(Uri uri, String str, String str2) {
        super(uri, str, str2);
        k.m(str, "primaryText");
        k.m(str2, "secondaryText");
        convertUri();
    }

    private final void convertUri() {
        setUri(Uri.parse("content://com.samsung.android.app.galaxyfinder.honeyboard").buildUpon().appendPath(String.valueOf(getUri())).build());
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public ContactsBeeContent(h hVar) {
        String str;
        k.m(hVar, "content");
        Uri uri = hVar.f4210g;
        String str2 = hVar.f4204a;
        if (TextUtils.isEmpty(hVar.f4196p)) {
            if (TextUtils.isEmpty(hVar.f4194n)) {
                str = hVar.f4195o;
            } else {
                str = hVar.f4194n;
            }
        } else {
            str = hVar.f4196p;
        }
        this(uri, str2, str);
    }
}
