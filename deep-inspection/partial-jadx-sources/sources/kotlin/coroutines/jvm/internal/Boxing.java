package kotlin.coroutines.jvm.internal;

/* JADX INFO: loaded from: classes2.dex */
public final class Boxing {
    public static final Boolean boxBoolean(boolean z2) {
        return Boolean.valueOf(z2);
    }

    public static final Byte boxByte(byte b3) {
        return Byte.valueOf(b3);
    }

    public static final Character boxChar(char c3) {
        return new Character(c3);
    }

    public static final Double boxDouble(double d3) {
        return new Double(d3);
    }

    public static final Float boxFloat(float f10) {
        return new Float(f10);
    }

    public static final Integer boxInt(int i6) {
        return new Integer(i6);
    }

    public static final Long boxLong(long j10) {
        return new Long(j10);
    }

    public static final Short boxShort(short s10) {
        return new Short(s10);
    }
}
