package l8;

import com.honeyspace.sdk.HoneyActionController;
import g1.r;
import gi.k;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes.dex */
public final class a implements HoneyActionController {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public um.f f16743a = q.b.f20438h;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public um.e f16744b = r.f11523i;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public um.f f16745c = q.b.f20439i;

    @Inject
    public a() {
    }

    @Override // com.honeyspace.sdk.HoneyActionController
    public final um.f getStartActivity() {
        return this.f16743a;
    }

    @Override // com.honeyspace.sdk.HoneyActionController
    public final um.f getStartPairActivity() {
        return this.f16745c;
    }

    @Override // com.honeyspace.sdk.HoneyActionController
    public final um.e getStartShellTransition() {
        return this.f16744b;
    }

    @Override // com.honeyspace.sdk.HoneyActionController
    public final void setStartActivity(um.f fVar) {
        k.m(fVar, "<set-?>");
        this.f16743a = fVar;
    }

    @Override // com.honeyspace.sdk.HoneyActionController
    public final void setStartPairActivity(um.f fVar) {
        k.m(fVar, "<set-?>");
        this.f16745c = fVar;
    }

    @Override // com.honeyspace.sdk.HoneyActionController
    public final void setStartShellTransition(um.e eVar) {
        k.m(eVar, "<set-?>");
        this.f16744b = eVar;
    }
}
