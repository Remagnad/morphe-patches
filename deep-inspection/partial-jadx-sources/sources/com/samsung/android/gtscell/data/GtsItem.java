package com.samsung.android.gtscell.data;

import android.net.Uri;
import android.os.Parcel;
import android.os.Parcelable;
import androidx.fragment.app.y;
import gi.k;
import i4.e;
import java.util.LinkedHashMap;
import java.util.Map;
import kotlin.jvm.internal.f;
import mm.g;
import uh.a;
import z7.b;

/* JADX INFO: loaded from: classes2.dex */
public final class GtsItem implements Parcelable {
    public static final long DEFAULT_TIMEOUT = 1000;
    public static final String KEY_ACTION_TYPE = "_gts_item_action";
    public static final String KEY_UID = "_gts_item_uid";
    public static final int TYPE_ACTION_BACKUP = 2;
    public static final int TYPE_ACTION_SHARE = 1;
    public static final int TYPE_DEPENDENCY = 2;
    public static final int TYPE_EMBEDDED = 3;
    public static final int TYPE_ITEM = 1;
    private static final int VERSION = 1;

    @b(FieldName.ITEM_EMBEDDED_ITEMS)
    private final Map<String, GtsItem> embeddedItems;

    @b(FieldName.ITEM_FORMAT)
    private final GtsItemFormat format;

    @b(FieldName.ITEM_KEY)
    private final String key;

    @b(FieldName.REVISION)
    private final int revision;

    @b(FieldName.ITEM_TAGS)
    private final Map<String, String> tags;

    @b(FieldName.ITEM_TIMEOUT)
    private final Long timeout;

    @b(FieldName.ITEM_TYPE)
    private final int type;

    @b(FieldName.ITEM_VALUE)
    private final String value;

    @b("version")
    private final int version;
    public static final Companion Companion = new Companion(null);
    public static final Parcelable.Creator CREATOR = new Creator();

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public static class Creator implements Parcelable.Creator {
        @Override // android.os.Parcelable.Creator
        public final Object createFromParcel(Parcel parcel) {
            LinkedHashMap linkedHashMap;
            k.n(parcel, "in");
            int i6 = parcel.readInt();
            GtsItemFormat gtsItemFormat = (GtsItemFormat) Enum.valueOf(GtsItemFormat.class, parcel.readString());
            String string = parcel.readString();
            String string2 = parcel.readString();
            int i10 = parcel.readInt();
            LinkedHashMap linkedHashMap2 = new LinkedHashMap(i10);
            while (i10 != 0) {
                linkedHashMap2.put(parcel.readString(), parcel.readString());
                i10--;
            }
            if (parcel.readInt() != 0) {
                int i11 = parcel.readInt();
                linkedHashMap = new LinkedHashMap(i11);
                while (i11 != 0) {
                    linkedHashMap.put(parcel.readString(), (GtsItem) GtsItem.CREATOR.createFromParcel(parcel));
                    i11--;
                }
            } else {
                linkedHashMap = null;
            }
            return new GtsItem(i6, gtsItemFormat, string, string2, linkedHashMap2, linkedHashMap, parcel.readInt() != 0 ? Long.valueOf(parcel.readLong()) : null, parcel.readInt(), parcel.readInt());
        }

        @Override // android.os.Parcelable.Creator
        public final Object[] newArray(int i6) {
            return new GtsItem[i6];
        }
    }

