package androidx.datastore.preferences.protobuf;

import java.nio.charset.Charset;

/* JADX INFO: loaded from: classes.dex */
public final class m0 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final k0 f1822b = new k0();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final s0 f1823a;

    public m0() {
        s0 s0Var;
        s0[] s0VarArr = new s0[2];
        s0VarArr[0] = v.f1883a;
        try {
            s0Var = (s0) Class.forName("androidx.datastore.preferences.protobuf.DescriptorMessageInfoFactory").getDeclaredMethod("getInstance", new Class[0]).invoke(null, new Object[0]);
        } catch (Exception unused) {
            s0Var = f1822b;
        }
        s0VarArr[1] = s0Var;
        l0 l0Var = new l0(s0VarArr);
        Charset charset = b0.f1730a;
        this.f1823a = l0Var;
    }
}
