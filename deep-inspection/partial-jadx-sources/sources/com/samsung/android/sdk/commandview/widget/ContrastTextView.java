package com.samsung.android.sdk.commandview.widget;

import android.content.Context;
import android.content.res.TypedArray;
import android.text.SpannableStringBuilder;
import android.text.TextUtils;
import android.text.style.ForegroundColorSpan;
import android.text.style.StyleSpan;
import android.util.AttributeSet;
import androidx.appcompat.widget.AppCompatTextView;
import java.util.Locale;
import java.util.StringTokenizer;
import vh.f;

/* JADX INFO: loaded from: classes2.dex */
public class ContrastTextView extends AppCompatTextView {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public String f7667e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f7668h;

    public ContrastTextView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, f.f24571a);
        this.f7668h = typedArrayObtainStyledAttributes.getColor(0, 0);
        typedArrayObtainStyledAttributes.recycle();
    }

    public void setContrastWord(String str) {
        this.f7667e = str;
        if (Locale.getDefault().getLanguage().startsWith("ar") || TextUtils.isEmpty(this.f7667e) || TextUtils.isEmpty(getText()) || this.f7668h == 0) {
            return;
        }
        SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder(getText());
        StringTokenizer stringTokenizer = new StringTokenizer(this.f7667e.toString(), " ");
        while (stringTokenizer.hasMoreTokens()) {
            String strNextToken = stringTokenizer.nextToken();
            String string = getText().toString();
            int i6 = 0;
            do {
                char[] cArrSemGetPrefixCharForSpan = TextUtils.semGetPrefixCharForSpan(getPaint(), string, strNextToken.toCharArray());
                if (cArrSemGetPrefixCharForSpan != null) {
                    strNextToken = new String(cArrSemGetPrefixCharForSpan);
                }
                String lowerCase = string.toLowerCase();
                int iIndexOf = string.length() == lowerCase.length() ? lowerCase.indexOf(strNextToken.toLowerCase()) : string.indexOf(strNextToken);
                int length = strNextToken.length() + iIndexOf;
                if (iIndexOf >= 0) {
                    int i10 = iIndexOf + i6;
                    i6 += length;
                    spannableStringBuilder.setSpan(new ForegroundColorSpan(this.f7668h), i10, i6, 33);
                    spannableStringBuilder.setSpan(new StyleSpan(1), i10, i6, 33);
                    string = string.substring(length);
                    if (string.toLowerCase().indexOf(strNextToken.toLowerCase()) == -1) {
                        break;
                    }
                } else {
                    break;
                }
            } while (i6 < 200);
        }
        setText(spannableStringBuilder);
    }
}
