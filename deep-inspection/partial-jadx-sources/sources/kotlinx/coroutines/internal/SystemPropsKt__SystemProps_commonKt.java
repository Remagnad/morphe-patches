package kotlinx.coroutines.internal;

import dn.l;

/* JADX INFO: Access modifiers changed from: package-private */
/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class SystemPropsKt__SystemProps_commonKt {
    public static final boolean systemProp(String str, boolean z2) {
        String strSystemProp = SystemPropsKt.systemProp(str);
        return strSystemProp != null ? Boolean.parseBoolean(strSystemProp) : z2;
    }

    public static /* synthetic */ int systemProp$default(String str, int i6, int i10, int i11, int i12, Object obj) {
        if ((i12 & 4) != 0) {
            i10 = 1;
        }
        if ((i12 & 8) != 0) {
            i11 = Integer.MAX_VALUE;
        }
        return SystemPropsKt.systemProp(str, i6, i10, i11);
    }

    public static final int systemProp(String str, int i6, int i10, int i11) {
        return (int) SystemPropsKt.systemProp(str, i6, i10, i11);
    }

    public static /* synthetic */ long systemProp$default(String str, long j10, long j11, long j12, int i6, Object obj) {
        if ((i6 & 4) != 0) {
            j11 = 1;
        }
        long j13 = j11;
        if ((i6 & 8) != 0) {
            j12 = Long.MAX_VALUE;
        }
        return SystemPropsKt.systemProp(str, j10, j13, j12);
    }

    public static final long systemProp(String str, long j10, long j11, long j12) {
        String strSystemProp = SystemPropsKt.systemProp(str);
        if (strSystemProp == null) {
            return j10;
        }
        Long lF0 = l.f0(strSystemProp);
        if (lF0 == null) {
            throw new IllegalStateException(("System property '" + str + "' has unrecognized value '" + strSystemProp + '\'').toString());
        }
        long jLongValue = lF0.longValue();
        boolean z2 = false;
        if (j11 <= jLongValue && jLongValue <= j12) {
            z2 = true;
        }
        if (z2) {
            return jLongValue;
        }
        throw new IllegalStateException(("System property '" + str + "' should be in range " + j11 + ".." + j12 + ", but is '" + jLongValue + '\'').toString());
    }
}
