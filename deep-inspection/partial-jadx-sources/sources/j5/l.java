package j5;

import com.honeyspace.common.constants.ParserConstants;

/* JADX INFO: loaded from: classes.dex */
public enum l {
    NOT_AVAILABLE(null, -1),
    START_OBJECT("{", 1),
    END_OBJECT("}", 2),
    START_ARRAY("[", 3),
    END_ARRAY("]", 4),
    FIELD_NAME(null, 5),
    /* JADX INFO: Fake field, exist only in values array */
    VALUE_EMBEDDED_OBJECT(null, 12),
    VALUE_STRING(null, 6),
    VALUE_NUMBER_INT(null, 7),
    VALUE_NUMBER_FLOAT(null, 8),
    VALUE_TRUE(ParserConstants.VALUE_TRUE, 9),
    VALUE_FALSE("false", 10),
    VALUE_NULL("null", 11);


    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f14851e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final char[] f14852h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final byte[] f14853i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final int f14854j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final boolean f14855k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final boolean f14856l;

    l(String str, int i6) {
        if (str == null) {
            this.f14851e = null;
            this.f14852h = null;
            this.f14853i = null;
        } else {
            this.f14851e = str;
            char[] charArray = str.toCharArray();
            this.f14852h = charArray;
            int length = charArray.length;
            this.f14853i = new byte[length];
            for (int i10 = 0; i10 < length; i10++) {
                this.f14853i[i10] = (byte) this.f14852h[i10];
            }
        }
        this.f14854j = i6;
        this.f14855k = i6 == 1 || i6 == 3;
        this.f14856l = i6 == 2 || i6 == 4;
    }
}
