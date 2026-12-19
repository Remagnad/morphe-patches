package com.samsung.android.gtscell.data;

import android.net.Uri;
import com.honeyspace.common.constants.ParserConstants;
import gi.k;
import nm.p;

/* JADX INFO: loaded from: classes2.dex */
public final class GtsEmbeddedItemBuilder {
    private GtsItemFormat format;
    private String key;
    private int revision;
    private String value;

    public GtsEmbeddedItemBuilder() {
        this.format = GtsItemFormat.FORMAT_TEXT;
        this.key = "";
        this.value = "";
        this.revision = 1;
    }

    public final GtsItem build() {
        return new GtsItem(3, this.format, this.key, this.value, p.f18314e, null, null, this.revision, 0, 256, null);
    }

    public final int getRevision() {
        return this.revision;
    }

    public final GtsEmbeddedItemBuilder setBoolean(String str, boolean z2) {
        k.n(str, "key");
        this.format = GtsItemFormat.FORMAT_BOOLEAN;
        this.key = str;
        this.value = String.valueOf(z2);
        return this;
    }

    public final GtsEmbeddedItemBuilder setDouble(String str, double d3) {
        k.n(str, "key");
        this.format = GtsItemFormat.FORMAT_DOUBLE;
        this.key = str;
        this.value = String.valueOf(d3);
        return this;
    }

    public final GtsEmbeddedItemBuilder setInt(String str, int i6) {
        k.n(str, "key");
        this.format = GtsItemFormat.FORMAT_INT;
        this.key = str;
        this.value = String.valueOf(i6);
        return this;
    }

    public final GtsEmbeddedItemBuilder setLong(String str, long j10) {
        k.n(str, "key");
        this.format = GtsItemFormat.FORMAT_LONG;
        this.key = str;
        this.value = String.valueOf(j10);
        return this;
    }

    public final void setRevision(int i6) {
        this.revision = i6;
    }

    public final GtsEmbeddedItemBuilder setText(String str, String str2) {
        k.n(str, "key");
        k.n(str2, "value");
        this.format = GtsItemFormat.FORMAT_TEXT;
        this.key = str;
        this.value = str2;
        return this;
    }

    public final GtsEmbeddedItemBuilder setUri(String str, Uri uri) {
        k.n(str, "key");
        k.n(uri, "value");
        this.format = GtsItemFormat.FORMAT_URI;
        this.key = str;
        String string = uri.toString();
        k.i(string, "value.toString()");
        this.value = string;
        return this;
    }

    public final GtsEmbeddedItemBuilder setUrl(String str, String str2) {
        k.n(str, "key");
        k.n(str2, "value");
        this.format = GtsItemFormat.FORMAT_URL;
        this.key = str;
        this.value = str2;
        return this;
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public GtsEmbeddedItemBuilder(GtsItem gtsItem) {
        this();
        k.n(gtsItem, ParserConstants.TAG_ITEM);
        this.format = gtsItem.getFormat();
        this.key = gtsItem.getKey();
        this.value = gtsItem.getValue();
        this.revision = gtsItem.getRevision();
    }
}
