package com.samsung.app.honeyspace.edge.cocktailsettings.search;

import android.content.Context;
import android.graphics.Canvas;
import android.text.SpannableString;
import android.text.TextUtils;
import android.text.style.ForegroundColorSpan;
import android.util.AttributeSet;
import android.widget.TextView;
import com.sec.android.app.launcher.R;
import gi.k;
import java.util.StringTokenizer;

/* JADX INFO: loaded from: classes2.dex */
public class ContrastTextView extends TextView {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public String f7946e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f7947h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f7948i;

    public ContrastTextView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f7948i = true;
        this.f7947h = getResources().getColor(R.color.settings_edit_btn_color, null);
    }

    @Override // android.widget.TextView, android.view.View
    public final void onDraw(Canvas canvas) {
        CharSequence text;
        if (((!this.f7948i || this.f7947h == 0 || TextUtils.isEmpty(this.f7946e)) ? false : true) && (text = getText()) != null) {
            SpannableString spannableString = new SpannableString(text);
            for (ForegroundColorSpan foregroundColorSpan : (ForegroundColorSpan[]) spannableString.getSpans(0, spannableString.length(), ForegroundColorSpan.class)) {
                spannableString.removeSpan(foregroundColorSpan);
            }
            if (!TextUtils.isEmpty(this.f7946e) && !TextUtils.isEmpty(getText()) && this.f7947h != 0) {
                SpannableString spannableString2 = new SpannableString(getText());
                StringTokenizer stringTokenizer = new StringTokenizer(this.f7946e.toString(), " ");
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
                        int iB = string.length() == lowerCase.length() ? k.B(lowerCase, strNextToken.toLowerCase()) : string.indexOf(strNextToken);
                        int length = strNextToken.length() + iB;
                        if (iB < 0) {
                            break;
                        }
                        int i10 = iB + i6;
                        i6 += length;
                        spannableString2.setSpan(new ForegroundColorSpan(this.f7947h), i10, i6, 33);
                        string = string.substring(length);
                        if (string.toLowerCase().indexOf(strNextToken.toLowerCase()) == -1) {
                            break;
                        }
                    } while (i6 < 200);
                }
                setText(spannableString2);
            }
        }
        super.onDraw(canvas);
        this.f7948i = false;
    }

    public void setContrastColor(int i6) {
        this.f7947h = i6;
        this.f7948i = true;
        invalidate();
    }

    public void setContrastWord(String str) {
        this.f7946e = str;
        setText(getText());
        this.f7948i = true;
        invalidate();
    }
}
