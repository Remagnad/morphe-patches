package dn;

import androidx.appcompat.widget.b3;
import java.util.NoSuchElementException;

/* JADX INFO: loaded from: classes2.dex */
public abstract class o extends n {
    public static final CharSequence N0(StringBuilder sb2) {
        int length = sb2.length() - 1;
        if (length < 0) {
            length = 0;
        }
        if (!(length >= 0)) {
            throw new IllegalArgumentException(b3.d("Requested character count ", length, " is less than zero.").toString());
        }
        int length2 = sb2.length();
        if (length > length2) {
            length = length2;
        }
        return sb2.subSequence(0, length);
    }

    public static final char O0(CharSequence charSequence) {
        gi.k.m(charSequence, "<this>");
        if (charSequence.length() == 0) {
            throw new NoSuchElementException("Char sequence is empty.");
        }
        return charSequence.charAt(n.n0(charSequence));
    }

    public static final char P0(String str) {
        gi.k.m(str, "<this>");
        int length = str.length();
        if (length == 0) {
            throw new NoSuchElementException("Char sequence is empty.");
        }
        if (length == 1) {
            return str.charAt(0);
        }
        throw new IllegalArgumentException("Char sequence has more than one element.");
    }

    public static final String Q0(int i6, String str) {
        gi.k.m(str, "<this>");
        if (!(i6 >= 0)) {
            throw new IllegalArgumentException(b3.d("Requested character count ", i6, " is less than zero.").toString());
        }
        int length = str.length();
        if (i6 > length) {
            i6 = length;
        }
        String strSubstring = str.substring(0, i6);
        gi.k.l(strSubstring, "this as java.lang.String…ing(startIndex, endIndex)");
        return strSubstring;
    }
}
