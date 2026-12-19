package com.android.systemui.animation;

import android.graphics.Typeface;
import android.graphics.fonts.FontVariationAxis;
import gi.k;
import java.util.ArrayList;
import java.util.function.Predicate;
import nm.j;

/* JADX INFO: loaded from: classes.dex */
public interface TypefaceVariantCache {
    public static final Companion Companion = Companion.$$INSTANCE;

    public static final class Companion {
        static final /* synthetic */ Companion $$INSTANCE = new Companion();

        private Companion() {
        }

        public final Typeface createVariantTypeface(final Typeface typeface, String str) {
            k.m(typeface, "baseTypeface");
            if (str == null || str.length() == 0) {
                return typeface;
            }
            FontVariationAxis[] fontVariationAxisArrFromFontVariationSettings = FontVariationAxis.fromFontVariationSettings(str);
            k.l(fontVariationAxisArrFromFontVariationSettings, "fromFontVariationSettings(fVar)");
            ArrayList arrayListN1 = j.n1(fontVariationAxisArrFromFontVariationSettings);
            arrayListN1.removeIf(new Predicate() { // from class: com.android.systemui.animation.TypefaceVariantCache$Companion$createVariantTypeface$1
                @Override // java.util.function.Predicate
                public final boolean test(FontVariationAxis fontVariationAxis) {
                    return !typeface.isSupportedAxes(fontVariationAxis.getOpenTypeTagValue());
                }
            });
            if (arrayListN1.isEmpty()) {
                return typeface;
            }
            Typeface typefaceCreateFromTypefaceWithVariation = Typeface.createFromTypefaceWithVariation(typeface, arrayListN1);
            k.l(typefaceCreateFromTypefaceWithVariation, "createFromTypefaceWithVa…ation(baseTypeface, axes)");
            return typefaceCreateFromTypefaceWithVariation;
        }
    }

    Typeface getTypefaceForVariant(String str);
}
