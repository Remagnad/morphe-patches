package androidx.emoji2.text;

import android.os.Bundle;
import android.text.Spannable;
import android.text.SpannableString;
import android.text.Spanned;
import android.view.inputmethod.EditorInfo;
import w8.h0;

/* JADX INFO: loaded from: classes.dex */
public final class e extends j4.c {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public volatile q f1963i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public volatile h0 f1964j;

    public e(j jVar) {
        super(15, jVar);
    }

    public final CharSequence E(CharSequence charSequence, int i6, int i10, boolean z2) {
        x xVar;
        int iCharCount;
        w[] wVarArr;
        q qVar = this.f1963i;
        qVar.getClass();
        boolean z3 = charSequence instanceof v;
        if (z3) {
            ((v) charSequence).a();
        }
        if (!z3) {
            try {
                xVar = charSequence instanceof Spannable ? new x((Spannable) charSequence) : (!(charSequence instanceof Spanned) || ((Spanned) charSequence).nextSpanTransition(i6 + (-1), i10 + 1, w.class) > i10) ? null : new x(charSequence);
            } finally {
                if (z3) {
                    ((v) charSequence).b();
                }
            }
        }
        boolean z9 = false;
        if (xVar != null && (wVarArr = (w[]) xVar.getSpans(i6, i10, w.class)) != null && wVarArr.length > 0) {
            for (w wVar : wVarArr) {
                int spanStart = xVar.getSpanStart(wVar);
                int spanEnd = xVar.getSpanEnd(wVar);
                if (spanStart != i10) {
                    xVar.removeSpan(wVar);
                }
                i6 = Math.min(spanStart, i6);
                i10 = Math.max(spanEnd, i10);
            }
        }
        if (i6 != i10 && i6 < charSequence.length()) {
            p pVar = new p((t) qVar.f1996b.f24862c);
            int iCodePointAt = Character.codePointAt(charSequence, i6);
            int i11 = 0;
            loop1: while (true) {
                int iCodePointAt2 = iCodePointAt;
                iCharCount = i6;
                while (true) {
                    if (i6 >= i10 || i11 >= Integer.MAX_VALUE) {
                        break loop1;
                    }
                    int iA = pVar.a(iCodePointAt2);
                    if (iA == 1) {
                        iCharCount += Character.charCount(Character.codePointAt(charSequence, iCharCount));
                        if (iCharCount < i10) {
                            iCodePointAt2 = Character.codePointAt(charSequence, iCharCount);
                        }
                        i6 = iCharCount;
                    } else if (iA == 2) {
                        i6 += Character.charCount(iCodePointAt2);
                        if (i6 < i10) {
                            iCodePointAt2 = Character.codePointAt(charSequence, i6);
                        }
                    } else if (iA != 3) {
                    }
                }
                if (z2 || !qVar.b(charSequence, iCharCount, i6, pVar.f1992d.f2010b)) {
                    if (xVar == null) {
                        xVar = new x((Spannable) new SpannableString(charSequence));
                    }
                    o oVar = pVar.f1992d.f2010b;
                    qVar.f1995a.getClass();
                    xVar.setSpan(new w(oVar), iCharCount, i6, 33);
                    i11++;
                }
                iCodePointAt = iCodePointAt2;
            }
            if (pVar.f1989a == 2 && pVar.f1991c.f2010b != null && (pVar.f1994f > 1 || pVar.c())) {
                z9 = true;
            }
            if (z9 && i11 < Integer.MAX_VALUE && (z2 || !qVar.b(charSequence, iCharCount, i6, pVar.f1991c.f2010b))) {
                if (xVar == null) {
                    xVar = new x(charSequence);
                }
                o oVar2 = pVar.f1991c.f2010b;
                qVar.f1995a.getClass();
                xVar.setSpan(new w(oVar2), iCharCount, i6, 33);
            }
            if (xVar != null) {
                return xVar.f2019h;
            }
            if (!z3) {
                return charSequence;
            }
        } else if (!z3) {
            return charSequence;
        }
        return charSequence;
    }

    public final void F(EditorInfo editorInfo) {
        Bundle bundle = editorInfo.extras;
        k1.b bVar = (k1.b) this.f1964j.f24860a;
        int iA = bVar.a(4);
        bundle.putInt("android.support.text.emoji.emojiCompat_metadataVersion", iA != 0 ? bVar.f16022b.getInt(iA + bVar.f16021a) : 0);
        Bundle bundle2 = editorInfo.extras;
        ((j) this.f14778h).getClass();
        bundle2.putBoolean("android.support.text.emoji.emojiCompat_replaceAll", false);
    }
}
