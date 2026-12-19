package com.honeyspace.ui.honeypots.widgetlist.presentation;

import android.content.Context;
import android.text.SpannableString;
import android.text.TextPaint;
import android.text.TextUtils;
import android.text.style.ForegroundColorSpan;
import android.text.style.StyleSpan;
import android.util.AttributeSet;
import android.widget.LinearLayout;
import com.sec.android.app.launcher.R;
import dn.n;
import gi.k;
import java.util.Locale;

/* JADX INFO: loaded from: classes2.dex */
public final class ListHeaderLabelContainer extends LinearLayout {
    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ListHeaderLabelContainer(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
    }

    public final SpannableString a(TextPaint textPaint, String str, String str2, boolean z2) {
        int iQ0;
        String strSubstring = str;
        int color = getResources().getColor(R.color.search_text_highlight_color, null);
        SpannableString spannableString = new SpannableString(strSubstring);
        char[] charArray = str2.toCharArray();
        k.l(charArray, "this as java.lang.String).toCharArray()");
        char[] cArrSemGetPrefixCharForSpan = TextUtils.semGetPrefixCharForSpan(textPaint, strSubstring, charArray);
        String str3 = cArrSemGetPrefixCharForSpan != null ? new String(cArrSemGetPrefixCharForSpan) : str2;
        int length = str3.length();
        int i6 = 0;
        do {
            Locale locale = Locale.getDefault();
            k.l(locale, "getDefault()");
            String lowerCase = strSubstring.toLowerCase(locale);
            k.l(lowerCase, "this as java.lang.String).toLowerCase(locale)");
            Locale locale2 = Locale.getDefault();
            k.l(locale2, "getDefault()");
            String lowerCase2 = str3.toLowerCase(locale2);
            k.l(lowerCase2, "this as java.lang.String).toLowerCase(locale)");
            int iQ1 = n.q0(lowerCase, lowerCase2, 0, false, 6);
            if (iQ1 > -1) {
                try {
                    int i10 = iQ1 + i6;
                    int i11 = iQ1 + length + i6;
                    spannableString.setSpan(new ForegroundColorSpan(color), i10, i11, 0);
                    spannableString.setSpan(new StyleSpan(1), i10, i11, 0);
                } catch (IndexOutOfBoundsException unused) {
                    int i12 = iQ1 + i6;
                    if (i12 < spannableString.length()) {
                        spannableString.setSpan(new ForegroundColorSpan(color), i12, spannableString.length(), 0);
                        spannableString.setSpan(new StyleSpan(1), i12, spannableString.length(), 0);
                    }
                }
            }
            Locale locale3 = Locale.getDefault();
            k.l(locale3, "getDefault()");
            String lowerCase3 = strSubstring.toLowerCase(locale3);
            k.l(lowerCase3, "this as java.lang.String).toLowerCase(locale)");
            iQ0 = n.q0(lowerCase3, ",", 0, false, 6);
            if (iQ0 != -1) {
                strSubstring = strSubstring.substring(iQ0 + 1);
                k.l(strSubstring, "this as java.lang.String).substring(startIndex)");
                i6 = i6 + iQ0 + 1;
                char[] charArray2 = str2.toCharArray();
                k.l(charArray2, "this as java.lang.String).toCharArray()");
                char[] cArrSemGetPrefixCharForSpan2 = TextUtils.semGetPrefixCharForSpan(textPaint, strSubstring, charArray2);
                str3 = cArrSemGetPrefixCharForSpan2 != null ? new String(cArrSemGetPrefixCharForSpan2) : str2;
                length = str3.length();
            }
            if (!z2) {
                break;
            }
        } while (iQ0 != -1);
        return spannableString;
    }
}