    public final /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[GtsItemFormat.values().length];
            $EnumSwitchMapping$0 = iArr;
            iArr[GtsItemFormat.FORMAT_TEXT.ordinal()] = 1;
            iArr[GtsItemFormat.FORMAT_BOOLEAN.ordinal()] = 2;
            iArr[GtsItemFormat.FORMAT_INT.ordinal()] = 3;
            iArr[GtsItemFormat.FORMAT_LONG.ordinal()] = 4;
            iArr[GtsItemFormat.FORMAT_DOUBLE.ordinal()] = 5;
            iArr[GtsItemFormat.FORMAT_URI.ordinal()] = 6;
            iArr[GtsItemFormat.FORMAT_URL.ordinal()] = 7;
        }
    }

    public GtsItem(int i6, GtsItemFormat gtsItemFormat, String str, String str2, Map<String, String> map, Map<String, GtsItem> map2, Long l10, int i10, int i11) {
        k.n(gtsItemFormat, "format");
        k.n(str, "key");
        k.n(str2, "value");
        k.n(map, "tags");
        this.type = i6;
        this.format = gtsItemFormat;
        this.key = str;
        this.value = str2;
        this.tags = map;
        this.embeddedItems = map2;
        this.timeout = l10;
        this.revision = i10;
        this.version = i11;
    }

    public final int component1() {
        return this.type;
    }

    public final GtsItemFormat component2() {
        return this.format;
    }

    public final String component3() {
        return this.key;
    }

    public final String component4() {
        return this.value;
    }

    public final Map<String, String> component5() {
        return this.tags;
    }

    public final Map<String, GtsItem> component6() {
        return this.embeddedItems;
    }

    public final Long component7() {
        return this.timeout;
    }

    public final int component8() {
        return this.revision;
    }

    public final int component9() {
        return this.version;
    }

    public final GtsItem copy(int i6, GtsItemFormat gtsItemFormat, String str, String str2, Map<String, String> map, Map<String, GtsItem> map2, Long l10, int i10, int i11) {
        k.n(gtsItemFormat, "format");
        k.n(str, "key");
        k.n(str2, "value");
        k.n(map, "tags");
        return new GtsItem(i6, gtsItemFormat, str, str2, map, map2, l10, i10, i11);
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof GtsItem)) {
            return false;
        }
        GtsItem gtsItem = (GtsItem) obj;
        return this.type == gtsItem.type && k.d(this.format, gtsItem.format) && k.d(this.key, gtsItem.key) && k.d(this.value, gtsItem.value) && k.d(this.tags, gtsItem.tags) && k.d(this.embeddedItems, gtsItem.embeddedItems) && k.d(this.timeout, gtsItem.timeout) && this.revision == gtsItem.revision && this.version == gtsItem.version;
    }

    public final int getActionType() {
        Object objN;
        try {
            String str = this.tags.get(KEY_ACTION_TYPE);
            objN = Integer.valueOf(str != null ? Integer.parseInt(str) : 1);
        } catch (Throwable th2) {
            objN = a.n(th2);
        }
        if (objN instanceof g) {
            objN = 1;
        }
        return ((Number) objN).intValue();
    }

    public final Map<String, GtsItem> getEmbeddedItems() {
        return this.embeddedItems;
    }

    public final GtsItemFormat getFormat() {
        return this.format;
    }

    public final String getKey() {
        return this.key;
    }

    public final int getRevision() {
        return this.revision;
    }

    public final Map<String, String> getTags() {
        return this.tags;
    }

    public final Long getTimeout() {
        return this.timeout;
    }

    public final int getType() {
        return this.type;
    }

    public final <T> T getTypedValue() {
        switch (WhenMappings.$EnumSwitchMapping$0[this.format.ordinal()]) {
            case 1:
                return (T) this.value;
            case 2:
                return (T) Boolean.valueOf(Boolean.parseBoolean(this.value));
            case 3:
                return (T) Integer.valueOf(Integer.parseInt(this.value));
            case 4:
                return (T) Long.valueOf(Long.parseLong(this.value));
            case 5:
                return (T) Double.valueOf(Double.parseDouble(this.value));
            case 6:
                return (T) Uri.parse(this.value);
            case 7:
                return (T) this.value;
            default:
                throw new y();
        }
    }

    public final String getUID() {
        return this.tags.get(KEY_UID);
    }

    public final String getValue() {
        return this.value;
    }

    public final int getVersion() {
        return this.version;
    }

    public int hashCode() {
        int iHashCode = Integer.hashCode(this.type) * 31;
        GtsItemFormat gtsItemFormat = this.format;
        int iHashCode2 = (iHashCode + (gtsItemFormat != null ? gtsItemFormat.hashCode() : 0)) * 31;
        String str = this.key;
        int iHashCode3 = (iHashCode2 + (str != null ? str.hashCode() : 0)) * 31;
        String str2 = this.value;
        int iHashCode4 = (iHashCode3 + (str2 != null ? str2.hashCode() : 0)) * 31;
        Map<String, String> map = this.tags;
        int iHashCode5 = (iHashCode4 + (map != null ? map.hashCode() : 0)) * 31;
        Map<String, GtsItem> map2 = this.embeddedItems;
        int iHashCode6 = (iHashCode5 + (map2 != null ? map2.hashCode() : 0)) * 31;
        Long l10 = this.timeout;
        return Integer.hashCode(this.version) + e.e(this.revision, (iHashCode6 + (l10 != null ? l10.hashCode() : 0)) * 31, 31);
    }

    public String toString() {
        StringBuilder sb2 = new StringBuilder("GtsItem(type=");
        sb2.append(this.type);
        sb2.append(", format=");
        sb2.append(this.format);
        sb2.append(", key=");
        sb2.append(this.key);
        sb2.append(", value=");
        sb2.append(this.value);
        sb2.append(", tags=");
        sb2.append(this.tags);
        sb2.append(", embeddedItems=");
        sb2.append(this.embeddedItems);
        sb2.append(", timeout=");
        sb2.append(this.timeout);
        sb2.append(", revision=");
        sb2.append(this.revision);
        sb2.append(", version=");
        return com.honeyspace.ui.common.parser.a.l(sb2, this.version, ")");
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i6) {
        k.n(parcel, "parcel");
        parcel.writeInt(this.type);
        parcel.writeString(this.format.name());
        parcel.writeString(this.key);
        parcel.writeString(this.value);
        Map<String, String> map = this.tags;
        parcel.writeInt(map.size());
        for (Map.Entry<String, String> entry : map.entrySet()) {
            parcel.writeString(entry.getKey());
            parcel.writeString(entry.getValue());
        }
        Map<String, GtsItem> map2 = this.embeddedItems;
        if (map2 != null) {
            parcel.writeInt(1);
            parcel.writeInt(map2.size());
            for (Map.Entry<String, GtsItem> entry2 : map2.entrySet()) {
                parcel.writeString(entry2.getKey());
                entry2.getValue().writeToParcel(parcel, 0);
            }
        } else {
            parcel.writeInt(0);
        }
        Long l10 = this.timeout;
        if (l10 != null) {
            parcel.writeInt(1);
            parcel.writeLong(l10.longValue());
        } else {
            parcel.writeInt(0);
        }
        parcel.writeInt(this.revision);
        parcel.writeInt(this.version);
    }

    public /* synthetic */ GtsItem(int i6, GtsItemFormat gtsItemFormat, String str, String str2, Map map, Map map2, Long l10, int i10, int i11, int i12, f fVar) {
        this(i6, gtsItemFormat, str, str2, map, map2, l10, i10, (i12 & 256) != 0 ? 1 : i11);
    }
}
