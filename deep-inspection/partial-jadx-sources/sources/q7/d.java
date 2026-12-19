package q7;

import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class d extends i {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ e f20710j;

    public d(e eVar) {
        this.f20710j = eVar;
    }

    @Override // java.util.Collection, java.lang.Iterable
    public final Iterator iterator() {
        o0 o0VarC = this.f20710j.c();
        return new a0(o0VarC, ((b) ((i) o0VarC).entrySet()).iterator());
    }
}
