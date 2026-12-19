package androidx.datastore.preferences.protobuf;

/* JADX INFO: loaded from: classes.dex */
public final class v1 extends t0 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ int f1887c;

    public static int l(byte[] bArr, int i6, long j10, int i10) {
        if (i10 == 0) {
            v1 v1Var = x1.f1893a;
            if (i6 > -12) {
                return -1;
            }
            return i6;
        }
        if (i10 == 1) {
            return x1.c(i6, u1.g(bArr, j10));
        }
        if (i10 == 2) {
            return x1.d(i6, u1.g(bArr, j10), u1.g(bArr, j10 + 1));
        }
        throw new AssertionError();
    }

    /* JADX WARN: Code duplicated, block: B:104:0x0183  */
    /* JADX WARN: Code duplicated, block: B:105:0x0185  */
    /* JADX WARN: Code duplicated, block: B:109:0x018c  */
    /* JADX WARN: Code duplicated, block: B:114:0x01ab  */
    /* JADX WARN: Code duplicated, block: B:124:0x0067 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:125:0x0094 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:126:0x008f A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:129:0x004b A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:130:0x006e A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:131:0x00b4 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:132:0x00af A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:133:0x009b A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:134:0x00d0 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:140:0x003e A[EDGE_INSN: B:140:0x003e->B:135:0x003e BREAK  A[LOOP:2: B:23:0x0052->B:30:0x005e], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:145:0x0151 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:147:0x0132 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:148:0x0181 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:149:0x017c A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:151:0x01a7 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:152:0x01a2 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:153:0x0158 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:154:0x0188 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:155:0x01cc A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:161:0x0122 A[EDGE_INSN: B:161:0x0122->B:156:0x0122 BREAK  A[LOOP:5: B:81:0x0139->B:88:0x0148], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:17:0x0040  */
    /* JADX WARN: Code duplicated, block: B:19:0x0046  */
    /* JADX WARN: Code duplicated, block: B:20:0x0048  */
    /* JADX WARN: Code duplicated, block: B:24:0x0054  */
    /* JADX WARN: Code duplicated, block: B:26:0x0058  */
    /* JADX WARN: Code duplicated, block: B:27:0x005a  */
    /* JADX WARN: Code duplicated, block: B:30:0x005e A[LOOP:2: B:23:0x0052->B:30:0x005e, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:32:0x0069  */
    /* JADX WARN: Code duplicated, block: B:33:0x006b  */
    /* JADX WARN: Code duplicated, block: B:36:0x0070  */
    /* JADX WARN: Code duplicated, block: B:46:0x0096  */
    /* JADX WARN: Code duplicated, block: B:47:0x0098  */
    /* JADX WARN: Code duplicated, block: B:51:0x009f  */
    /* JADX WARN: Code duplicated, block: B:56:0x00b8  */
    /* JADX WARN: Code duplicated, block: B:75:0x0124  */
    /* JADX WARN: Code duplicated, block: B:77:0x012d  */
    /* JADX WARN: Code duplicated, block: B:78:0x012f  */
    /* JADX WARN: Code duplicated, block: B:82:0x013b  */
    /* JADX WARN: Code duplicated, block: B:84:0x0142  */
    /* JADX WARN: Code duplicated, block: B:85:0x0144  */
    /* JADX WARN: Code duplicated, block: B:88:0x0148 A[LOOP:5: B:81:0x0139->B:88:0x0148, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:90:0x0153  */
    /* JADX WARN: Code duplicated, block: B:91:0x0155  */
    /* JADX WARN: Code duplicated, block: B:94:0x015a  */
    public final String i(byte[] bArr, int i6, int i10) throws d0 {
        int i11;
        byte bG;
        boolean z2;
        byte bG2;
        boolean z3;
        boolean z9;
        boolean z10;
        int i12;
        byte b3;
        boolean z11;
        byte b10;
        boolean z12;
        boolean z13;
        boolean z14;
        switch (this.f1887c) {
            case 0:
                if ((i6 | i10 | ((bArr.length - i6) - i10)) < 0) {
                    throw new ArrayIndexOutOfBoundsException(String.format("buffer length=%d, index=%d, size=%d", Integer.valueOf(bArr.length), Integer.valueOf(i6), Integer.valueOf(i10)));
                }
                int i13 = i6 + i10;
                char[] cArr = new char[i10];
                int i14 = i6;
                int i15 = 0;
                while (i14 < i13) {
                    byte b11 = bArr[i14];
                    if (!(b11 >= 0)) {
                        while (i14 < i13) {
                            i12 = i14 + 1;
                            b3 = bArr[i14];
                            if (b3 >= 0) {
                                z11 = true;
                            } else {
                                z11 = false;
                            }
                            if (z11) {
                                cArr[i15] = (char) b3;
                                i15++;
                                i14 = i12;
                                while (i14 < i13) {
                                    b10 = bArr[i14];
                                    if (b10 >= 0) {
                                        z12 = true;
                                    } else {
                                        z12 = false;
                                    }
                                    if (!z12) {
                                    }
                                    i14++;
                                    cArr[i15] = (char) b10;
                                    i15++;
                                    break;
                                }
                            } else {
                                if (b3 < -32) {
                                    z13 = true;
                                } else {
                                    z13 = false;
                                }
                                if (!z13) {
                                    if (b3 < -16) {
                                        z14 = true;
                                    } else {
                                        z14 = false;
                                    }
                                    if (z14) {
                                        if (i12 < i13 - 1) {
                                            throw d0.a();
                                        }
                                        int i16 = i12 + 1;
                                        t0.b(b3, bArr[i12], bArr[i16], cArr, i15);
                                        i14 = i16 + 1;
                                        i15++;
                                    } else {
                                        if (i12 < i13 - 2) {
                                            throw d0.a();
                                        }
                                        int i17 = i12 + 1;
                                        byte b12 = bArr[i12];
                                        int i18 = i17 + 1;
                                        byte b13 = bArr[i17];
                                        i14 = i18 + 1;
                                        t0.a(b3, b12, b13, bArr[i18], cArr, i15);
                                        i15 = i15 + 1 + 1;
                                    }
                                } else {
                                    if (i12 < i13) {
                                        throw d0.a();
                                    }
                                    i14 = i12 + 1;
                                    byte b14 = bArr[i12];
                                    int i19 = i15 + 1;
                                    if (b3 >= -62 || t0.e(b14)) {
                                        throw d0.a();
                                    }
                                    cArr[i15] = (char) ((b14 & 63) | ((b3 & 31) << 6));
                                    i15 = i19;
                                }
                            }
                        }
                        return new String(cArr, 0, i15);
                    }
                    i14++;
                    cArr[i15] = (char) b11;
                    i15++;
                }
                while (i14 < i13) {
                    i12 = i14 + 1;
                    b3 = bArr[i14];
                    if (b3 >= 0) {
                        z11 = true;
                    } else {
                        z11 = false;
                    }
                    if (z11) {
                        cArr[i15] = (char) b3;
                        i15++;
                        i14 = i12;
                        while (i14 < i13) {
                            b10 = bArr[i14];
                            if (b10 >= 0) {
                                z12 = true;
                            } else {
                                z12 = false;
                            }
                            if (!z12) {
                            }
                            i14++;
                            cArr[i15] = (char) b10;
                            i15++;
                            break;
                        }
                    } else {
                        if (b3 < -32) {
                            z13 = true;
                        } else {
                            z13 = false;
                        }
                        if (!z13) {
                            if (i12 < i13) {
                                throw d0.a();
                            }
                            i14 = i12 + 1;
                            byte b15 = bArr[i12];
                            int i110 = i15 + 1;
                            if (b3 >= -62) {
                            }
                            throw d0.a();
                        }
                        if (b3 < -16) {
                            z14 = true;
                        } else {
                            z14 = false;
                        }
                        if (z14) {
                            if (i12 < i13 - 1) {
                                throw d0.a();
                            }
                            int i111 = i12 + 1;
                            t0.b(b3, bArr[i12], bArr[i111], cArr, i15);
                            i14 = i111 + 1;
                            i15++;
                        } else {
                            if (i12 < i13 - 2) {
                                throw d0.a();
                            }
                            int i112 = i12 + 1;
                            byte b16 = bArr[i12];
                            int i113 = i112 + 1;
                            byte b17 = bArr[i112];
                            i14 = i113 + 1;
                            t0.a(b3, b16, b17, bArr[i113], cArr, i15);
                            i15 = i15 + 1 + 1;
                        }
                    }
                }
                return new String(cArr, 0, i15);
            default:
                if ((i6 | i10 | ((bArr.length - i6) - i10)) < 0) {
                    throw new ArrayIndexOutOfBoundsException(String.format("buffer length=%d, index=%d, size=%d", Integer.valueOf(bArr.length), Integer.valueOf(i6), Integer.valueOf(i10)));
                }
                int i20 = i6 + i10;
                char[] cArr2 = new char[i10];
                int i21 = i6;
                int i22 = 0;
                while (i21 < i20) {
                    byte bG3 = u1.g(bArr, i21);
                    if (!(bG3 >= 0)) {
                        while (i21 < i20) {
                            i11 = i21 + 1;
                            bG = u1.g(bArr, i21);
                            if (bG >= 0) {
                                z2 = true;
                            } else {
                                z2 = false;
                            }
                            if (z2) {
                                cArr2[i22] = (char) bG;
                                i22++;
                                i21 = i11;
                                while (i21 < i20) {
                                    bG2 = u1.g(bArr, i21);
                                    if (bG2 >= 0) {
                                        z3 = true;
                                    } else {
                                        z3 = false;
                                    }
                                    if (!z3) {
                                    }
                                    i21++;
                                    cArr2[i22] = (char) bG2;
                                    i22++;
                                    break;
                                }
                            } else {
                                if (bG < -32) {
                                    z9 = true;
                                } else {
                                    z9 = false;
                                }
                                if (!z9) {
                                    if (bG < -16) {
                                        z10 = true;
                                    } else {
                                        z10 = false;
                                    }
                                    if (z10) {
                                        if (i11 < i20 - 1) {
                                            throw d0.a();
                                        }
                                        int i23 = i11 + 1;
                                        t0.b(bG, u1.g(bArr, i11), u1.g(bArr, i23), cArr2, i22);
                                        i21 = i23 + 1;
                                        i22++;
                                    } else {
                                        if (i11 < i20 - 2) {
                                            throw d0.a();
                                        }
                                        int i24 = i11 + 1;
                                        byte bG4 = u1.g(bArr, i11);
                                        int i25 = i24 + 1;
                                        byte bG5 = u1.g(bArr, i24);
                                        i21 = i25 + 1;
                                        t0.a(bG, bG4, bG5, u1.g(bArr, i25), cArr2, i22);
                                        i22 = i22 + 1 + 1;
                                    }
                                } else {
                                    if (i11 < i20) {
                                        throw d0.a();
                                    }
                                    i21 = i11 + 1;
                                    byte bG6 = u1.g(bArr, i11);
                                    int i26 = i22 + 1;
                                    if (bG >= -62 || t0.e(bG6)) {
                                        throw d0.a();
                                    }
                                    cArr2[i22] = (char) ((bG6 & 63) | ((bG & 31) << 6));
                                    i22 = i26;
                                }
                            }
                        }
                        return new String(cArr2, 0, i22);
                    }
                    i21++;
                    cArr2[i22] = (char) bG3;
                    i22++;
                }
                while (i21 < i20) {
                    i11 = i21 + 1;
                    bG = u1.g(bArr, i21);
                    if (bG >= 0) {
                        z2 = true;
                    } else {
                        z2 = false;
                    }
                    if (z2) {
                        cArr2[i22] = (char) bG;
                        i22++;
                        i21 = i11;
                        while (i21 < i20) {
                            bG2 = u1.g(bArr, i21);
                            if (bG2 >= 0) {
                                z3 = true;
                            } else {
                                z3 = false;
                            }
                            if (!z3) {
                            }
                            i21++;
                            cArr2[i22] = (char) bG2;
                            i22++;
                            break;
                        }
                    } else {
                        if (bG < -32) {
                            z9 = true;
                        } else {
                            z9 = false;
                        }
                        if (!z9) {
                            if (i11 < i20) {
                                throw d0.a();
                            }
                            i21 = i11 + 1;
                            byte bG7 = u1.g(bArr, i11);
                            int i27 = i22 + 1;
                            if (bG >= -62) {
                            }
                            throw d0.a();
                        }
                        if (bG < -16) {
                            z10 = true;
                        } else {
                            z10 = false;
                        }
                        if (z10) {
                            if (i11 < i20 - 1) {
                                throw d0.a();
                            }
                            int i28 = i11 + 1;
                            t0.b(bG, u1.g(bArr, i11), u1.g(bArr, i28), cArr2, i22);
                            i21 = i28 + 1;
                            i22++;
                        } else {
                            if (i11 < i20 - 2) {
                                throw d0.a();
                            }
                            int i29 = i11 + 1;
                            byte bG8 = u1.g(bArr, i11);
                            int i210 = i29 + 1;
                            byte bG9 = u1.g(bArr, i29);
                            i21 = i210 + 1;
                            t0.a(bG, bG8, bG9, u1.g(bArr, i210), cArr2, i22);
                            i22 = i22 + 1 + 1;
                        }
                    }
                }
                return new String(cArr2, 0, i22);
        }
    }

    /* JADX WARN: Code duplicated, block: B:111:0x00d0 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:112:0x00cf A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:114:0x00d8 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:13:0x0039  */
    /* JADX WARN: Code duplicated, block: B:14:0x003d  */
    /* JADX WARN: Code duplicated, block: B:16:0x0040  */
    /* JADX WARN: Code duplicated, block: B:20:0x004e A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:21:0x0050  */
    /* JADX WARN: Code duplicated, block: B:24:0x0066 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:25:0x0068 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:26:0x006a  */
    /* JADX WARN: Code duplicated, block: B:32:0x008f  */
    /* JADX WARN: Code duplicated, block: B:34:0x0097  */
    /* JADX WARN: Code duplicated, block: B:36:0x00a1  */
    /* JADX WARN: Code duplicated, block: B:42:0x00da A[ADDED_TO_REGION] */
    public final int j(CharSequence charSequence, byte[] bArr, int i6, int i10) {
        long j10;
        char c3;
        long j11;
        int i11;
        char cCharAt;
        int i12;
        char cCharAt2;
        int i13;
        int i14;
        int i15;
        char cCharAt3;
        char cCharAt4;
        char c7 = 55296;
        char c10 = 2048;
        char c11 = 128;
        switch (this.f1887c) {
            case 0:
                int length = charSequence.length();
                int i16 = i10 + i6;
                int i17 = 0;
                while (i17 < length) {
                    int i18 = i17 + i6;
                    if (i18 >= i16 || (cCharAt4 = charSequence.charAt(i17)) >= 128) {
                        if (i17 == length) {
                            return i6 + length;
                        }
                        i12 = i6 + i17;
                        while (i17 < length) {
                            cCharAt2 = charSequence.charAt(i17);
                            if (cCharAt2 < 128 || i12 >= i16) {
                                if (cCharAt2 >= 2048 && i12 <= i16 - 2) {
                                    int i19 = i12 + 1;
                                    bArr[i12] = (byte) ((cCharAt2 >>> 6) | 960);
                                    i12 = i19 + 1;
                                    bArr[i19] = (byte) ((cCharAt2 & '?') | 128);
                                } else {
                                    if ((cCharAt2 < 55296 && 57343 >= cCharAt2) || i12 > i16 - 3) {
                                        if (i12 > i16 - 4) {
                                            if (55296 > cCharAt2 && cCharAt2 <= 57343 && ((i14 = i17 + 1) == charSequence.length() || !Character.isSurrogatePair(cCharAt2, charSequence.charAt(i14)))) {
                                                throw new w1(i17, length);
                                            }
                                            throw new ArrayIndexOutOfBoundsException("Failed writing " + cCharAt2 + " at index " + i12);
                                        }
                                        i15 = i17 + 1;
                                        if (i15 != charSequence.length()) {
                                            cCharAt3 = charSequence.charAt(i15);
                                            if (Character.isSurrogatePair(cCharAt2, cCharAt3)) {
                                                int codePoint = Character.toCodePoint(cCharAt2, cCharAt3);
                                                int i20 = i12 + 1;
                                                bArr[i12] = (byte) ((codePoint >>> 18) | 240);
                                                int i21 = i20 + 1;
                                                bArr[i20] = (byte) (((codePoint >>> 12) & 63) | 128);
                                                int i22 = i21 + 1;
                                                bArr[i21] = (byte) (((codePoint >>> 6) & 63) | 128);
                                                i12 = i22 + 1;
                                                bArr[i22] = (byte) ((codePoint & 63) | 128);
                                                i17 = i15;
                                            } else {
                                                i17 = i15;
                                            }
                                        }
                                        throw new w1(i17 - 1, length);
                                    }
                                    int i23 = i12 + 1;
                                    bArr[i12] = (byte) ((cCharAt2 >>> '\f') | 480);
                                    int i24 = i23 + 1;
                                    bArr[i23] = (byte) (((cCharAt2 >>> 6) & 63) | 128);
                                    i13 = i24 + 1;
                                    bArr[i24] = (byte) ((cCharAt2 & '?') | 128);
                                }
                                i17++;
                            } else {
                                i13 = i12 + 1;
                                bArr[i12] = (byte) cCharAt2;
                            }
                            i12 = i13;
                            i17++;
                        }
                        return i12;
                    }
                    bArr[i18] = (byte) cCharAt4;
                    i17++;
                }
                if (i17 == length) {
                    return i6 + length;
                }
                i12 = i6 + i17;
                while (i17 < length) {
                    cCharAt2 = charSequence.charAt(i17);
                    if (cCharAt2 < 128) {
                        if (cCharAt2 >= 2048) {
                            if (cCharAt2 < 55296) {
                                int i25 = i12 + 1;
                                bArr[i12] = (byte) ((cCharAt2 >>> '\f') | 480);
                                int i26 = i25 + 1;
                                bArr[i25] = (byte) (((cCharAt2 >>> 6) & 63) | 128);
                                i13 = i26 + 1;
                                bArr[i26] = (byte) ((cCharAt2 & '?') | 128);
                                i12 = i13;
                            } else {
                                int i27 = i12 + 1;
                                bArr[i12] = (byte) ((cCharAt2 >>> '\f') | 480);
                                int i28 = i27 + 1;
                                bArr[i27] = (byte) (((cCharAt2 >>> 6) & 63) | 128);
                                i13 = i28 + 1;
                                bArr[i28] = (byte) ((cCharAt2 & '?') | 128);
                                i12 = i13;
                            }
                            if (i12 > i16 - 4) {
                                if (55296 > cCharAt2) {
                                }
                                throw new ArrayIndexOutOfBoundsException("Failed writing " + cCharAt2 + " at index " + i12);
                            }
                            i15 = i17 + 1;
                            if (i15 != charSequence.length()) {
                                cCharAt3 = charSequence.charAt(i15);
                                if (Character.isSurrogatePair(cCharAt2, cCharAt3)) {
                                    int codePoint2 = Character.toCodePoint(cCharAt2, cCharAt3);
                                    int i29 = i12 + 1;
                                    bArr[i12] = (byte) ((codePoint2 >>> 18) | 240);
                                    int i210 = i29 + 1;
                                    bArr[i29] = (byte) (((codePoint2 >>> 12) & 63) | 128);
                                    int i211 = i210 + 1;
                                    bArr[i210] = (byte) (((codePoint2 >>> 6) & 63) | 128);
                                    i12 = i211 + 1;
                                    bArr[i211] = (byte) ((codePoint2 & 63) | 128);
                                    i17 = i15;
                                } else {
                                    i17 = i15;
                                }
                            }
                            throw new w1(i17 - 1, length);
                        }
                        if (cCharAt2 < 55296) {
                            int i212 = i12 + 1;
                            bArr[i12] = (byte) ((cCharAt2 >>> '\f') | 480);
                            int i213 = i212 + 1;
                            bArr[i212] = (byte) (((cCharAt2 >>> 6) & 63) | 128);
                            i13 = i213 + 1;
                            bArr[i213] = (byte) ((cCharAt2 & '?') | 128);
                            i12 = i13;
                        } else {
                            int i214 = i12 + 1;
                            bArr[i12] = (byte) ((cCharAt2 >>> '\f') | 480);
                            int i215 = i214 + 1;
                            bArr[i214] = (byte) (((cCharAt2 >>> 6) & 63) | 128);
                            i13 = i215 + 1;
                            bArr[i215] = (byte) ((cCharAt2 & '?') | 128);
                            i12 = i13;
                        }
                        if (i12 > i16 - 4) {
                            if (55296 > cCharAt2) {
                            }
                            throw new ArrayIndexOutOfBoundsException("Failed writing " + cCharAt2 + " at index " + i12);
                        }
                        i15 = i17 + 1;
                        if (i15 != charSequence.length()) {
                            cCharAt3 = charSequence.charAt(i15);
                            if (Character.isSurrogatePair(cCharAt2, cCharAt3)) {
                                int codePoint3 = Character.toCodePoint(cCharAt2, cCharAt3);
                                int i216 = i12 + 1;
                                bArr[i12] = (byte) ((codePoint3 >>> 18) | 240);
                                int i217 = i216 + 1;
                                bArr[i216] = (byte) (((codePoint3 >>> 12) & 63) | 128);
                                int i218 = i217 + 1;
                                bArr[i217] = (byte) (((codePoint3 >>> 6) & 63) | 128);
                                i12 = i218 + 1;
                                bArr[i218] = (byte) ((codePoint3 & 63) | 128);
                                i17 = i15;
                            } else {
                                i17 = i15;
                            }
                        }
                        throw new w1(i17 - 1, length);
                    }
                    if (cCharAt2 >= 2048) {
                        if (cCharAt2 < 55296) {
                            int i219 = i12 + 1;
                            bArr[i12] = (byte) ((cCharAt2 >>> '\f') | 480);
                            int i2110 = i219 + 1;
                            bArr[i219] = (byte) (((cCharAt2 >>> 6) & 63) | 128);
                            i13 = i2110 + 1;
                            bArr[i2110] = (byte) ((cCharAt2 & '?') | 128);
                            i12 = i13;
                        } else {
                            int i2111 = i12 + 1;
                            bArr[i12] = (byte) ((cCharAt2 >>> '\f') | 480);
                            int i2112 = i2111 + 1;
                            bArr[i2111] = (byte) (((cCharAt2 >>> 6) & 63) | 128);
                            i13 = i2112 + 1;
                            bArr[i2112] = (byte) ((cCharAt2 & '?') | 128);
                            i12 = i13;
                        }
                        if (i12 > i16 - 4) {
                            if (55296 > cCharAt2) {
                            }
                            throw new ArrayIndexOutOfBoundsException("Failed writing " + cCharAt2 + " at index " + i12);
                        }
                        i15 = i17 + 1;
                        if (i15 != charSequence.length()) {
                            cCharAt3 = charSequence.charAt(i15);
                            if (Character.isSurrogatePair(cCharAt2, cCharAt3)) {
                                int codePoint4 = Character.toCodePoint(cCharAt2, cCharAt3);
                                int i2113 = i12 + 1;
                                bArr[i12] = (byte) ((codePoint4 >>> 18) | 240);
                                int i2114 = i2113 + 1;
                                bArr[i2113] = (byte) (((codePoint4 >>> 12) & 63) | 128);
                                int i2115 = i2114 + 1;
                                bArr[i2114] = (byte) (((codePoint4 >>> 6) & 63) | 128);
                                i12 = i2115 + 1;
                                bArr[i2115] = (byte) ((codePoint4 & 63) | 128);
                                i17 = i15;
                            } else {
                                i17 = i15;
                            }
                        }
                        throw new w1(i17 - 1, length);
                    }
                    if (cCharAt2 < 55296) {
                        int i2116 = i12 + 1;
                        bArr[i12] = (byte) ((cCharAt2 >>> '\f') | 480);
                        int i2117 = i2116 + 1;
                        bArr[i2116] = (byte) (((cCharAt2 >>> 6) & 63) | 128);
                        i13 = i2117 + 1;
                        bArr[i2117] = (byte) ((cCharAt2 & '?') | 128);
                        i12 = i13;
                    } else {
                        int i2118 = i12 + 1;
                        bArr[i12] = (byte) ((cCharAt2 >>> '\f') | 480);
                        int i2119 = i2118 + 1;
                        bArr[i2118] = (byte) (((cCharAt2 >>> 6) & 63) | 128);
                        i13 = i2119 + 1;
                        bArr[i2119] = (byte) ((cCharAt2 & '?') | 128);
                        i12 = i13;
                    }
                    if (i12 > i16 - 4) {
                        if (55296 > cCharAt2) {
                        }
                        throw new ArrayIndexOutOfBoundsException("Failed writing " + cCharAt2 + " at index " + i12);
                    }
                    i15 = i17 + 1;
                    if (i15 != charSequence.length()) {
                        cCharAt3 = charSequence.charAt(i15);
                        if (Character.isSurrogatePair(cCharAt2, cCharAt3)) {
                            int codePoint5 = Character.toCodePoint(cCharAt2, cCharAt3);
                            int i21110 = i12 + 1;
                            bArr[i12] = (byte) ((codePoint5 >>> 18) | 240);
                            int i21111 = i21110 + 1;
                            bArr[i21110] = (byte) (((codePoint5 >>> 12) & 63) | 128);
                            int i21112 = i21111 + 1;
                            bArr[i21111] = (byte) (((codePoint5 >>> 6) & 63) | 128);
                            i12 = i21112 + 1;
                            bArr[i21112] = (byte) ((codePoint5 & 63) | 128);
                            i17 = i15;
                        } else {
                            i17 = i15;
                        }
                    }
                    throw new w1(i17 - 1, length);
                    i17++;
                }
                return i12;
            default:
                long j12 = i6;
                long j13 = ((long) i10) + j12;
                int length2 = charSequence.length();
                if (length2 > i10 || bArr.length - i10 < i6) {
                    throw new ArrayIndexOutOfBoundsException("Failed writing " + charSequence.charAt(length2 - 1) + " at index " + (i6 + i10));
                }
                int i30 = 0;
                while (true) {
                    j10 = 1;
                    if (i30 < length2 && (cCharAt = charSequence.charAt(i30)) < 128) {
                        u1.p(bArr, j12, (byte) cCharAt);
                        i30++;
                        j12 = 1 + j12;
                    }
                }
                if (i30 != length2) {
                    while (i30 < length2) {
                        char cCharAt5 = charSequence.charAt(i30);
                        if (cCharAt5 < c11 && j12 < j13) {
                            u1.p(bArr, j12, (byte) cCharAt5);
                            j11 = j10;
                            c3 = c11;
                            j12 += j10;
                        } else if (cCharAt5 < c10 && j12 <= j13 - 2) {
                            long j14 = j12 + j10;
                            u1.p(bArr, j12, (byte) ((cCharAt5 >>> 6) | 960));
                            j12 = j14 + j10;
                            u1.p(bArr, j14, (byte) ((cCharAt5 & '?') | 128));
                            j11 = j10;
                            c3 = 128;
                        } else {
                            if ((cCharAt5 >= c7 && 57343 >= cCharAt5) || j12 > j13 - 3) {
                                if (j12 > j13 - 4) {
                                    if (55296 <= cCharAt5 && cCharAt5 <= 57343 && ((i11 = i30 + 1) == length2 || !Character.isSurrogatePair(cCharAt5, charSequence.charAt(i11)))) {
                                        throw new w1(i30, length2);
                                    }
                                    throw new ArrayIndexOutOfBoundsException("Failed writing " + cCharAt5 + " at index " + j12);
                                }
                                int i31 = i30 + 1;
                                if (i31 != length2) {
                                    char cCharAt6 = charSequence.charAt(i31);
                                    if (Character.isSurrogatePair(cCharAt5, cCharAt6)) {
                                        int codePoint6 = Character.toCodePoint(cCharAt5, cCharAt6);
                                        long j15 = j12 + 1;
                                        u1.p(bArr, j12, (byte) ((codePoint6 >>> 18) | 240));
                                        long j16 = j15 + 1;
                                        c3 = 128;
                                        u1.p(bArr, j15, (byte) (((codePoint6 >>> 12) & 63) | 128));
                                        j11 = 1;
                                        long j17 = j16 + 1;
                                        u1.p(bArr, j16, (byte) (((codePoint6 >>> 6) & 63) | 128));
                                        u1.p(bArr, j17, (byte) ((codePoint6 & 63) | 128));
                                        i30 = i31;
                                        j12 = j17 + 1;
                                    } else {
                                        i30 = i31;
                                    }
                                }
                                throw new w1(i30 - 1, length2);
                            }
                            long j18 = j12 + j10;
                            u1.p(bArr, j12, (byte) ((cCharAt5 >>> '\f') | 480));
                            long j19 = j18 + j10;
                            u1.p(bArr, j18, (byte) (((cCharAt5 >>> 6) & 63) | 128));
                            u1.p(bArr, j19, (byte) ((cCharAt5 & '?') | 128));
                            j12 = j19 + 1;
                            c3 = 128;
                            j11 = 1;
                        }
                        i30++;
                        c11 = c3;
                        j10 = j11;
                        j13 = j13;
                        c7 = 55296;
                        c10 = 2048;
                    }
                }
                return (int) j12;
        }
    }

    /* JADX WARN: Code duplicated, block: B:131:0x00c5 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:132:0x00ce A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:133:0x012d A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:134:0x012d A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:135:0x00e1 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:136:0x0105 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:141:0x00cc A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:142:0x0103 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:143:0x00e3 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:70:0x00c8  */
    /* JADX WARN: Code duplicated, block: B:74:0x00d0  */
    /* JADX WARN: Code duplicated, block: B:76:0x00d4  */
    /* JADX WARN: Code duplicated, block: B:80:0x00df A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:83:0x00e8  */
    /* JADX WARN: Code duplicated, block: B:94:0x010a  */
    public final int k(int i6, int i10, byte[] bArr) {
        int i11;
        int i12;
        long j10;
        byte bG;
        byte bG2;
        int i13 = i6;
        switch (this.f1887c) {
            case 0:
                break;
            default:
                if ((i13 | i10 | (bArr.length - i10)) < 0) {
                    throw new ArrayIndexOutOfBoundsException(String.format("Array length=%d, index=%d, limit=%d", Integer.valueOf(bArr.length), Integer.valueOf(i6), Integer.valueOf(i10)));
                }
                long j11 = i13;
                int i14 = (int) (((long) i10) - j11);
                if (i14 < 16) {
                    i11 = 0;
                } else {
                    long j12 = j11;
                    i11 = 0;
                    while (true) {
                        if (i11 < i14) {
                            long j13 = j12 + 1;
                            if (u1.g(bArr, j12) >= 0) {
                                i11++;
                                j12 = j13;
                            }
                        } else {
                            i11 = i14;
                        }
                    }
                }
                int i15 = i14 - i11;
                long j14 = j11 + ((long) i11);
                while (true) {
                    byte bG3 = 0;
                    while (i15 > 0) {
                        long j15 = j14 + 1;
                        bG3 = u1.g(bArr, j14);
                        if (bG3 < 0) {
                            j14 = j15;
                            if (i15 == 0) {
                                return 0;
                            }
                            i12 = i15 - 1;
                            if (bG3 < -32) {
                                if (i12 == 0) {
                                    return bG3;
                                }
                                i15 = i12 - 1;
                                if (bG3 >= -62) {
                                    j10 = j14 + 1;
                                    if (u1.g(bArr, j14) > -65) {
                                    }
                                    j14 = j10;
                                }
                                return -1;
                            }
                            if (bG3 < -16) {
                                if (i12 < 2) {
                                    return l(bArr, bG3, j14, i12);
                                }
                                i15 = i12 - 2;
                                long j16 = j14 + 1;
                                bG2 = u1.g(bArr, j14);
                                if (bG2 > -65 && ((bG3 != -32 || bG2 >= -96) && (bG3 != -19 || bG2 < -96))) {
                                    j14 = j16 + 1;
                                    if (u1.g(bArr, j16) > -65) {
                                    }
                                }
                            } else {
                                if (i12 < 3) {
                                    return l(bArr, bG3, j14, i12);
                                }
                                i15 = i12 - 3;
                                long j17 = j14 + 1;
                                bG = u1.g(bArr, j14);
                                if (bG > -65 && (((bG + 112) + (bG3 << 28)) >> 30) == 0) {
                                    long j18 = j17 + 1;
                                    if (u1.g(bArr, j17) <= -65) {
                                        j10 = j18 + 1;
                                        if (u1.g(bArr, j18) > -65) {
                                        }
                                        j14 = j10;
                                    }
                                }
                            }
                            return -1;
                        }
                        i15--;
                        j14 = j15;
                    }
                    if (i15 == 0) {
                        return 0;
                    }
                    i12 = i15 - 1;
                    if (bG3 < -32) {
                        if (i12 == 0) {
                            return bG3;
                        }
                        i15 = i12 - 1;
                        if (bG3 >= -62) {
                            j10 = j14 + 1;
                            if (u1.g(bArr, j14) > -65) {
                            }
                            j14 = j10;
                        }
                        return -1;
                    }
                    if (bG3 < -16) {
                        if (i12 < 2) {
                            return l(bArr, bG3, j14, i12);
                        }
                        i15 = i12 - 2;
                        long j19 = j14 + 1;
                        bG2 = u1.g(bArr, j14);
                        if (bG2 > -65) {
                        }
                    } else {
                        if (i12 < 3) {
                            return l(bArr, bG3, j14, i12);
                        }
                        i15 = i12 - 3;
                        long j110 = j14 + 1;
                        bG = u1.g(bArr, j14);
                        if (bG > -65) {
                        }
                    }
                    return -1;
                }
                break;
        }
        while (i13 < i10 && bArr[i13] >= 0) {
            i13++;
        }
        if (i13 < i10) {
            while (i13 < i10) {
                int i16 = i13 + 1;
                byte b3 = bArr[i13];
                if (b3 < 0) {
                    if (b3 < -32) {
                        if (i16 >= i10) {
                            return b3;
                        }
                        if (b3 >= -62) {
                            i13 = i16 + 1;
                            if (bArr[i16] > -65) {
                            }
                        }
                        return -1;
                    }
                    if (b3 < -16) {
                        if (i16 >= i10 - 1) {
                            return x1.a(bArr, i16, i10);
                        }
                        int i17 = i16 + 1;
                        byte b10 = bArr[i16];
                        if (b10 <= -65 && ((b3 != -32 || b10 >= -96) && (b3 != -19 || b10 < -96))) {
                            i13 = i17 + 1;
                            if (bArr[i17] > -65) {
                            }
                        }
                    } else {
                        if (i16 >= i10 - 2) {
                            return x1.a(bArr, i16, i10);
                        }
                        int i18 = i16 + 1;
                        byte b11 = bArr[i16];
                        if (b11 <= -65 && (((b11 + 112) + (b3 << 28)) >> 30) == 0) {
                            int i19 = i18 + 1;
                            if (bArr[i18] <= -65) {
                                i16 = i19 + 1;
                                if (bArr[i19] > -65) {
                                }
                            }
                        }
                    }
                    return -1;
                }
                i13 = i16;
            }
        }
        return 0;
    }
}
