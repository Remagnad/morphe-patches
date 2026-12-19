package pf;

import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyState;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public final class b0 extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Map f20022e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b0(HashMap map) {
        super(1);
        this.f20022e = map;
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        gi.k.m((HoneyState) obj, "it");
        return (Integer) nm.u.s0(this.f20022e, HomeScreen.Edit.INSTANCE);
    }
}
