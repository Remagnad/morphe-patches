package com.honeyspace.search.ui.honeypot.presentation.content;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.text.SpannableString;
import android.text.TextPaint;
import android.text.TextUtils;
import android.text.style.ForegroundColorSpan;
import android.text.style.StyleSpan;
import android.util.AttributeSet;
import android.widget.TextView;
import b9.c;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.ui.common.iconview.LanguagePatternUtils;
import dn.n;
import gi.k;
import hi.a;
import java.util.Locale;
import java.util.StringTokenizer;

/* JADX INFO: loaded from: classes.dex */
public class ContrastTextView extends TextView implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f6334e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f6335h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public String f6336i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f6337j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f6338k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ContrastTextView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, 0);
        k.m(context, "context");
        this.f6334e = "ContrastTextView";
        this.f6335h = 200;
        this.f6336i = "";
        this.f6337j = true;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, c.f3645a);
        k.l(typedArrayObtainStyledAttributes, "context.obtainStyledAttr…yleable.ContrastTextView)");
        this.f6338k = typedArrayObtainStyledAttributes.getColor(0, 0);
        typedArrayObtainStyledAttributes.recycle();
    }

    public final String getContrastWord() {
        return this.f6336i;
    }

    @Override // android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.f6334e;
    }

    @Override // android.widget.TextView, android.view.View
    public final void onDraw(Canvas canvas) {
        CharSequence text;
        int iQ0;
        k.m(canvas, "canvas");
        if (((!this.f6337j || this.f6338k == 0 || TextUtils.isEmpty(this.f6336i)) ? false : true) && (text = getText()) != null) {
            SpannableString spannableString = new SpannableString(text);
            Object[] spans = spannableString.getSpans(0, spannableString.length(), ForegroundColorSpan.class);
            k.l(spans, "spannable.getSpans(0, sp…undColorSpan::class.java)");
            for (ForegroundColorSpan foregroundColorSpan : (ForegroundColorSpan[]) spans) {
                spannableString.removeSpan(foregroundColorSpan);
            }
            Context context = getContext();
            k.l(context, "this.context");
            String language = context.getResources().getConfiguration().getLocales().get(0).getLanguage();
            k.l(language, "context.resources.config…n.locales.get(0).language");
            if ((n.F0(language, "ar") || n.F0(language, "as") || n.F0(language, "bn")) ? false : true) {
                String string = text.toString();
                String str = this.f6336i;
                if (!TextUtils.isEmpty(string) && !TextUtils.isEmpty(str) && this.f6338k != 0) {
                    String strY0 = n.y0(string, "\ufeff", "");
                    SpannableString spannableString2 = new SpannableString(strY0);
                    StringTokenizer stringTokenizer = new StringTokenizer(str, " ");
                    while (stringTokenizer.hasMoreTokens()) {
                        String strNextToken = stringTokenizer.nextToken();
                        k.l(strNextToken, "stringTokenizer.nextToken()");
                        String strSubstring = strY0;
                        int i6 = 0;
                        do {
                            TextPaint paint = getPaint();
                            k.l(paint, "paint");
                            char[] charArray = strNextToken.toCharArray();
                            k.l(charArray, "this as java.lang.String).toCharArray()");
                            char[] cArrK0 = a.K0(paint, strSubstring, charArray);
                            if (cArrK0 != null) {
                                strNextToken = new String(cArrK0);
                            }
                            Locale locale = Locale.ROOT;
                            String lowerCase = strSubstring.toLowerCase(locale);
                            k.l(lowerCase, "this as java.lang.String).toLowerCase(Locale.ROOT)");
                            if (strSubstring.length() == lowerCase.length()) {
                                LanguagePatternUtils languagePatternUtils = LanguagePatternUtils.INSTANCE;
                                String lowerCase2 = strNextToken.toLowerCase(locale);
                                k.l(lowerCase2, "this as java.lang.String).toLowerCase(Locale.ROOT)");
                                iQ0 = languagePatternUtils.getMatchedStringOffset(lowerCase, lowerCase2);
                            } else {
                                iQ0 = n.q0(strSubstring, strNextToken, 0, false, 6);
                            }
                            int length = strNextToken.length() + iQ0;
                            if (iQ0 < 0) {
                                break;
                            }
                            int i10 = iQ0 + i6;
                            i6 += length;
                            spannableString2.setSpan(new ForegroundColorSpan(this.f6338k), i10, i6, 33);
                            spannableString2.setSpan(new StyleSpan(1), i10, i6, 33);
                            strSubstring = strSubstring.substring(length);
                            k.l(strSubstring, "this as java.lang.String).substring(startIndex)");
                            if (!n.h0(strSubstring, strNextToken, true)) {
                                break;
                            }
                        } while (i6 < this.f6335h);
                    }
                    setText(spannableString2);
                }
            }
        }
        super.onDraw(canvas);
        this.f6337j = false;
    }

    public final void setContrastColor(int i6) {
        this.f6338k = i6;
        this.f6337j = true;
        invalidate();
    }

    public final void setContrastWord(String str) {
        k.m(str, "word");
        this.f6336i = str;
        this.f6337j = true;
        invalidate();
    }
}
