package r6;

import android.content.Context;
import android.text.TextPaint;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes.dex */
public final class m {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public float f21308c;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public WeakReference f21310e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public t6.e f21311f;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final TextPaint f21306a = new TextPaint(1);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final m6.a f21307b = new m6.a(1, this);

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f21309d = true;

    public m(l lVar) {
        this.f21310e = new WeakReference(null);
        this.f21310e = new WeakReference(lVar);
    }

    public final float a(String str) {
        if (!this.f21309d) {
            return this.f21308c;
        }
        float fMeasureText = str == null ? 0.0f : this.f21306a.measureText((CharSequence) str, 0, str.length());
        this.f21308c = fMeasureText;
        this.f21309d = false;
        return fMeasureText;
    }

    public final void b(t6.e eVar, Context context) {
        if (this.f21311f != eVar) {
            this.f21311f = eVar;
            if (eVar != null) {
                TextPaint textPaint = this.f21306a;
                m6.a aVar = this.f21307b;
                eVar.f(context, textPaint, aVar);
                l lVar = (l) this.f21310e.get();
                if (lVar != null) {
                    textPaint.drawableState = lVar.getState();
                }
                eVar.e(context, textPaint, aVar);
                this.f21309d = true;
            }
            l lVar2 = (l) this.f21310e.get();
            if (lVar2 != null) {
                lVar2.a();
                lVar2.onStateChange(lVar2.getState());
            }
        }
    }
}
