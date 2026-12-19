package dn;

import java.util.Iterator;

/* JADX INFO: loaded from: classes2.dex */
public final class c implements cn.j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final CharSequence f9107a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f9108b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f9109c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final um.e f9110d;

    public c(CharSequence charSequence, int i6, int i10, m mVar) {
        gi.k.m(charSequence, "input");
        this.f9107a = charSequence;
        this.f9108b = i6;
        this.f9109c = i10;
        this.f9110d = mVar;
    }

    @Override // cn.j
    public final Iterator iterator() {
        return new b(this);
    }
}
