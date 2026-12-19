package kn;

import com.android.systemui.flags.FlagManager;
import java.util.Collections;
import java.util.List;
import kotlin.jvm.internal.a0;
import kotlin.jvm.internal.c0;

/* JADX INFO: loaded from: classes2.dex */
public final class e implements hn.g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ hn.g f16575a;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final e f16574c = new e();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final String f16573b = "kotlinx.serialization.json.JsonArray";

    public e() {
        int i6 = bn.r.f3909c;
        bn.r rVar = new bn.r(1, a0.c(j.class));
        kotlin.jvm.internal.e eVarA = a0.a(List.class);
        List listSingletonList = Collections.singletonList(rVar);
        a0.f16605a.getClass();
        this.f16575a = uh.a.Y(mn.b.f17987a, new c0(eVarA, listSingletonList)).getDescriptor();
    }

    @Override // hn.g
    public final String a() {
        return f16573b;
    }

    @Override // hn.g
    public final boolean c() {
        return this.f16575a.c();
    }

    @Override // hn.g
    public final int d(String str) {
        gi.k.m(str, FlagManager.EXTRA_NAME);
        return this.f16575a.d(str);
    }

    @Override // hn.g
    public final hn.k e() {
        return this.f16575a.e();
    }

    @Override // hn.g
    public final int f() {
        return this.f16575a.f();
    }

    @Override // hn.g
    public final String g(int i6) {
        return this.f16575a.g(i6);
    }

    @Override // hn.g
    public final hn.g h(int i6) {
        return this.f16575a.h(i6);
    }
}
