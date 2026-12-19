package androidx.emoji2.text;

import android.text.Editable;
import android.text.Selection;
import android.text.TextPaint;
import android.view.KeyEvent;
import w8.h0;

/* JADX INFO: loaded from: classes.dex */
public final class q {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final w6.e f1995a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final h0 f1996b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final g f1997c;

    public q(h0 h0Var, w6.e eVar, c cVar) {
        this.f1995a = eVar;
        this.f1996b = h0Var;
        this.f1997c = cVar;
    }

    public static boolean a(Editable editable, KeyEvent keyEvent, boolean z2) {
        w[] wVarArr;
        if (!KeyEvent.metaStateHasNoModifiers(keyEvent.getMetaState())) {
            return false;
        }
        int selectionStart = Selection.getSelectionStart(editable);
        int selectionEnd = Selection.getSelectionEnd(editable);
        if (!(selectionStart == -1 || selectionEnd == -1 || selectionStart != selectionEnd) && (wVarArr = (w[]) editable.getSpans(selectionStart, selectionEnd, w.class)) != null && wVarArr.length > 0) {
            for (w wVar : wVarArr) {
                int spanStart = editable.getSpanStart(wVar);
                int spanEnd = editable.getSpanEnd(wVar);
                if ((z2 && spanStart == selectionStart) || ((!z2 && spanEnd == selectionStart) || (selectionStart > spanStart && selectionStart < spanEnd))) {
                    editable.delete(spanStart, spanEnd);
                    return true;
                }
            }
        }
        return false;
    }

    public final boolean b(CharSequence charSequence, int i6, int i10, o oVar) {
        if (oVar.f1988c == 0) {
            g gVar = this.f1997c;
            k1.a aVarC = oVar.c();
            int iA = aVarC.a(8);
            if (iA != 0) {
                aVarC.f16022b.getShort(iA + aVarC.f16021a);
            }
            c cVar = (c) gVar;
            cVar.getClass();
            ThreadLocal threadLocal = c.f1960b;
            if (threadLocal.get() == null) {
                threadLocal.set(new StringBuilder());
            }
            StringBuilder sb2 = (StringBuilder) threadLocal.get();
            sb2.setLength(0);
            while (i6 < i10) {
                sb2.append(charSequence.charAt(i6));
                i6++;
            }
            TextPaint textPaint = cVar.f1961a;
            String string = sb2.toString();
            int i11 = r0.e.f21085a;
            oVar.f1988c = r0.d.a(textPaint, string) ? 2 : 1;
        }
        return oVar.f1988c == 2;
    }
}
