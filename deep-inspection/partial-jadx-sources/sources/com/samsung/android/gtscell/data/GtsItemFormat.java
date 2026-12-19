package com.samsung.android.gtscell.data;

import kotlin.jvm.internal.f;

/* JADX WARN: Enum visitor error
jadx.core.utils.exceptions.JadxRuntimeException: Init of enum field 'FORMAT_LONG' uses external variables
	at jadx.core.dex.visitors.EnumVisitor.createEnumFieldByConstructor(EnumVisitor.java:485)
	at jadx.core.dex.visitors.EnumVisitor.processEnumFieldByRegister(EnumVisitor.java:422)
	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromFilledArray(EnumVisitor.java:351)
	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromInsn(EnumVisitor.java:284)
	at jadx.core.dex.visitors.EnumVisitor.convertToEnum(EnumVisitor.java:153)
	at jadx.core.dex.visitors.EnumVisitor.visit(EnumVisitor.java:102)
 */
/* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
/* JADX INFO: loaded from: classes2.dex */
public final class GtsItemFormat {
    private static final /* synthetic */ GtsItemFormat[] $VALUES;
    public static final GtsItemFormat FORMAT_BOOLEAN;
    public static final GtsItemFormat FORMAT_DOUBLE;
    public static final GtsItemFormat FORMAT_INT;
    public static final GtsItemFormat FORMAT_LONG;
    public static final GtsItemFormat FORMAT_TEXT;
    public static final GtsItemFormat FORMAT_URI;
    public static final GtsItemFormat FORMAT_URL;
    private final boolean fromGts;

    static {
        GtsItemFormat gtsItemFormat = new GtsItemFormat("FORMAT_TEXT", 0, false, 1, null);
        FORMAT_TEXT = gtsItemFormat;
        GtsItemFormat gtsItemFormat2 = new GtsItemFormat("FORMAT_BOOLEAN", 1, false, 1, null);
        FORMAT_BOOLEAN = gtsItemFormat2;
        GtsItemFormat gtsItemFormat3 = new GtsItemFormat("FORMAT_INT", 2, false, 1, null);
        FORMAT_INT = gtsItemFormat3;
        boolean z2 = false;
        int i6 = 1;
        f fVar = null;
        GtsItemFormat gtsItemFormat4 = new GtsItemFormat("FORMAT_LONG", 3, z2, i6, fVar);
        FORMAT_LONG = gtsItemFormat4;
        GtsItemFormat gtsItemFormat5 = new GtsItemFormat("FORMAT_DOUBLE", 4, z2, i6, fVar);
        FORMAT_DOUBLE = gtsItemFormat5;
        GtsItemFormat gtsItemFormat6 = new GtsItemFormat("FORMAT_URI", 5, z2, i6, fVar);
        FORMAT_URI = gtsItemFormat6;
        GtsItemFormat gtsItemFormat7 = new GtsItemFormat("FORMAT_URL", 6, true);
        FORMAT_URL = gtsItemFormat7;
        $VALUES = new GtsItemFormat[]{gtsItemFormat, gtsItemFormat2, gtsItemFormat3, gtsItemFormat4, gtsItemFormat5, gtsItemFormat6, gtsItemFormat7};
    }

    private GtsItemFormat(String str, int i6, boolean z2) {
        super(str, i6);
        this.fromGts = z2;
    }

    public static GtsItemFormat valueOf(String str) {
        return (GtsItemFormat) Enum.valueOf(GtsItemFormat.class, str);
    }

    public static GtsItemFormat[] values() {
        return (GtsItemFormat[]) $VALUES.clone();
    }

    public final boolean getFromGts() {
        return this.fromGts;
    }

    public /* synthetic */ GtsItemFormat(String str, int i6, boolean z2, int i10, f fVar) {
        this(str, i6, (i10 & 1) != 0 ? false : z2);
    }
}
