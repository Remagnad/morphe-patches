package com.android.systemui.animation;

import android.graphics.fonts.Font;
import android.graphics.fonts.FontVariationAxis;
import android.util.Log;
import android.util.LruCache;
import gi.k;
import i4.e;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import k9.c;
import kotlin.jvm.internal.f;
import nm.j;
import nm.m;

/* JADX INFO: loaded from: classes.dex */
public final class FontInterpolator {
    private final int cacheMaxEntries;
    private final LruCache<InterpKey, Font> interpCache;
    private final InterpKey tmpInterpKey;
    private final VarFontKey tmpVarFontKey;
    private final LruCache<VarFontKey, Font> verFontCache;
    public static final Companion Companion = new Companion(null);
    private static final String LOG_TAG = "FontInterpolator";
    private static final boolean DEBUG = Log.isLoggable(LOG_TAG, 3);
    private static final FontVariationAxis[] EMPTY_AXES = new FontVariationAxis[0];

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public final boolean canInterpolate(Font font, Font font2) {
            k.m(font, "start");
            k.m(font2, "end");
            return font.getTtcIndex() == font2.getTtcIndex() && font.getSourceIdentifier() == font2.getSourceIdentifier();
        }
    }

    public static final class InterpKey {

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        private Font f4843l;
        private float progress;

        /* JADX INFO: renamed from: r, reason: collision with root package name */
        private Font f4844r;

        public InterpKey(Font font, Font font2, float f10) {
            this.f4843l = font;
            this.f4844r = font2;
            this.progress = f10;
        }

        public static /* synthetic */ InterpKey copy$default(InterpKey interpKey, Font font, Font font2, float f10, int i6, Object obj) {
            if ((i6 & 1) != 0) {
                font = interpKey.f4843l;
            }
            if ((i6 & 2) != 0) {
                font2 = interpKey.f4844r;
            }
            if ((i6 & 4) != 0) {
                f10 = interpKey.progress;
            }
            return interpKey.copy(font, font2, f10);
        }

        public final Font component1() {
            return this.f4843l;
        }

        public final Font component2() {
            return this.f4844r;
        }

        public final float component3() {
            return this.progress;
        }

        public final InterpKey copy(Font font, Font font2, float f10) {
            return new InterpKey(font, font2, f10);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof InterpKey)) {
                return false;
            }
            InterpKey interpKey = (InterpKey) obj;
            return k.d(this.f4843l, interpKey.f4843l) && k.d(this.f4844r, interpKey.f4844r) && Float.compare(this.progress, interpKey.progress) == 0;
        }

        public final Font getL() {
            return this.f4843l;
        }

        public final float getProgress() {
            return this.progress;
        }

        public final Font getR() {
            return this.f4844r;
        }

        public int hashCode() {
            Font font = this.f4843l;
            int iHashCode = (font == null ? 0 : font.hashCode()) * 31;
            Font font2 = this.f4844r;
            return Float.hashCode(this.progress) + ((iHashCode + (font2 != null ? font2.hashCode() : 0)) * 31);
        }

        public final void set(Font font, Font font2, float f10) {
            k.m(font, "l");
            k.m(font2, "r");
            this.f4843l = font;
            this.f4844r = font2;
            this.progress = f10;
        }

        public final void setL(Font font) {
            this.f4843l = font;
        }

        public final void setProgress(float f10) {
            this.progress = f10;
        }

        public final void setR(Font font) {
            this.f4844r = font;
        }

        public String toString() {
            return "InterpKey(l=" + this.f4843l + ", r=" + this.f4844r + ", progress=" + this.progress + ")";
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public FontInterpolator() {
        this(null, 1, 0 == true ? 1 : 0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final float adjustItalic(float f10) {
        return coerceInWithStep(f10, 0.0f, 1.0f, 0.1f);
    }

    private final float coerceInWithStep(float f10, float f11, float f12, float f13) {
        return ((int) (c.n(f10, f11, f12) / f13)) * f13;
    }

    public final int getCacheMaxEntries() {
        return this.cacheMaxEntries;
    }

    public final Font lerp(Font font, Font font2, float f10) throws IOException {
        k.m(font, "start");
        k.m(font2, "end");
        if (f10 == 0.0f) {
            return font;
        }
        if (f10 == 1.0f) {
            return font2;
        }
        FontVariationAxis[] axes = font.getAxes();
        if (axes == null) {
            axes = EMPTY_AXES;
        }
        FontVariationAxis[] axes2 = font2.getAxes();
        if (axes2 == null) {
            axes2 = EMPTY_AXES;
        }
        if (axes.length == 0) {
            if (axes2.length == 0) {
                return font;
            }
        }
        this.tmpInterpKey.set(font, font2, f10);
        Font font3 = this.interpCache.get(this.tmpInterpKey);
        if (font3 != null) {
            if (DEBUG) {
                Log.d(LOG_TAG, "[" + f10 + "] Interp. cache hit for " + this.tmpInterpKey);
            }
            return font3;
        }
        List<FontVariationAxis> listLerp = lerp(axes, axes2, new FontInterpolator$lerp$newAxes$1(f10, this));
        this.tmpVarFontKey.set(font, listLerp);
        Font font4 = this.verFontCache.get(this.tmpVarFontKey);
        if (font4 != null) {
            this.interpCache.put(new InterpKey(font, font2, f10), font4);
            if (DEBUG) {
                Log.d(LOG_TAG, "[" + f10 + "] Axis cache hit for " + this.tmpVarFontKey);
            }
            return font4;
        }
        Font fontBuild = new Font.Builder(font).setFontVariationSettings((FontVariationAxis[]) listLerp.toArray(new FontVariationAxis[0])).build();
        this.interpCache.put(new InterpKey(font, font2, f10), fontBuild);
        this.verFontCache.put(new VarFontKey(font, listLerp), fontBuild);
        Log.e(LOG_TAG, "[" + f10 + "] Cache MISS for " + this.tmpInterpKey + " / " + this.tmpVarFontKey);
        k.l(fontBuild, "newFont");
        return fontBuild;
    }

    public FontInterpolator(Integer num) {
        int iIntValue = num != null ? num.intValue() * 2 : 10;
        this.cacheMaxEntries = iIntValue;
        this.interpCache = new LruCache<>(iIntValue);
        this.verFontCache = new LruCache<>(iIntValue);
        this.tmpInterpKey = new InterpKey(null, null, 0.0f);
        this.tmpVarFontKey = new VarFontKey(0, 0, new ArrayList());
    }

    public static final class VarFontKey {
        private int index;
        private final List<FontVariationAxis> sortedAxes;
        private int sourceId;

        public VarFontKey(int i6, int i10, List<FontVariationAxis> list) {
            k.m(list, "sortedAxes");
            this.sourceId = i6;
            this.index = i10;
            this.sortedAxes = list;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ VarFontKey copy$default(VarFontKey varFontKey, int i6, int i10, List list, int i11, Object obj) {
            if ((i11 & 1) != 0) {
                i6 = varFontKey.sourceId;
            }
            if ((i11 & 2) != 0) {
                i10 = varFontKey.index;
            }
            if ((i11 & 4) != 0) {
                list = varFontKey.sortedAxes;
            }
            return varFontKey.copy(i6, i10, list);
        }

        public final int component1() {
            return this.sourceId;
        }

        public final int component2() {
            return this.index;
        }

        public final List<FontVariationAxis> component3() {
            return this.sortedAxes;
        }

        public final VarFontKey copy(int i6, int i10, List<FontVariationAxis> list) {
            k.m(list, "sortedAxes");
            return new VarFontKey(i6, i10, list);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof VarFontKey)) {
                return false;
            }
            VarFontKey varFontKey = (VarFontKey) obj;
            return this.sourceId == varFontKey.sourceId && this.index == varFontKey.index && k.d(this.sortedAxes, varFontKey.sortedAxes);
        }

        public final int getIndex() {
            return this.index;
        }

        public final List<FontVariationAxis> getSortedAxes() {
            return this.sortedAxes;
        }

        public final int getSourceId() {
            return this.sourceId;
        }

        public int hashCode() {
            return this.sortedAxes.hashCode() + e.e(this.index, Integer.hashCode(this.sourceId) * 31, 31);
        }

        public final void set(Font font, List<FontVariationAxis> list) {
            k.m(font, "font");
            k.m(list, "axes");
            this.sourceId = font.getSourceIdentifier();
            this.index = font.getTtcIndex();
            this.sortedAxes.clear();
            this.sortedAxes.addAll(list);
            List<FontVariationAxis> list2 = this.sortedAxes;
            if (list2.size() > 1) {
                nm.k.w0(list2, new Comparator() { // from class: com.android.systemui.animation.FontInterpolator$VarFontKey$set$$inlined$sortBy$1
                    /* JADX WARN: Multi-variable type inference failed */
                    @Override // java.util.Comparator
                    public final int compare(T t10, T t11) {
                        return k.q(((FontVariationAxis) t10).getTag(), ((FontVariationAxis) t11).getTag());
                    }
                });
            }
        }

        public final void setIndex(int i6) {
            this.index = i6;
        }

        public final void setSourceId(int i6) {
            this.sourceId = i6;
        }

        public String toString() {
            int i6 = this.sourceId;
            int i10 = this.index;
            List<FontVariationAxis> list = this.sortedAxes;
            StringBuilder sbS = android.support.v4.media.e.s("VarFontKey(sourceId=", i6, ", index=", i10, ", sortedAxes=");
            sbS.append(list);
            sbS.append(")");
            return sbS.toString();
        }

        /* JADX WARN: Illegal instructions before constructor call */
        public VarFontKey(Font font, List<FontVariationAxis> list) {
            k.m(font, "font");
            k.m(list, "axes");
            int sourceIdentifier = font.getSourceIdentifier();
            int ttcIndex = font.getTtcIndex();
            ArrayList arrayListX0 = m.X0(list);
            if (arrayListX0.size() > 1) {
                nm.k.w0(arrayListX0, new Comparator() { // from class: com.android.systemui.animation.FontInterpolator$VarFontKey$_init_$lambda$1$$inlined$sortBy$1
                    /* JADX WARN: Multi-variable type inference failed */
                    @Override // java.util.Comparator
                    public final int compare(T t10, T t11) {
                        return k.q(((FontVariationAxis) t10).getTag(), ((FontVariationAxis) t11).getTag());
                    }
                });
            }
            this(sourceIdentifier, ttcIndex, arrayListX0);
        }
    }

    public /* synthetic */ FontInterpolator(Integer num, int i6, f fVar) {
        this((i6 & 1) != 0 ? null : num);
    }

    private final List<FontVariationAxis> lerp(FontVariationAxis[] fontVariationAxisArr, FontVariationAxis[] fontVariationAxisArr2, um.f fVar) {
        int iCompareTo;
        int i6;
        FontVariationAxis fontVariationAxis;
        if (fontVariationAxisArr.length > 1) {
            j.k1(fontVariationAxisArr, new Comparator() { // from class: com.android.systemui.animation.FontInterpolator$lerp$$inlined$sortBy$1
                /* JADX WARN: Multi-variable type inference failed */
                @Override // java.util.Comparator
                public final int compare(T t10, T t11) {
                    return k.q(((FontVariationAxis) t10).getTag(), ((FontVariationAxis) t11).getTag());
                }
            });
        }
        if (fontVariationAxisArr2.length > 1) {
            j.k1(fontVariationAxisArr2, new Comparator() { // from class: com.android.systemui.animation.FontInterpolator$lerp$$inlined$sortBy$2
                /* JADX WARN: Multi-variable type inference failed */
                @Override // java.util.Comparator
                public final int compare(T t10, T t11) {
                    return k.q(((FontVariationAxis) t10).getTag(), ((FontVariationAxis) t11).getTag());
                }
            });
        }
        ArrayList arrayList = new ArrayList();
        int i10 = 0;
        int i11 = 0;
        while (true) {
            if (i10 >= fontVariationAxisArr.length && i11 >= fontVariationAxisArr2.length) {
                return arrayList;
            }
            String tag = i10 < fontVariationAxisArr.length ? fontVariationAxisArr[i10].getTag() : null;
            String tag2 = i11 < fontVariationAxisArr2.length ? fontVariationAxisArr2[i11].getTag() : null;
            if (tag == null) {
                iCompareTo = 1;
            } else {
                iCompareTo = tag2 == null ? -1 : tag.compareTo(tag2);
            }
            if (iCompareTo == 0) {
                k.j(tag);
                int i12 = i11 + 1;
                fontVariationAxis = new FontVariationAxis(tag, ((Number) fVar.invoke(tag, Float.valueOf(fontVariationAxisArr[i10].getStyleValue()), Float.valueOf(fontVariationAxisArr2[i11].getStyleValue()))).floatValue());
                i10++;
                i6 = i12;
            } else if (iCompareTo < 0) {
                k.j(tag);
                FontVariationAxis fontVariationAxis2 = new FontVariationAxis(tag, ((Number) fVar.invoke(tag, Float.valueOf(fontVariationAxisArr[i10].getStyleValue()), null)).floatValue());
                i6 = i11;
                fontVariationAxis = fontVariationAxis2;
                i10++;
            } else {
                k.j(tag2);
                i6 = i11 + 1;
                fontVariationAxis = new FontVariationAxis(tag2, ((Number) fVar.invoke(tag2, null, Float.valueOf(fontVariationAxisArr2[i11].getStyleValue()))).floatValue());
            }
            arrayList.add(fontVariationAxis);
            i11 = i6;
        }
    }
}
