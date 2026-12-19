package lf;

import com.honeyspace.common.Rune;

/* JADX INFO: loaded from: classes2.dex */
public final class p extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ r f16999e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public p(r rVar) {
        super(0);
        this.f16999e = rVar;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        return Integer.valueOf((!Rune.Companion.getSUPPORT_CHINA_MODEL() && this.f16999e.o() == 0) ? 0 : -1);
    }
}
