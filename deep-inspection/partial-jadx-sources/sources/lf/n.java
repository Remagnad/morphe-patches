package lf;

import com.honeyspace.common.Rune;

/* JADX INFO: loaded from: classes2.dex */
public final class n extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ r f16997e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n(r rVar) {
        super(0);
        this.f16997e = rVar;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        return Integer.valueOf((!Rune.Companion.getSUPPORT_CHINA_MODEL() && this.f16997e.o() == 1) ? 0 : -1);
    }
}
