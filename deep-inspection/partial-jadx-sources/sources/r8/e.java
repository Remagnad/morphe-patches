package r8;

import android.content.res.Resources;
import com.honeyspace.sdk.BackgroundManager;
import com.honeyspace.sdk.HoneyBackground;
import com.honeyspace.sdk.HoneyScreen;

/* JADX INFO: loaded from: classes.dex */
public final class e extends kotlin.jvm.internal.k implements um.f {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ n f21342e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ HoneyScreen f21343h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(n nVar, HoneyScreen honeyScreen) {
        super(3);
        this.f21342e = nVar;
        this.f21343h = honeyScreen;
    }

    @Override // um.f
    public final Object invoke(Object obj, Object obj2, Object obj3) {
        Resources resources = (Resources) obj;
        HoneyBackground honeyBackground = (HoneyBackground) obj2;
        float fFloatValue = ((Number) obj3).floatValue();
        gi.k.m(resources, "res");
        gi.k.m(honeyBackground, "honeyBackground");
        BackgroundManager.DefaultImpls.setProgress$default(this.f21342e.b(), resources, honeyBackground, fFloatValue, this.f21343h.getContextHash(), false, 16, null);
        return mm.n.f17980a;
    }
}
