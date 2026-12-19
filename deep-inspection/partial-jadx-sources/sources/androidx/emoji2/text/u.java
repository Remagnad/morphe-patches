package androidx.emoji2.text;

import android.text.Editable;
import android.text.SpanWatcher;
import android.text.Spannable;
import android.text.TextWatcher;
import java.util.concurrent.atomic.AtomicInteger;

/* JADX INFO: loaded from: classes.dex */
public final class u implements TextWatcher, SpanWatcher {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Object f2011e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final AtomicInteger f2012h = new AtomicInteger(0);

    public u(Object obj) {
        this.f2011e = obj;
    }

    @Override // android.text.TextWatcher
    public final void afterTextChanged(Editable editable) {
        ((TextWatcher) this.f2011e).afterTextChanged(editable);
    }

    @Override // android.text.TextWatcher
    public final void beforeTextChanged(CharSequence charSequence, int i6, int i10, int i11) {
        ((TextWatcher) this.f2011e).beforeTextChanged(charSequence, i6, i10, i11);
    }

    @Override // android.text.SpanWatcher
    public final void onSpanAdded(Spannable spannable, Object obj, int i6, int i10) {
        if (this.f2012h.get() <= 0 || !(obj instanceof w)) {
            ((SpanWatcher) this.f2011e).onSpanAdded(spannable, obj, i6, i10);
        }
    }

    @Override // android.text.SpanWatcher
    public final void onSpanChanged(Spannable spannable, Object obj, int i6, int i10, int i11, int i12) {
        if (this.f2012h.get() <= 0 || !(obj instanceof w)) {
            ((SpanWatcher) this.f2011e).onSpanChanged(spannable, obj, i6, i10, i11, i12);
        }
    }

    @Override // android.text.SpanWatcher
    public final void onSpanRemoved(Spannable spannable, Object obj, int i6, int i10) {
        if (this.f2012h.get() <= 0 || !(obj instanceof w)) {
            ((SpanWatcher) this.f2011e).onSpanRemoved(spannable, obj, i6, i10);
        }
    }

    @Override // android.text.TextWatcher
    public final void onTextChanged(CharSequence charSequence, int i6, int i10, int i11) {
        ((TextWatcher) this.f2011e).onTextChanged(charSequence, i6, i10, i11);
    }
}
