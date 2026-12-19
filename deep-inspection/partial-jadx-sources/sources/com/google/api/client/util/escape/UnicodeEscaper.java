package com.google.api.client.util.escape;

/* JADX INFO: loaded from: classes.dex */
public abstract class UnicodeEscaper extends Escaper {
    private static final int DEST_PAD = 32;

    public static int codePointAt(CharSequence charSequence, int i6, int i10) {
        if (i6 >= i10) {
            throw new IndexOutOfBoundsException("Index exceeds specified range");
        }
        int i11 = i6 + 1;
        char cCharAt = charSequence.charAt(i6);
        if (cCharAt < 55296 || cCharAt > 57343) {
            return cCharAt;
        }
        if (cCharAt > 56319) {
            StringBuilder sb2 = new StringBuilder("Unexpected low surrogate character '");
            sb2.append(cCharAt);
            sb2.append("' with value ");
            sb2.append((int) cCharAt);
            sb2.append(" at index ");
            sb2.append(i11 - 1);
            throw new IllegalArgumentException(sb2.toString());
        }
        if (i11 == i10) {
            return -cCharAt;
        }
        char cCharAt2 = charSequence.charAt(i11);
        if (Character.isLowSurrogate(cCharAt2)) {
            return Character.toCodePoint(cCharAt, cCharAt2);
        }
        throw new IllegalArgumentException("Expected low surrogate but got char '" + cCharAt2 + "' with value " + ((int) cCharAt2) + " at index " + i11);
    }

    private static char[] growBuffer(char[] cArr, int i6, int i10) {
        char[] cArr2 = new char[i10];
        if (i6 > 0) {
            System.arraycopy(cArr, 0, cArr2, 0, i6);
        }
        return cArr2;
    }

    @Override // com.google.api.client.util.escape.Escaper
    public abstract String escape(String str);

    public abstract char[] escape(int i6);

    public final String escapeSlow(String str, int i6) {
        int length = str.length();
        char[] cArrCharBufferFromThreadLocal = Platform.charBufferFromThreadLocal();
        int i10 = 0;
        int length2 = 0;
        while (i6 < length) {
            int iCodePointAt = codePointAt(str, i6, length);
            if (iCodePointAt < 0) {
                throw new IllegalArgumentException("Trailing high surrogate at end of input");
            }
            char[] cArrEscape = escape(iCodePointAt);
            int i11 = (Character.isSupplementaryCodePoint(iCodePointAt) ? 2 : 1) + i6;
            if (cArrEscape != null) {
                int i12 = i6 - i10;
                int i13 = length2 + i12;
                int length3 = cArrEscape.length + i13;
                if (cArrCharBufferFromThreadLocal.length < length3) {
                    cArrCharBufferFromThreadLocal = growBuffer(cArrCharBufferFromThreadLocal, length2, ((length3 + length) - i6) + 32);
                }
                if (i12 > 0) {
                    str.getChars(i10, i6, cArrCharBufferFromThreadLocal, length2);
                    length2 = i13;
                }
                if (cArrEscape.length > 0) {
                    System.arraycopy(cArrEscape, 0, cArrCharBufferFromThreadLocal, length2, cArrEscape.length);
                    length2 += cArrEscape.length;
                }
                i10 = i11;
            }
            i6 = nextEscapeIndex(str, i11, length);
        }
        int i14 = length - i10;
        if (i14 > 0) {
            int i15 = i14 + length2;
            if (cArrCharBufferFromThreadLocal.length < i15) {
                cArrCharBufferFromThreadLocal = growBuffer(cArrCharBufferFromThreadLocal, length2, i15);
            }
            str.getChars(i10, length, cArrCharBufferFromThreadLocal, length2);
            length2 = i15;
        }
        return new String(cArrCharBufferFromThreadLocal, 0, length2);
    }

    public abstract int nextEscapeIndex(CharSequence charSequence, int i6, int i10);
}
