package u4;

import com.honeyspace.common.utils.whitebg.WhiteBgColorChanger;
import com.honeyspace.ui.common.QuickOptionUtilImpl;
import com.honeyspace.ui.common.accessibility.HoneyAccessibilityDelegate;
import java.util.function.Consumer;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class p0 implements Consumer {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f23647a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ um.c f23648b;

    public /* synthetic */ p0(int i6, um.c cVar) {
        this.f23647a = i6;
        this.f23648b = cVar;
    }

    @Override // java.util.function.Consumer
    public final void accept(Object obj) {
        int i6 = this.f23647a;
        um.c cVar = this.f23648b;
        switch (i6) {
            case 0:
                gi.k.m(cVar, "$tmp0");
                cVar.invoke(obj);
                break;
            case 1:
                WhiteBgColorChanger.removeColorFlag$lambda$1(cVar, obj);
                break;
            case 2:
                WhiteBgColorChanger.addColorFlag$lambda$0(cVar, obj);
                break;
            case 3:
                QuickOptionUtilImpl.closeComplete$lambda$2(cVar, obj);
                break;
            default:
                HoneyAccessibilityDelegate.addCustomActions$lambda$2(cVar, obj);
                break;
        }
    }
}
