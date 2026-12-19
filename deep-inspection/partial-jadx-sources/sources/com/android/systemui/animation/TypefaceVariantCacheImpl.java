package com.android.systemui.animation;

import android.graphics.Typeface;
import android.util.LruCache;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class TypefaceVariantCacheImpl implements TypefaceVariantCache {
    private Typeface baseTypeface;
    private final LruCache<String, Typeface> cache;

    public TypefaceVariantCacheImpl(Typeface typeface) {
        k.m(typeface, "baseTypeface");
        this.baseTypeface = typeface;
        this.cache = new LruCache<>(5);
    }

    public final Typeface getBaseTypeface() {
        return this.baseTypeface;
    }

    @Override // com.android.systemui.animation.TypefaceVariantCache
    public Typeface getTypefaceForVariant(String str) {
        if (str == null) {
            return this.baseTypeface;
        }
        Typeface typeface = this.cache.get(str);
        if (typeface != null) {
            return typeface;
        }
        Typeface typefaceCreateVariantTypeface = TypefaceVariantCache.Companion.createVariantTypeface(this.baseTypeface, str);
        this.cache.put(str, typefaceCreateVariantTypeface);
        return typefaceCreateVariantTypeface;
    }

    public final void setBaseTypeface(Typeface typeface) {
        k.m(typeface, "<set-?>");
        this.baseTypeface = typeface;
    }
}
