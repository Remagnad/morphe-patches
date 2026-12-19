package com.samsung.android.gtscell.data;

import android.graphics.Bitmap;
import android.net.Uri;
import com.android.systemui.flags.FlagManager;
import com.honeyspace.ui.common.parser.a;
import gi.k;
import i4.e;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public abstract class GtsExpressionValue {

    public static final class Color extends GtsExpressionValue {
        private final int value;

        public Color(int i6) {
            super(null);
            this.value = i6;
        }

        public static /* synthetic */ Color copy$default(Color color, int i6, int i10, Object obj) {
            if ((i10 & 1) != 0) {
                i6 = color.value;
            }
            return color.copy(i6);
        }

        public final int component1() {
            return this.value;
        }

        public final Color copy(int i6) {
            return new Color(i6);
        }

        public boolean equals(Object obj) {
            if (this != obj) {
                return (obj instanceof Color) && this.value == ((Color) obj).value;
            }
            return true;
        }

        public final int getValue() {
            return this.value;
        }

        public int hashCode() {
            return Integer.hashCode(this.value);
        }

        public String toString() {
            return a.l(new StringBuilder("Color(value="), this.value, ")");
        }
    }

    public static final class Empty extends GtsExpressionValue {
        public static final Empty INSTANCE = new Empty();

        private Empty() {
            super(null);
        }
    }

    public static final class Icon extends GtsExpressionValue {
        private final boolean enlargeable;
        private final Bitmap value;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public Icon(Bitmap bitmap, boolean z2) {
            super(null);
            k.n(bitmap, "value");
            this.value = bitmap;
            this.enlargeable = z2;
        }

        public static /* synthetic */ Icon copy$default(Icon icon, Bitmap bitmap, boolean z2, int i6, Object obj) {
            if ((i6 & 1) != 0) {
                bitmap = icon.value;
            }
            if ((i6 & 2) != 0) {
                z2 = icon.enlargeable;
            }
            return icon.copy(bitmap, z2);
        }

        public final Bitmap component1() {
            return this.value;
        }

        public final boolean component2() {
            return this.enlargeable;
        }

        public final Icon copy(Bitmap bitmap, boolean z2) {
            k.n(bitmap, "value");
            return new Icon(bitmap, z2);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof Icon)) {
                return false;
            }
            Icon icon = (Icon) obj;
            return k.d(this.value, icon.value) && this.enlargeable == icon.enlargeable;
        }

        public final boolean getEnlargeable() {
            return this.enlargeable;
        }

        public final Bitmap getValue() {
            return this.value;
        }

        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r0v4, types: [int] */
        /* JADX WARN: Type inference failed for: r1v2, types: [int] */
        /* JADX WARN: Type inference failed for: r1v3 */
        /* JADX WARN: Type inference failed for: r1v4 */
        public int hashCode() {
            Bitmap bitmap = this.value;
            int iHashCode = (bitmap != null ? bitmap.hashCode() : 0) * 31;
            boolean z2 = this.enlargeable;
            ?? r10 = z2;
            if (z2) {
                r10 = 1;
            }
            return iHashCode + r10;
        }

        public String toString() {
            StringBuilder sb2 = new StringBuilder("Icon(value=");
            sb2.append(this.value);
            sb2.append(", enlargeable=");
            return a.n(sb2, this.enlargeable, ")");
        }
    }

    public static final class Level extends GtsExpressionValue {
        private final int max;
        private final int min;
        private final String name;
        private final int step;
        private final int value;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public Level(int i6, int i10, int i11, int i12, String str) {
            super(null);
            k.n(str, FlagManager.EXTRA_NAME);
            this.value = i6;
            this.min = i10;
            this.max = i11;
            this.step = i12;
            this.name = str;
        }

        public static /* synthetic */ Level copy$default(Level level, int i6, int i10, int i11, int i12, String str, int i13, Object obj) {
            if ((i13 & 1) != 0) {
                i6 = level.value;
            }
            if ((i13 & 2) != 0) {
                i10 = level.min;
            }
            int i14 = i10;
            if ((i13 & 4) != 0) {
                i11 = level.max;
            }
            int i15 = i11;
            if ((i13 & 8) != 0) {
                i12 = level.step;
            }
            int i16 = i12;
            if ((i13 & 16) != 0) {
                str = level.name;
            }
            return level.copy(i6, i14, i15, i16, str);
        }

        public final int component1() {
            return this.value;
        }

        public final int component2() {
            return this.min;
        }

        public final int component3() {
            return this.max;
        }

        public final int component4() {
            return this.step;
        }

        public final String component5() {
            return this.name;
        }

        public final Level copy(int i6, int i10, int i11, int i12, String str) {
            k.n(str, FlagManager.EXTRA_NAME);
            return new Level(i6, i10, i11, i12, str);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof Level)) {
                return false;
            }
            Level level = (Level) obj;
            return this.value == level.value && this.min == level.min && this.max == level.max && this.step == level.step && k.d(this.name, level.name);
        }

        public final int getMax() {
            return this.max;
        }

        public final int getMin() {
            return this.min;
        }

        public final String getName() {
            return this.name;
        }

        public final int getStep() {
            return this.step;
        }

        public final int getValue() {
            return this.value;
        }

        public int hashCode() {
            int iE = e.e(this.step, e.e(this.max, e.e(this.min, Integer.hashCode(this.value) * 31, 31), 31), 31);
            String str = this.name;
            return iE + (str != null ? str.hashCode() : 0);
        }

        public String toString() {
            StringBuilder sb2 = new StringBuilder("Level(value=");
            sb2.append(this.value);
            sb2.append(", min=");
            sb2.append(this.min);
            sb2.append(", max=");
            sb2.append(this.max);
            sb2.append(", step=");
            sb2.append(this.step);
            sb2.append(", name=");
            return a.m(sb2, this.name, ")");
        }
    }

    public static final class MimeIcon extends GtsExpressionValue {
        private final GtsMimeType mimeType;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public MimeIcon(GtsMimeType gtsMimeType) {
            super(null);
            k.n(gtsMimeType, "mimeType");
            this.mimeType = gtsMimeType;
        }

        public static /* synthetic */ MimeIcon copy$default(MimeIcon mimeIcon, GtsMimeType gtsMimeType, int i6, Object obj) {
            if ((i6 & 1) != 0) {
                gtsMimeType = mimeIcon.mimeType;
            }
            return mimeIcon.copy(gtsMimeType);
        }

        public final GtsMimeType component1() {
            return this.mimeType;
        }

        public final MimeIcon copy(GtsMimeType gtsMimeType) {
            k.n(gtsMimeType, "mimeType");
            return new MimeIcon(gtsMimeType);
        }

        public boolean equals(Object obj) {
            if (this != obj) {
                return (obj instanceof MimeIcon) && k.d(this.mimeType, ((MimeIcon) obj).mimeType);
            }
            return true;
        }

        public final GtsMimeType getMimeType() {
            return this.mimeType;
        }

        public int hashCode() {
            GtsMimeType gtsMimeType = this.mimeType;
            if (gtsMimeType != null) {
                return gtsMimeType.hashCode();
            }
            return 0;
        }

        public String toString() {
            return "MimeIcon(mimeType=" + this.mimeType + ")";
        }
    }

    public static final class MimeUri extends GtsExpressionValue {
        private final boolean enlargeable;
        private final Uri value;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public MimeUri(Uri uri, boolean z2) {
            super(null);
            k.n(uri, "value");
            this.value = uri;
            this.enlargeable = z2;
        }

        public static /* synthetic */ MimeUri copy$default(MimeUri mimeUri, Uri uri, boolean z2, int i6, Object obj) {
            if ((i6 & 1) != 0) {
                uri = mimeUri.value;
            }
            if ((i6 & 2) != 0) {
                z2 = mimeUri.enlargeable;
            }
            return mimeUri.copy(uri, z2);
        }

        public final Uri component1() {
            return this.value;
        }

        public final boolean component2() {
            return this.enlargeable;
        }

        public final MimeUri copy(Uri uri, boolean z2) {
            k.n(uri, "value");
            return new MimeUri(uri, z2);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof MimeUri)) {
                return false;
            }
            MimeUri mimeUri = (MimeUri) obj;
            return k.d(this.value, mimeUri.value) && this.enlargeable == mimeUri.enlargeable;
        }

        public final boolean getEnlargeable() {
            return this.enlargeable;
        }

        public final Uri getValue() {
            return this.value;
        }

        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r0v4, types: [int] */
        /* JADX WARN: Type inference failed for: r1v2, types: [int] */
        /* JADX WARN: Type inference failed for: r1v3 */
        /* JADX WARN: Type inference failed for: r1v4 */
        public int hashCode() {
            Uri uri = this.value;
            int iHashCode = (uri != null ? uri.hashCode() : 0) * 31;
            boolean z2 = this.enlargeable;
            ?? r10 = z2;
            if (z2) {
                r10 = 1;
            }
            return iHashCode + r10;
        }

        public String toString() {
            StringBuilder sb2 = new StringBuilder("MimeUri(value=");
            sb2.append(this.value);
            sb2.append(", enlargeable=");
            return a.n(sb2, this.enlargeable, ")");
        }
    }

    public static final class MimeUrl extends GtsExpressionValue {
        private final boolean enlargeable;
        private final String value;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public MimeUrl(String str, boolean z2) {
            super(null);
            k.n(str, "value");
            this.value = str;
            this.enlargeable = z2;
        }

        public static /* synthetic */ MimeUrl copy$default(MimeUrl mimeUrl, String str, boolean z2, int i6, Object obj) {
            if ((i6 & 1) != 0) {
                str = mimeUrl.value;
            }
            if ((i6 & 2) != 0) {
                z2 = mimeUrl.enlargeable;
            }
            return mimeUrl.copy(str, z2);
        }

        public final String component1() {
            return this.value;
        }

        public final boolean component2() {
            return this.enlargeable;
        }

        public final MimeUrl copy(String str, boolean z2) {
            k.n(str, "value");
            return new MimeUrl(str, z2);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof MimeUrl)) {
                return false;
            }
            MimeUrl mimeUrl = (MimeUrl) obj;
            return k.d(this.value, mimeUrl.value) && this.enlargeable == mimeUrl.enlargeable;
        }

        public final boolean getEnlargeable() {
            return this.enlargeable;
        }

        public final String getValue() {
            return this.value;
        }

        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r0v4, types: [int] */
        /* JADX WARN: Type inference failed for: r1v2, types: [int] */
        /* JADX WARN: Type inference failed for: r1v3 */
        /* JADX WARN: Type inference failed for: r1v4 */
        public int hashCode() {
            String str = this.value;
            int iHashCode = (str != null ? str.hashCode() : 0) * 31;
            boolean z2 = this.enlargeable;
            ?? r10 = z2;
            if (z2) {
                r10 = 1;
            }
            return iHashCode + r10;
        }

        public String toString() {
            StringBuilder sb2 = new StringBuilder("MimeUrl(value=");
            sb2.append(this.value);
            sb2.append(", enlargeable=");
            return a.n(sb2, this.enlargeable, ")");
        }
    }

    public static final class OnOff extends GtsExpressionValue {
        private final boolean value;

        public OnOff(boolean z2) {
            super(null);
            this.value = z2;
        }

        public static /* synthetic */ OnOff copy$default(OnOff onOff, boolean z2, int i6, Object obj) {
            if ((i6 & 1) != 0) {
                z2 = onOff.value;
            }
            return onOff.copy(z2);
        }

        public final boolean component1() {
            return this.value;
        }

        public final OnOff copy(boolean z2) {
            return new OnOff(z2);
        }

        public boolean equals(Object obj) {
            if (this != obj) {
                return (obj instanceof OnOff) && this.value == ((OnOff) obj).value;
            }
            return true;
        }

        public final boolean getValue() {
            return this.value;
        }

        public int hashCode() {
            boolean z2 = this.value;
            if (z2) {
                return 1;
            }
            return z2 ? 1 : 0;
        }

        public String toString() {
            return a.n(new StringBuilder("OnOff(value="), this.value, ")");
        }
    }

    public static final class Progress extends GtsExpressionValue {
        private final int max;
        private final int min;
        private final String name;
        private final int value;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public Progress(int i6, int i10, int i11, String str) {
            super(null);
            k.n(str, FlagManager.EXTRA_NAME);
            this.value = i6;
            this.min = i10;
            this.max = i11;
            this.name = str;
        }

        public static /* synthetic */ Progress copy$default(Progress progress, int i6, int i10, int i11, String str, int i12, Object obj) {
            if ((i12 & 1) != 0) {
                i6 = progress.value;
            }
            if ((i12 & 2) != 0) {
                i10 = progress.min;
            }
            if ((i12 & 4) != 0) {
                i11 = progress.max;
            }
            if ((i12 & 8) != 0) {
                str = progress.name;
            }
            return progress.copy(i6, i10, i11, str);
        }

        public final int component1() {
            return this.value;
        }

        public final int component2() {
            return this.min;
        }

        public final int component3() {
            return this.max;
        }

        public final String component4() {
            return this.name;
        }

        public final Progress copy(int i6, int i10, int i11, String str) {
            k.n(str, FlagManager.EXTRA_NAME);
            return new Progress(i6, i10, i11, str);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof Progress)) {
                return false;
            }
            Progress progress = (Progress) obj;
            return this.value == progress.value && this.min == progress.min && this.max == progress.max && k.d(this.name, progress.name);
        }

        public final int getMax() {
            return this.max;
        }

        public final int getMin() {
            return this.min;
        }

        public final String getName() {
            return this.name;
        }

        public final int getValue() {
            return this.value;
        }

        public int hashCode() {
            int iE = e.e(this.max, e.e(this.min, Integer.hashCode(this.value) * 31, 31), 31);
            String str = this.name;
            return iE + (str != null ? str.hashCode() : 0);
        }

        public String toString() {
            StringBuilder sb2 = new StringBuilder("Progress(value=");
            sb2.append(this.value);
            sb2.append(", min=");
            sb2.append(this.min);
            sb2.append(", max=");
            sb2.append(this.max);
            sb2.append(", name=");
            return a.m(sb2, this.name, ")");
        }
    }

    private GtsExpressionValue() {
    }

    public /* synthetic */ GtsExpressionValue(f fVar) {
        this();
    }
}
