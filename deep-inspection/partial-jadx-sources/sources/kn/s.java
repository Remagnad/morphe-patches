package kn;

import com.android.systemui.flags.FlagManager;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import kotlin.jvm.internal.a0;
import kotlin.jvm.internal.c0;

/* JADX INFO: loaded from: classes2.dex */
public final class s implements hn.g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ hn.g f16600a;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final s f16599c = new s();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final String f16598b = "kotlinx.serialization.json.JsonObject";

    public s() {
        int i6 = bn.r.f3909c;
        bn.r rVar = new bn.r(1, a0.c(String.class));
        bn.r rVar2 = new bn.r(1, a0.c(j.class));
        kotlin.jvm.internal.e eVarA = a0.a(HashMap.class);
        List listAsList = Arrays.asList(rVar, rVar2);
        a0.f16605a.getClass();
        this.f16600a = uh.a.Y(mn.b.f17987a, new c0(eVarA, listAsList)).getDescriptor();
    }

    @Override // hn.g
    public final String a() {
        return f16598b;
    }

    @Override // hn.g
    public final boolean c() {
        return this.f16600a.c();
    }

    @Override // hn.g
    public final int d(String str) {
        gi.k.m(str, FlagManager.EXTRA_NAME);
        return this.f16600a.d(str);
    }

    @Override // hn.g
    public final hn.k e() {
        return this.f16600a.e();
    }

    @Override // hn.g
    public final int f() {
        return this.f16600a.f();
    }

    @Override // hn.g
    public final String g(int i6) {
        return this.f16600a.g(i6);
    }

    @Override // hn.g
    public final hn.g h(int i6) {
        return this.f16600a.h(i6);
    }
}
