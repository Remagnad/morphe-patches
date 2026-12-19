package androidx.datastore.preferences.protobuf;

/* JADX INFO: loaded from: classes.dex */
public final class n0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final w8.h0 f1828a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object f1829b = "";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Object f1830c;

    public n0(y1 y1Var, a2 a2Var, i1.i iVar) {
        this.f1828a = new w8.h0(y1Var, "", a2Var, iVar);
        this.f1830c = iVar;
    }

    /* JADX WARN: Code duplicated, block: B:38:0x00f9  */
    /* JADX WARN: Code duplicated, block: B:41:0x0102  */
    /* JADX WARN: Code duplicated, block: B:43:0x0108  */
    /* JADX WARN: Code duplicated, block: B:44:0x0119  */
    /* JADX WARN: Code duplicated, block: B:45:0x012a  */
    /* JADX WARN: Code duplicated, block: B:46:0x0131  */
    /* JADX WARN: Code duplicated, block: B:47:0x0138  */
    /* JADX WARN: Code duplicated, block: B:48:0x0144  */
    /* JADX WARN: Code duplicated, block: B:49:0x0150  */
    /* JADX WARN: Code duplicated, block: B:51:0x0154  */
    /* JADX WARN: Code duplicated, block: B:52:0x015f  */
    /* JADX WARN: Code duplicated, block: B:53:0x0167  */
    /* JADX WARN: Code duplicated, block: B:54:0x0172  */
    /* JADX WARN: Code duplicated, block: B:55:0x0179  */
    /* JADX WARN: Code duplicated, block: B:57:0x017d  */
    /* JADX WARN: Code duplicated, block: B:59:0x018a  */
    /* JADX WARN: Code duplicated, block: B:60:0x0191  */
    /* JADX WARN: Code duplicated, block: B:61:0x0197  */
    /* JADX WARN: Code duplicated, block: B:62:0x019d  */
    /* JADX WARN: Code duplicated, block: B:63:0x01a3  */
    /* JADX WARN: Code duplicated, block: B:64:0x01ae  */
    /* JADX WARN: Code duplicated, block: B:65:0x01b9  */
    /* JADX WARN: Code duplicated, block: B:66:0x01c4  */
    /* JADX WARN: Code duplicated, block: B:68:0x01cb  */
    public static int a(w8.h0 h0Var, Object obj, Object obj2) {
        int iD;
        int size;
        int iB;
        int i6;
        c2 c2Var;
        int iZ;
        int size2;
        int iB2;
        c2 c2Var2 = (c2) h0Var.f24860a;
        int i10 = t.f1848c;
        int iD2 = 1;
        int iZ2 = o.z(1);
        z1 z1Var = c2.f1738j;
        if (c2Var2 == z1Var) {
            iZ2 *= 2;
        }
        switch (c2Var2.ordinal()) {
            case 0:
                ((Double) obj).doubleValue();
                iD = 8;
                i6 = iD + iZ2;
                c2Var = (c2) h0Var.f24862c;
                iZ = o.z(2);
                if (c2Var == z1Var) {
                    iZ *= 2;
                }
                switch (c2Var.ordinal()) {
                    case 0:
                        ((Double) obj2).doubleValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 1:
                        ((Float) obj2).floatValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 2:
                        iD2 = o.D(((Long) obj2).longValue());
                        return iD2 + iZ + i6;
                    case 3:
                        iD2 = o.D(((Long) obj2).longValue());
                        return iD2 + iZ + i6;
                    case 4:
                        iD2 = o.r(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 5:
                        ((Long) obj2).longValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 6:
                        ((Integer) obj2).intValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 7:
                        ((Boolean) obj2).booleanValue();
                        return iD2 + iZ + i6;
                    case 8:
                        if (obj2 instanceof h) {
                            size2 = ((h) obj2).size();
                            iB2 = o.B(size2);
                            iD2 = iB2 + size2;
                        } else {
                            iD2 = o.y((String) obj2);
                        }
                        return iD2 + iZ + i6;
                    case 9:
                        iD2 = ((b) obj2).a();
                        return iD2 + iZ + i6;
                    case 10:
                        size2 = ((b) obj2).a();
                        iB2 = o.B(size2);
                        iD2 = iB2 + size2;
                        return iD2 + iZ + i6;
                    case 11:
                        if (obj2 instanceof h) {
                            size2 = ((h) obj2).size();
                            iB2 = o.B(size2);
                        } else {
                            size2 = ((byte[]) obj2).length;
                            iB2 = o.B(size2);
                        }
                        iD2 = iB2 + size2;
                        return iD2 + iZ + i6;
                    case 12:
                        iD2 = o.B(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 13:
                        iD2 = o.r(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 14:
                        ((Integer) obj2).intValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 15:
                        ((Long) obj2).longValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 16:
                        int iIntValue = ((Integer) obj2).intValue();
                        iD2 = o.B((iIntValue >> 31) ^ (iIntValue << 1));
                        return iD2 + iZ + i6;
                    case 17:
                        long jLongValue = ((Long) obj2).longValue();
                        iD2 = o.D((jLongValue >> 63) ^ (jLongValue << 1));
                        return iD2 + iZ + i6;
                    default:
                        throw new RuntimeException("There is no way to get here, but the compiler thinks otherwise.");
                }
            case 1:
                ((Float) obj).floatValue();
                iD = 4;
                i6 = iD + iZ2;
                c2Var = (c2) h0Var.f24862c;
                iZ = o.z(2);
                if (c2Var == z1Var) {
                    iZ *= 2;
                }
                switch (c2Var.ordinal()) {
                    case 0:
                        ((Double) obj2).doubleValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 1:
                        ((Float) obj2).floatValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 2:
                        iD2 = o.D(((Long) obj2).longValue());
                        return iD2 + iZ + i6;
                    case 3:
                        iD2 = o.D(((Long) obj2).longValue());
                        return iD2 + iZ + i6;
                    case 4:
                        iD2 = o.r(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 5:
                        ((Long) obj2).longValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 6:
                        ((Integer) obj2).intValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 7:
                        ((Boolean) obj2).booleanValue();
                        return iD2 + iZ + i6;
                    case 8:
                        if (obj2 instanceof h) {
                            size2 = ((h) obj2).size();
                            iB2 = o.B(size2);
                            iD2 = iB2 + size2;
                        } else {
                            iD2 = o.y((String) obj2);
                        }
                        return iD2 + iZ + i6;
                    case 9:
                        iD2 = ((b) obj2).a();
                        return iD2 + iZ + i6;
                    case 10:
                        size2 = ((b) obj2).a();
                        iB2 = o.B(size2);
                        iD2 = iB2 + size2;
                        return iD2 + iZ + i6;
                    case 11:
                        if (obj2 instanceof h) {
                            size2 = ((h) obj2).size();
                            iB2 = o.B(size2);
                        } else {
                            size2 = ((byte[]) obj2).length;
                            iB2 = o.B(size2);
                        }
                        iD2 = iB2 + size2;
                        return iD2 + iZ + i6;
                    case 12:
                        iD2 = o.B(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 13:
                        iD2 = o.r(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 14:
                        ((Integer) obj2).intValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 15:
                        ((Long) obj2).longValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 16:
                        int iIntValue2 = ((Integer) obj2).intValue();
                        iD2 = o.B((iIntValue2 >> 31) ^ (iIntValue2 << 1));
                        return iD2 + iZ + i6;
                    case 17:
                        long jLongValue2 = ((Long) obj2).longValue();
                        iD2 = o.D((jLongValue2 >> 63) ^ (jLongValue2 << 1));
                        return iD2 + iZ + i6;
                    default:
                        throw new RuntimeException("There is no way to get here, but the compiler thinks otherwise.");
                }
            case 2:
                iD = o.D(((Long) obj).longValue());
                i6 = iD + iZ2;
                c2Var = (c2) h0Var.f24862c;
                iZ = o.z(2);
                if (c2Var == z1Var) {
                    iZ *= 2;
                }
                switch (c2Var.ordinal()) {
                    case 0:
                        ((Double) obj2).doubleValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 1:
                        ((Float) obj2).floatValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 2:
                        iD2 = o.D(((Long) obj2).longValue());
                        return iD2 + iZ + i6;
                    case 3:
                        iD2 = o.D(((Long) obj2).longValue());
                        return iD2 + iZ + i6;
                    case 4:
                        iD2 = o.r(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 5:
                        ((Long) obj2).longValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 6:
                        ((Integer) obj2).intValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 7:
                        ((Boolean) obj2).booleanValue();
                        return iD2 + iZ + i6;
                    case 8:
                        if (obj2 instanceof h) {
                            size2 = ((h) obj2).size();
                            iB2 = o.B(size2);
                            iD2 = iB2 + size2;
                        } else {
                            iD2 = o.y((String) obj2);
                        }
                        return iD2 + iZ + i6;
                    case 9:
                        iD2 = ((b) obj2).a();
                        return iD2 + iZ + i6;
                    case 10:
                        size2 = ((b) obj2).a();
                        iB2 = o.B(size2);
                        iD2 = iB2 + size2;
                        return iD2 + iZ + i6;
                    case 11:
                        if (obj2 instanceof h) {
                            size2 = ((h) obj2).size();
                            iB2 = o.B(size2);
                        } else {
                            size2 = ((byte[]) obj2).length;
                            iB2 = o.B(size2);
                        }
                        iD2 = iB2 + size2;
                        return iD2 + iZ + i6;
                    case 12:
                        iD2 = o.B(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 13:
                        iD2 = o.r(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 14:
                        ((Integer) obj2).intValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 15:
                        ((Long) obj2).longValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 16:
                        int iIntValue3 = ((Integer) obj2).intValue();
                        iD2 = o.B((iIntValue3 >> 31) ^ (iIntValue3 << 1));
                        return iD2 + iZ + i6;
                    case 17:
                        long jLongValue3 = ((Long) obj2).longValue();
                        iD2 = o.D((jLongValue3 >> 63) ^ (jLongValue3 << 1));
                        return iD2 + iZ + i6;
                    default:
                        throw new RuntimeException("There is no way to get here, but the compiler thinks otherwise.");
                }
            case 3:
                iD = o.D(((Long) obj).longValue());
                i6 = iD + iZ2;
                c2Var = (c2) h0Var.f24862c;
                iZ = o.z(2);
                if (c2Var == z1Var) {
                    iZ *= 2;
                }
                switch (c2Var.ordinal()) {
                    case 0:
                        ((Double) obj2).doubleValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 1:
                        ((Float) obj2).floatValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 2:
                        iD2 = o.D(((Long) obj2).longValue());
                        return iD2 + iZ + i6;
                    case 3:
                        iD2 = o.D(((Long) obj2).longValue());
                        return iD2 + iZ + i6;
                    case 4:
                        iD2 = o.r(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 5:
                        ((Long) obj2).longValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 6:
                        ((Integer) obj2).intValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 7:
                        ((Boolean) obj2).booleanValue();
                        return iD2 + iZ + i6;
                    case 8:
                        if (obj2 instanceof h) {
                            size2 = ((h) obj2).size();
                            iB2 = o.B(size2);
                            iD2 = iB2 + size2;
                        } else {
                            iD2 = o.y((String) obj2);
                        }
                        return iD2 + iZ + i6;
                    case 9:
                        iD2 = ((b) obj2).a();
                        return iD2 + iZ + i6;
                    case 10:
                        size2 = ((b) obj2).a();
                        iB2 = o.B(size2);
                        iD2 = iB2 + size2;
                        return iD2 + iZ + i6;
                    case 11:
                        if (obj2 instanceof h) {
                            size2 = ((h) obj2).size();
                            iB2 = o.B(size2);
                        } else {
                            size2 = ((byte[]) obj2).length;
                            iB2 = o.B(size2);
                        }
                        iD2 = iB2 + size2;
                        return iD2 + iZ + i6;
                    case 12:
                        iD2 = o.B(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 13:
                        iD2 = o.r(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 14:
                        ((Integer) obj2).intValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 15:
                        ((Long) obj2).longValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 16:
                        int iIntValue4 = ((Integer) obj2).intValue();
                        iD2 = o.B((iIntValue4 >> 31) ^ (iIntValue4 << 1));
                        return iD2 + iZ + i6;
                    case 17:
                        long jLongValue4 = ((Long) obj2).longValue();
                        iD2 = o.D((jLongValue4 >> 63) ^ (jLongValue4 << 1));
                        return iD2 + iZ + i6;
                    default:
                        throw new RuntimeException("There is no way to get here, but the compiler thinks otherwise.");
                }
            case 4:
                iD = o.r(((Integer) obj).intValue());
                i6 = iD + iZ2;
                c2Var = (c2) h0Var.f24862c;
                iZ = o.z(2);
                if (c2Var == z1Var) {
                    iZ *= 2;
                }
                switch (c2Var.ordinal()) {
                    case 0:
                        ((Double) obj2).doubleValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 1:
                        ((Float) obj2).floatValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 2:
                        iD2 = o.D(((Long) obj2).longValue());
                        return iD2 + iZ + i6;
                    case 3:
                        iD2 = o.D(((Long) obj2).longValue());
                        return iD2 + iZ + i6;
                    case 4:
                        iD2 = o.r(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 5:
                        ((Long) obj2).longValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 6:
                        ((Integer) obj2).intValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 7:
                        ((Boolean) obj2).booleanValue();
                        return iD2 + iZ + i6;
                    case 8:
                        if (obj2 instanceof h) {
                            size2 = ((h) obj2).size();
                            iB2 = o.B(size2);
                            iD2 = iB2 + size2;
                        } else {
                            iD2 = o.y((String) obj2);
                        }
                        return iD2 + iZ + i6;
                    case 9:
                        iD2 = ((b) obj2).a();
                        return iD2 + iZ + i6;
                    case 10:
                        size2 = ((b) obj2).a();
                        iB2 = o.B(size2);
                        iD2 = iB2 + size2;
                        return iD2 + iZ + i6;
                    case 11:
                        if (obj2 instanceof h) {
                            size2 = ((h) obj2).size();
                            iB2 = o.B(size2);
                        } else {
                            size2 = ((byte[]) obj2).length;
                            iB2 = o.B(size2);
                        }
                        iD2 = iB2 + size2;
                        return iD2 + iZ + i6;
                    case 12:
                        iD2 = o.B(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 13:
                        iD2 = o.r(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 14:
                        ((Integer) obj2).intValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 15:
                        ((Long) obj2).longValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 16:
                        int iIntValue5 = ((Integer) obj2).intValue();
                        iD2 = o.B((iIntValue5 >> 31) ^ (iIntValue5 << 1));
                        return iD2 + iZ + i6;
                    case 17:
                        long jLongValue5 = ((Long) obj2).longValue();
                        iD2 = o.D((jLongValue5 >> 63) ^ (jLongValue5 << 1));
                        return iD2 + iZ + i6;
                    default:
                        throw new RuntimeException("There is no way to get here, but the compiler thinks otherwise.");
                }
            case 5:
                ((Long) obj).longValue();
                iD = 8;
                i6 = iD + iZ2;
                c2Var = (c2) h0Var.f24862c;
                iZ = o.z(2);
                if (c2Var == z1Var) {
                    iZ *= 2;
                }
                switch (c2Var.ordinal()) {
                    case 0:
                        ((Double) obj2).doubleValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 1:
                        ((Float) obj2).floatValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 2:
                        iD2 = o.D(((Long) obj2).longValue());
                        return iD2 + iZ + i6;
                    case 3:
                        iD2 = o.D(((Long) obj2).longValue());
                        return iD2 + iZ + i6;
                    case 4:
                        iD2 = o.r(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 5:
                        ((Long) obj2).longValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 6:
                        ((Integer) obj2).intValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 7:
                        ((Boolean) obj2).booleanValue();
                        return iD2 + iZ + i6;
                    case 8:
                        if (obj2 instanceof h) {
                            size2 = ((h) obj2).size();
                            iB2 = o.B(size2);
                            iD2 = iB2 + size2;
                        } else {
                            iD2 = o.y((String) obj2);
                        }
                        return iD2 + iZ + i6;
                    case 9:
                        iD2 = ((b) obj2).a();
                        return iD2 + iZ + i6;
                    case 10:
                        size2 = ((b) obj2).a();
                        iB2 = o.B(size2);
                        iD2 = iB2 + size2;
                        return iD2 + iZ + i6;
                    case 11:
                        if (obj2 instanceof h) {
                            size2 = ((h) obj2).size();
                            iB2 = o.B(size2);
                        } else {
                            size2 = ((byte[]) obj2).length;
                            iB2 = o.B(size2);
                        }
                        iD2 = iB2 + size2;
                        return iD2 + iZ + i6;
                    case 12:
                        iD2 = o.B(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 13:
                        iD2 = o.r(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 14:
                        ((Integer) obj2).intValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 15:
                        ((Long) obj2).longValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 16:
                        int iIntValue6 = ((Integer) obj2).intValue();
                        iD2 = o.B((iIntValue6 >> 31) ^ (iIntValue6 << 1));
                        return iD2 + iZ + i6;
                    case 17:
                        long jLongValue6 = ((Long) obj2).longValue();
                        iD2 = o.D((jLongValue6 >> 63) ^ (jLongValue6 << 1));
                        return iD2 + iZ + i6;
                    default:
                        throw new RuntimeException("There is no way to get here, but the compiler thinks otherwise.");
                }
            case 6:
                ((Integer) obj).intValue();
                iD = 4;
                i6 = iD + iZ2;
                c2Var = (c2) h0Var.f24862c;
                iZ = o.z(2);
                if (c2Var == z1Var) {
                    iZ *= 2;
                }
                switch (c2Var.ordinal()) {
                    case 0:
                        ((Double) obj2).doubleValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 1:
                        ((Float) obj2).floatValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 2:
                        iD2 = o.D(((Long) obj2).longValue());
                        return iD2 + iZ + i6;
                    case 3:
                        iD2 = o.D(((Long) obj2).longValue());
                        return iD2 + iZ + i6;
                    case 4:
                        iD2 = o.r(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 5:
                        ((Long) obj2).longValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 6:
                        ((Integer) obj2).intValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 7:
                        ((Boolean) obj2).booleanValue();
                        return iD2 + iZ + i6;
                    case 8:
                        if (obj2 instanceof h) {
                            size2 = ((h) obj2).size();
                            iB2 = o.B(size2);
                            iD2 = iB2 + size2;
                        } else {
                            iD2 = o.y((String) obj2);
                        }
                        return iD2 + iZ + i6;
                    case 9:
                        iD2 = ((b) obj2).a();
                        return iD2 + iZ + i6;
                    case 10:
                        size2 = ((b) obj2).a();
                        iB2 = o.B(size2);
                        iD2 = iB2 + size2;
                        return iD2 + iZ + i6;
                    case 11:
                        if (obj2 instanceof h) {
                            size2 = ((h) obj2).size();
                            iB2 = o.B(size2);
                        } else {
                            size2 = ((byte[]) obj2).length;
                            iB2 = o.B(size2);
                        }
                        iD2 = iB2 + size2;
                        return iD2 + iZ + i6;
                    case 12:
                        iD2 = o.B(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 13:
                        iD2 = o.r(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 14:
                        ((Integer) obj2).intValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 15:
                        ((Long) obj2).longValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 16:
                        int iIntValue7 = ((Integer) obj2).intValue();
                        iD2 = o.B((iIntValue7 >> 31) ^ (iIntValue7 << 1));
                        return iD2 + iZ + i6;
                    case 17:
                        long jLongValue7 = ((Long) obj2).longValue();
                        iD2 = o.D((jLongValue7 >> 63) ^ (jLongValue7 << 1));
                        return iD2 + iZ + i6;
                    default:
                        throw new RuntimeException("There is no way to get here, but the compiler thinks otherwise.");
                }
            case 7:
                ((Boolean) obj).booleanValue();
                iD = 1;
                i6 = iD + iZ2;
                c2Var = (c2) h0Var.f24862c;
                iZ = o.z(2);
                if (c2Var == z1Var) {
                    iZ *= 2;
                }
                switch (c2Var.ordinal()) {
                    case 0:
                        ((Double) obj2).doubleValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 1:
                        ((Float) obj2).floatValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 2:
                        iD2 = o.D(((Long) obj2).longValue());
                        return iD2 + iZ + i6;
                    case 3:
                        iD2 = o.D(((Long) obj2).longValue());
                        return iD2 + iZ + i6;
                    case 4:
                        iD2 = o.r(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 5:
                        ((Long) obj2).longValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 6:
                        ((Integer) obj2).intValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 7:
                        ((Boolean) obj2).booleanValue();
                        return iD2 + iZ + i6;
                    case 8:
                        if (obj2 instanceof h) {
                            size2 = ((h) obj2).size();
                            iB2 = o.B(size2);
                            iD2 = iB2 + size2;
                        } else {
                            iD2 = o.y((String) obj2);
                        }
                        return iD2 + iZ + i6;
                    case 9:
                        iD2 = ((b) obj2).a();
                        return iD2 + iZ + i6;
                    case 10:
                        size2 = ((b) obj2).a();
                        iB2 = o.B(size2);
                        iD2 = iB2 + size2;
                        return iD2 + iZ + i6;
                    case 11:
                        if (obj2 instanceof h) {
                            size2 = ((h) obj2).size();
                            iB2 = o.B(size2);
                        } else {
                            size2 = ((byte[]) obj2).length;
                            iB2 = o.B(size2);
                        }
                        iD2 = iB2 + size2;
                        return iD2 + iZ + i6;
                    case 12:
                        iD2 = o.B(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 13:
                        iD2 = o.r(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 14:
                        ((Integer) obj2).intValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 15:
                        ((Long) obj2).longValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 16:
                        int iIntValue8 = ((Integer) obj2).intValue();
                        iD2 = o.B((iIntValue8 >> 31) ^ (iIntValue8 << 1));
                        return iD2 + iZ + i6;
                    case 17:
                        long jLongValue8 = ((Long) obj2).longValue();
                        iD2 = o.D((jLongValue8 >> 63) ^ (jLongValue8 << 1));
                        return iD2 + iZ + i6;
                    default:
                        throw new RuntimeException("There is no way to get here, but the compiler thinks otherwise.");
                }
            case 8:
                if (obj instanceof h) {
                    size = ((h) obj).size();
                    iB = o.B(size);
                    iD = size + iB;
                } else {
                    iD = o.y((String) obj);
                }
                i6 = iD + iZ2;
                c2Var = (c2) h0Var.f24862c;
                iZ = o.z(2);
                if (c2Var == z1Var) {
                    iZ *= 2;
                }
                switch (c2Var.ordinal()) {
                    case 0:
                        ((Double) obj2).doubleValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 1:
                        ((Float) obj2).floatValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 2:
                        iD2 = o.D(((Long) obj2).longValue());
                        return iD2 + iZ + i6;
                    case 3:
                        iD2 = o.D(((Long) obj2).longValue());
                        return iD2 + iZ + i6;
                    case 4:
                        iD2 = o.r(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 5:
                        ((Long) obj2).longValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 6:
                        ((Integer) obj2).intValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 7:
                        ((Boolean) obj2).booleanValue();
                        return iD2 + iZ + i6;
                    case 8:
                        if (obj2 instanceof h) {
                            size2 = ((h) obj2).size();
                            iB2 = o.B(size2);
                            iD2 = iB2 + size2;
                        } else {
                            iD2 = o.y((String) obj2);
                        }
                        return iD2 + iZ + i6;
                    case 9:
                        iD2 = ((b) obj2).a();
                        return iD2 + iZ + i6;
                    case 10:
                        size2 = ((b) obj2).a();
                        iB2 = o.B(size2);
                        iD2 = iB2 + size2;
                        return iD2 + iZ + i6;
                    case 11:
                        if (obj2 instanceof h) {
                            size2 = ((h) obj2).size();
                            iB2 = o.B(size2);
                        } else {
                            size2 = ((byte[]) obj2).length;
                            iB2 = o.B(size2);
                        }
                        iD2 = iB2 + size2;
                        return iD2 + iZ + i6;
                    case 12:
                        iD2 = o.B(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 13:
                        iD2 = o.r(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 14:
                        ((Integer) obj2).intValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 15:
                        ((Long) obj2).longValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 16:
                        int iIntValue9 = ((Integer) obj2).intValue();
                        iD2 = o.B((iIntValue9 >> 31) ^ (iIntValue9 << 1));
                        return iD2 + iZ + i6;
                    case 17:
                        long jLongValue9 = ((Long) obj2).longValue();
                        iD2 = o.D((jLongValue9 >> 63) ^ (jLongValue9 << 1));
                        return iD2 + iZ + i6;
                    default:
                        throw new RuntimeException("There is no way to get here, but the compiler thinks otherwise.");
                }
            case 9:
                iD = ((b) obj).a();
                i6 = iD + iZ2;
                c2Var = (c2) h0Var.f24862c;
                iZ = o.z(2);
                if (c2Var == z1Var) {
                    iZ *= 2;
                }
                switch (c2Var.ordinal()) {
                    case 0:
                        ((Double) obj2).doubleValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 1:
                        ((Float) obj2).floatValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 2:
                        iD2 = o.D(((Long) obj2).longValue());
                        return iD2 + iZ + i6;
                    case 3:
                        iD2 = o.D(((Long) obj2).longValue());
                        return iD2 + iZ + i6;
                    case 4:
                        iD2 = o.r(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 5:
                        ((Long) obj2).longValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 6:
                        ((Integer) obj2).intValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 7:
                        ((Boolean) obj2).booleanValue();
                        return iD2 + iZ + i6;
                    case 8:
                        if (obj2 instanceof h) {
                            size2 = ((h) obj2).size();
                            iB2 = o.B(size2);
                            iD2 = iB2 + size2;
                        } else {
                            iD2 = o.y((String) obj2);
                        }
                        return iD2 + iZ + i6;
                    case 9:
                        iD2 = ((b) obj2).a();
                        return iD2 + iZ + i6;
                    case 10:
                        size2 = ((b) obj2).a();
                        iB2 = o.B(size2);
                        iD2 = iB2 + size2;
                        return iD2 + iZ + i6;
                    case 11:
                        if (obj2 instanceof h) {
                            size2 = ((h) obj2).size();
                            iB2 = o.B(size2);
                        } else {
                            size2 = ((byte[]) obj2).length;
                            iB2 = o.B(size2);
                        }
                        iD2 = iB2 + size2;
                        return iD2 + iZ + i6;
                    case 12:
                        iD2 = o.B(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 13:
                        iD2 = o.r(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 14:
                        ((Integer) obj2).intValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 15:
                        ((Long) obj2).longValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 16:
                        int iIntValue10 = ((Integer) obj2).intValue();
                        iD2 = o.B((iIntValue10 >> 31) ^ (iIntValue10 << 1));
                        return iD2 + iZ + i6;
                    case 17:
                        long jLongValue10 = ((Long) obj2).longValue();
                        iD2 = o.D((jLongValue10 >> 63) ^ (jLongValue10 << 1));
                        return iD2 + iZ + i6;
                    default:
                        throw new RuntimeException("There is no way to get here, but the compiler thinks otherwise.");
                }
            case 10:
                size = ((b) obj).a();
                iB = o.B(size);
                iD = size + iB;
                i6 = iD + iZ2;
                c2Var = (c2) h0Var.f24862c;
                iZ = o.z(2);
                if (c2Var == z1Var) {
                    iZ *= 2;
                }
                switch (c2Var.ordinal()) {
                    case 0:
                        ((Double) obj2).doubleValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 1:
                        ((Float) obj2).floatValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 2:
                        iD2 = o.D(((Long) obj2).longValue());
                        return iD2 + iZ + i6;
                    case 3:
                        iD2 = o.D(((Long) obj2).longValue());
                        return iD2 + iZ + i6;
                    case 4:
                        iD2 = o.r(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 5:
                        ((Long) obj2).longValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 6:
                        ((Integer) obj2).intValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 7:
                        ((Boolean) obj2).booleanValue();
                        return iD2 + iZ + i6;
                    case 8:
                        if (obj2 instanceof h) {
                            size2 = ((h) obj2).size();
                            iB2 = o.B(size2);
                            iD2 = iB2 + size2;
                        } else {
                            iD2 = o.y((String) obj2);
                        }
                        return iD2 + iZ + i6;
                    case 9:
                        iD2 = ((b) obj2).a();
                        return iD2 + iZ + i6;
                    case 10:
                        size2 = ((b) obj2).a();
                        iB2 = o.B(size2);
                        iD2 = iB2 + size2;
                        return iD2 + iZ + i6;
                    case 11:
                        if (obj2 instanceof h) {
                            size2 = ((h) obj2).size();
                            iB2 = o.B(size2);
                        } else {
                            size2 = ((byte[]) obj2).length;
                            iB2 = o.B(size2);
                        }
                        iD2 = iB2 + size2;
                        return iD2 + iZ + i6;
                    case 12:
                        iD2 = o.B(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 13:
                        iD2 = o.r(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 14:
                        ((Integer) obj2).intValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 15:
                        ((Long) obj2).longValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 16:
                        int iIntValue11 = ((Integer) obj2).intValue();
                        iD2 = o.B((iIntValue11 >> 31) ^ (iIntValue11 << 1));
                        return iD2 + iZ + i6;
                    case 17:
                        long jLongValue11 = ((Long) obj2).longValue();
                        iD2 = o.D((jLongValue11 >> 63) ^ (jLongValue11 << 1));
                        return iD2 + iZ + i6;
                    default:
                        throw new RuntimeException("There is no way to get here, but the compiler thinks otherwise.");
                }
            case 11:
                if (obj instanceof h) {
                    size = ((h) obj).size();
                    iB = o.B(size);
                } else {
                    size = ((byte[]) obj).length;
                    iB = o.B(size);
                }
                iD = size + iB;
                i6 = iD + iZ2;
                c2Var = (c2) h0Var.f24862c;
                iZ = o.z(2);
                if (c2Var == z1Var) {
                    iZ *= 2;
                }
                switch (c2Var.ordinal()) {
                    case 0:
                        ((Double) obj2).doubleValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 1:
                        ((Float) obj2).floatValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 2:
                        iD2 = o.D(((Long) obj2).longValue());
                        return iD2 + iZ + i6;
                    case 3:
                        iD2 = o.D(((Long) obj2).longValue());
                        return iD2 + iZ + i6;
                    case 4:
                        iD2 = o.r(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 5:
                        ((Long) obj2).longValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 6:
                        ((Integer) obj2).intValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 7:
                        ((Boolean) obj2).booleanValue();
                        return iD2 + iZ + i6;
                    case 8:
                        if (obj2 instanceof h) {
                            size2 = ((h) obj2).size();
                            iB2 = o.B(size2);
                            iD2 = iB2 + size2;
                        } else {
                            iD2 = o.y((String) obj2);
                        }
                        return iD2 + iZ + i6;
                    case 9:
                        iD2 = ((b) obj2).a();
                        return iD2 + iZ + i6;
                    case 10:
                        size2 = ((b) obj2).a();
                        iB2 = o.B(size2);
                        iD2 = iB2 + size2;
                        return iD2 + iZ + i6;
                    case 11:
                        if (obj2 instanceof h) {
                            size2 = ((h) obj2).size();
                            iB2 = o.B(size2);
                        } else {
                            size2 = ((byte[]) obj2).length;
                            iB2 = o.B(size2);
                        }
                        iD2 = iB2 + size2;
                        return iD2 + iZ + i6;
                    case 12:
                        iD2 = o.B(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 13:
                        iD2 = o.r(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 14:
                        ((Integer) obj2).intValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 15:
                        ((Long) obj2).longValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 16:
                        int iIntValue12 = ((Integer) obj2).intValue();
                        iD2 = o.B((iIntValue12 >> 31) ^ (iIntValue12 << 1));
                        return iD2 + iZ + i6;
                    case 17:
                        long jLongValue12 = ((Long) obj2).longValue();
                        iD2 = o.D((jLongValue12 >> 63) ^ (jLongValue12 << 1));
                        return iD2 + iZ + i6;
                    default:
                        throw new RuntimeException("There is no way to get here, but the compiler thinks otherwise.");
                }
            case 12:
                iD = o.B(((Integer) obj).intValue());
                i6 = iD + iZ2;
                c2Var = (c2) h0Var.f24862c;
                iZ = o.z(2);
                if (c2Var == z1Var) {
                    iZ *= 2;
                }
                switch (c2Var.ordinal()) {
                    case 0:
                        ((Double) obj2).doubleValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 1:
                        ((Float) obj2).floatValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 2:
                        iD2 = o.D(((Long) obj2).longValue());
                        return iD2 + iZ + i6;
                    case 3:
                        iD2 = o.D(((Long) obj2).longValue());
                        return iD2 + iZ + i6;
                    case 4:
                        iD2 = o.r(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 5:
                        ((Long) obj2).longValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 6:
                        ((Integer) obj2).intValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 7:
                        ((Boolean) obj2).booleanValue();
                        return iD2 + iZ + i6;
                    case 8:
                        if (obj2 instanceof h) {
                            size2 = ((h) obj2).size();
                            iB2 = o.B(size2);
                            iD2 = iB2 + size2;
                        } else {
                            iD2 = o.y((String) obj2);
                        }
                        return iD2 + iZ + i6;
                    case 9:
                        iD2 = ((b) obj2).a();
                        return iD2 + iZ + i6;
                    case 10:
                        size2 = ((b) obj2).a();
                        iB2 = o.B(size2);
                        iD2 = iB2 + size2;
                        return iD2 + iZ + i6;
                    case 11:
                        if (obj2 instanceof h) {
                            size2 = ((h) obj2).size();
                            iB2 = o.B(size2);
                        } else {
                            size2 = ((byte[]) obj2).length;
                            iB2 = o.B(size2);
                        }
                        iD2 = iB2 + size2;
                        return iD2 + iZ + i6;
                    case 12:
                        iD2 = o.B(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 13:
                        iD2 = o.r(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 14:
                        ((Integer) obj2).intValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 15:
                        ((Long) obj2).longValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 16:
                        int iIntValue13 = ((Integer) obj2).intValue();
                        iD2 = o.B((iIntValue13 >> 31) ^ (iIntValue13 << 1));
                        return iD2 + iZ + i6;
                    case 17:
                        long jLongValue13 = ((Long) obj2).longValue();
                        iD2 = o.D((jLongValue13 >> 63) ^ (jLongValue13 << 1));
                        return iD2 + iZ + i6;
                    default:
                        throw new RuntimeException("There is no way to get here, but the compiler thinks otherwise.");
                }
            case 13:
                iD = o.r(((Integer) obj).intValue());
                i6 = iD + iZ2;
                c2Var = (c2) h0Var.f24862c;
                iZ = o.z(2);
                if (c2Var == z1Var) {
                    iZ *= 2;
                }
                switch (c2Var.ordinal()) {
                    case 0:
                        ((Double) obj2).doubleValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 1:
                        ((Float) obj2).floatValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 2:
                        iD2 = o.D(((Long) obj2).longValue());
                        return iD2 + iZ + i6;
                    case 3:
                        iD2 = o.D(((Long) obj2).longValue());
                        return iD2 + iZ + i6;
                    case 4:
                        iD2 = o.r(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 5:
                        ((Long) obj2).longValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 6:
                        ((Integer) obj2).intValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 7:
                        ((Boolean) obj2).booleanValue();
                        return iD2 + iZ + i6;
                    case 8:
                        if (obj2 instanceof h) {
                            size2 = ((h) obj2).size();
                            iB2 = o.B(size2);
                            iD2 = iB2 + size2;
                        } else {
                            iD2 = o.y((String) obj2);
                        }
                        return iD2 + iZ + i6;
                    case 9:
                        iD2 = ((b) obj2).a();
                        return iD2 + iZ + i6;
                    case 10:
                        size2 = ((b) obj2).a();
                        iB2 = o.B(size2);
                        iD2 = iB2 + size2;
                        return iD2 + iZ + i6;
                    case 11:
                        if (obj2 instanceof h) {
                            size2 = ((h) obj2).size();
                            iB2 = o.B(size2);
                        } else {
                            size2 = ((byte[]) obj2).length;
                            iB2 = o.B(size2);
                        }
                        iD2 = iB2 + size2;
                        return iD2 + iZ + i6;
                    case 12:
                        iD2 = o.B(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 13:
                        iD2 = o.r(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 14:
                        ((Integer) obj2).intValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 15:
                        ((Long) obj2).longValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 16:
                        int iIntValue14 = ((Integer) obj2).intValue();
                        iD2 = o.B((iIntValue14 >> 31) ^ (iIntValue14 << 1));
                        return iD2 + iZ + i6;
                    case 17:
                        long jLongValue14 = ((Long) obj2).longValue();
                        iD2 = o.D((jLongValue14 >> 63) ^ (jLongValue14 << 1));
                        return iD2 + iZ + i6;
                    default:
                        throw new RuntimeException("There is no way to get here, but the compiler thinks otherwise.");
                }
            case 14:
                ((Integer) obj).intValue();
                iD = 4;
                i6 = iD + iZ2;
                c2Var = (c2) h0Var.f24862c;
                iZ = o.z(2);
                if (c2Var == z1Var) {
                    iZ *= 2;
                }
                switch (c2Var.ordinal()) {
                    case 0:
                        ((Double) obj2).doubleValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 1:
                        ((Float) obj2).floatValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 2:
                        iD2 = o.D(((Long) obj2).longValue());
                        return iD2 + iZ + i6;
                    case 3:
                        iD2 = o.D(((Long) obj2).longValue());
                        return iD2 + iZ + i6;
                    case 4:
                        iD2 = o.r(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 5:
                        ((Long) obj2).longValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 6:
                        ((Integer) obj2).intValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 7:
                        ((Boolean) obj2).booleanValue();
                        return iD2 + iZ + i6;
                    case 8:
                        if (obj2 instanceof h) {
                            size2 = ((h) obj2).size();
                            iB2 = o.B(size2);
                            iD2 = iB2 + size2;
                        } else {
                            iD2 = o.y((String) obj2);
                        }
                        return iD2 + iZ + i6;
                    case 9:
                        iD2 = ((b) obj2).a();
                        return iD2 + iZ + i6;
                    case 10:
                        size2 = ((b) obj2).a();
                        iB2 = o.B(size2);
                        iD2 = iB2 + size2;
                        return iD2 + iZ + i6;
                    case 11:
                        if (obj2 instanceof h) {
                            size2 = ((h) obj2).size();
                            iB2 = o.B(size2);
                        } else {
                            size2 = ((byte[]) obj2).length;
                            iB2 = o.B(size2);
                        }
                        iD2 = iB2 + size2;
                        return iD2 + iZ + i6;
                    case 12:
                        iD2 = o.B(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 13:
                        iD2 = o.r(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 14:
                        ((Integer) obj2).intValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 15:
                        ((Long) obj2).longValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 16:
                        int iIntValue15 = ((Integer) obj2).intValue();
                        iD2 = o.B((iIntValue15 >> 31) ^ (iIntValue15 << 1));
                        return iD2 + iZ + i6;
                    case 17:
                        long jLongValue15 = ((Long) obj2).longValue();
                        iD2 = o.D((jLongValue15 >> 63) ^ (jLongValue15 << 1));
                        return iD2 + iZ + i6;
                    default:
                        throw new RuntimeException("There is no way to get here, but the compiler thinks otherwise.");
                }
            case 15:
                ((Long) obj).longValue();
                iD = 8;
                i6 = iD + iZ2;
                c2Var = (c2) h0Var.f24862c;
                iZ = o.z(2);
                if (c2Var == z1Var) {
                    iZ *= 2;
                }
                switch (c2Var.ordinal()) {
                    case 0:
                        ((Double) obj2).doubleValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 1:
                        ((Float) obj2).floatValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 2:
                        iD2 = o.D(((Long) obj2).longValue());
                        return iD2 + iZ + i6;
                    case 3:
                        iD2 = o.D(((Long) obj2).longValue());
                        return iD2 + iZ + i6;
                    case 4:
                        iD2 = o.r(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 5:
                        ((Long) obj2).longValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 6:
                        ((Integer) obj2).intValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 7:
                        ((Boolean) obj2).booleanValue();
                        return iD2 + iZ + i6;
                    case 8:
                        if (obj2 instanceof h) {
                            size2 = ((h) obj2).size();
                            iB2 = o.B(size2);
                            iD2 = iB2 + size2;
                        } else {
                            iD2 = o.y((String) obj2);
                        }
                        return iD2 + iZ + i6;
                    case 9:
                        iD2 = ((b) obj2).a();
                        return iD2 + iZ + i6;
                    case 10:
                        size2 = ((b) obj2).a();
                        iB2 = o.B(size2);
                        iD2 = iB2 + size2;
                        return iD2 + iZ + i6;
                    case 11:
                        if (obj2 instanceof h) {
                            size2 = ((h) obj2).size();
                            iB2 = o.B(size2);
                        } else {
                            size2 = ((byte[]) obj2).length;
                            iB2 = o.B(size2);
                        }
                        iD2 = iB2 + size2;
                        return iD2 + iZ + i6;
                    case 12:
                        iD2 = o.B(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 13:
                        iD2 = o.r(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 14:
                        ((Integer) obj2).intValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 15:
                        ((Long) obj2).longValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 16:
                        int iIntValue16 = ((Integer) obj2).intValue();
                        iD2 = o.B((iIntValue16 >> 31) ^ (iIntValue16 << 1));
                        return iD2 + iZ + i6;
                    case 17:
                        long jLongValue16 = ((Long) obj2).longValue();
                        iD2 = o.D((jLongValue16 >> 63) ^ (jLongValue16 << 1));
                        return iD2 + iZ + i6;
                    default:
                        throw new RuntimeException("There is no way to get here, but the compiler thinks otherwise.");
                }
            case 16:
                int iIntValue17 = ((Integer) obj).intValue();
                iD = o.B((iIntValue17 >> 31) ^ (iIntValue17 << 1));
                i6 = iD + iZ2;
                c2Var = (c2) h0Var.f24862c;
                iZ = o.z(2);
                if (c2Var == z1Var) {
                    iZ *= 2;
                }
                switch (c2Var.ordinal()) {
                    case 0:
                        ((Double) obj2).doubleValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 1:
                        ((Float) obj2).floatValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 2:
                        iD2 = o.D(((Long) obj2).longValue());
                        return iD2 + iZ + i6;
                    case 3:
                        iD2 = o.D(((Long) obj2).longValue());
                        return iD2 + iZ + i6;
                    case 4:
                        iD2 = o.r(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 5:
                        ((Long) obj2).longValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 6:
                        ((Integer) obj2).intValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 7:
                        ((Boolean) obj2).booleanValue();
                        return iD2 + iZ + i6;
                    case 8:
                        if (obj2 instanceof h) {
                            size2 = ((h) obj2).size();
                            iB2 = o.B(size2);
                            iD2 = iB2 + size2;
                        } else {
                            iD2 = o.y((String) obj2);
                        }
                        return iD2 + iZ + i6;
                    case 9:
                        iD2 = ((b) obj2).a();
                        return iD2 + iZ + i6;
                    case 10:
                        size2 = ((b) obj2).a();
                        iB2 = o.B(size2);
                        iD2 = iB2 + size2;
                        return iD2 + iZ + i6;
                    case 11:
                        if (obj2 instanceof h) {
                            size2 = ((h) obj2).size();
                            iB2 = o.B(size2);
                        } else {
                            size2 = ((byte[]) obj2).length;
                            iB2 = o.B(size2);
                        }
                        iD2 = iB2 + size2;
                        return iD2 + iZ + i6;
                    case 12:
                        iD2 = o.B(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 13:
                        iD2 = o.r(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 14:
                        ((Integer) obj2).intValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 15:
                        ((Long) obj2).longValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 16:
                        int iIntValue18 = ((Integer) obj2).intValue();
                        iD2 = o.B((iIntValue18 >> 31) ^ (iIntValue18 << 1));
                        return iD2 + iZ + i6;
                    case 17:
                        long jLongValue17 = ((Long) obj2).longValue();
                        iD2 = o.D((jLongValue17 >> 63) ^ (jLongValue17 << 1));
                        return iD2 + iZ + i6;
                    default:
                        throw new RuntimeException("There is no way to get here, but the compiler thinks otherwise.");
                }
            case 17:
                long jLongValue18 = ((Long) obj).longValue();
                iD = o.D((jLongValue18 >> 63) ^ (jLongValue18 << 1));
                i6 = iD + iZ2;
                c2Var = (c2) h0Var.f24862c;
                iZ = o.z(2);
                if (c2Var == z1Var) {
                    iZ *= 2;
                }
                switch (c2Var.ordinal()) {
                    case 0:
                        ((Double) obj2).doubleValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 1:
                        ((Float) obj2).floatValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 2:
                        iD2 = o.D(((Long) obj2).longValue());
                        return iD2 + iZ + i6;
                    case 3:
                        iD2 = o.D(((Long) obj2).longValue());
                        return iD2 + iZ + i6;
                    case 4:
                        iD2 = o.r(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 5:
                        ((Long) obj2).longValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 6:
                        ((Integer) obj2).intValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 7:
                        ((Boolean) obj2).booleanValue();
                        return iD2 + iZ + i6;
                    case 8:
                        if (obj2 instanceof h) {
                            size2 = ((h) obj2).size();
                            iB2 = o.B(size2);
                            iD2 = iB2 + size2;
                        } else {
                            iD2 = o.y((String) obj2);
                        }
                        return iD2 + iZ + i6;
                    case 9:
                        iD2 = ((b) obj2).a();
                        return iD2 + iZ + i6;
                    case 10:
                        size2 = ((b) obj2).a();
                        iB2 = o.B(size2);
                        iD2 = iB2 + size2;
                        return iD2 + iZ + i6;
                    case 11:
                        if (obj2 instanceof h) {
                            size2 = ((h) obj2).size();
                            iB2 = o.B(size2);
                        } else {
                            size2 = ((byte[]) obj2).length;
                            iB2 = o.B(size2);
                        }
                        iD2 = iB2 + size2;
                        return iD2 + iZ + i6;
                    case 12:
                        iD2 = o.B(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 13:
                        iD2 = o.r(((Integer) obj2).intValue());
                        return iD2 + iZ + i6;
                    case 14:
                        ((Integer) obj2).intValue();
                        iD2 = 4;
                        return iD2 + iZ + i6;
                    case 15:
                        ((Long) obj2).longValue();
                        iD2 = 8;
                        return iD2 + iZ + i6;
                    case 16:
                        int iIntValue19 = ((Integer) obj2).intValue();
                        iD2 = o.B((iIntValue19 >> 31) ^ (iIntValue19 << 1));
                        return iD2 + iZ + i6;
                    case 17:
                        long jLongValue19 = ((Long) obj2).longValue();
                        iD2 = o.D((jLongValue19 >> 63) ^ (jLongValue19 << 1));
                        return iD2 + iZ + i6;
                    default:
                        throw new RuntimeException("There is no way to get here, but the compiler thinks otherwise.");
                }
            default:
                throw new RuntimeException("There is no way to get here, but the compiler thinks otherwise.");
        }
    }
}
