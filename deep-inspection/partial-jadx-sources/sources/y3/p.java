package y3;

import com.honeyspace.common.log.SALogging;

/* JADX INFO: loaded from: classes.dex */
public final class p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public s f25944a = s.f25954d;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public q f25945b = q.f25946b;

    public final t a() {
        return new t(this.f25944a, this.f25945b);
    }

    public final void b(q qVar) {
        this.f25945b = qVar;
    }

    public final void c(s sVar) {
        gi.k.m(sVar, SALogging.Constants.Detail.KEY_TYPE);
        this.f25944a = sVar;
    }
}
