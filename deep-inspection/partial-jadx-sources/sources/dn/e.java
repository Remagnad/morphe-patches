package dn;

import java.util.List;
import java.util.regex.Matcher;

/* JADX INFO: loaded from: classes2.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Matcher f9112a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public d f9113b;

    public e(Matcher matcher, CharSequence charSequence) {
        gi.k.m(charSequence, "input");
        this.f9112a = matcher;
    }

    public final List a() {
        if (this.f9113b == null) {
            this.f9113b = new d(this);
        }
        d dVar = this.f9113b;
        gi.k.j(dVar);
        return dVar;
    }
}
