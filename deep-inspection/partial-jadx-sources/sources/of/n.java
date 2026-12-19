package of;

import androidx.databinding.DataBindingUtil;
import com.honeyspace.ui.honeypots.workspace.presentation.MinusOneEditPage;

/* JADX INFO: loaded from: classes2.dex */
public final class n extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f19181e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ MinusOneEditPage f19182h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ n(MinusOneEditPage minusOneEditPage, int i6) {
        super(0);
        this.f19181e = i6;
        this.f19182h = minusOneEditPage;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        int i6 = this.f19181e;
        MinusOneEditPage minusOneEditPage = this.f19182h;
        switch (i6) {
            case 0:
                return (kf.c) DataBindingUtil.findBinding(minusOneEditPage);
            case 1:
                kf.c binding = minusOneEditPage.getBinding();
                if (binding != null) {
                    return binding.f16479j;
                }
                return null;
            default:
                kf.c binding2 = minusOneEditPage.getBinding();
                if (binding2 != null) {
                    return binding2.f16478i;
                }
                return null;
        }
    }
}
