package z0;

import android.os.Bundle;
import android.text.style.ClickableSpan;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class a extends ClickableSpan {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f26186a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final g f26187b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f26188c;

    public a(int i6, g gVar, int i10) {
        this.f26186a = i6;
        this.f26187b = gVar;
        this.f26188c = i10;
    }

    @Override // android.text.style.ClickableSpan
    public final void onClick(View view) {
        Bundle bundle = new Bundle();
        bundle.putInt("ACCESSIBILITY_CLICKABLE_SPAN_ID", this.f26186a);
        this.f26187b.f26202a.performAction(this.f26188c, bundle);
    }
}
