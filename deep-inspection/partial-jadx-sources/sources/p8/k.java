package p8;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.performance.PerformancePolicy;
import java.util.function.Consumer;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class k implements Consumer {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f19804a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ m f19805b;

    public /* synthetic */ k(m mVar, int i6) {
        this.f19804a = i6;
        this.f19805b = mVar;
    }

    @Override // java.util.function.Consumer
    public final void accept(Object obj) {
        int i6 = this.f19804a;
        m mVar = this.f19805b;
        switch (i6) {
            case 0:
                Boolean bool = (Boolean) obj;
                gi.k.m(mVar, "this$0");
                LogTagBuildersKt.info(mVar, "labelHideConsumer  " + bool);
                gi.k.l(bool, PerformancePolicy.ENABLED);
                mVar.f19817k = bool.booleanValue();
                mVar.a();
                break;
            case 1:
                Float f10 = (Float) obj;
                gi.k.m(mVar, "this$0");
                LogTagBuildersKt.info(mVar, "iconSizeRatioConsumer  " + f10);
                gi.k.l(f10, "ratio");
                mVar.f19818l = f10.floatValue();
                mVar.a();
                break;
            case 2:
                Boolean bool2 = (Boolean) obj;
                gi.k.m(mVar, "this$0");
                LogTagBuildersKt.info(mVar, "showHomeLabelConsumer  " + bool2);
                gi.k.l(bool2, PerformancePolicy.ENABLED);
                mVar.f19819m = bool2.booleanValue();
                mVar.a();
                break;
            default:
                Boolean bool3 = (Boolean) obj;
                gi.k.m(mVar, "this$0");
                LogTagBuildersKt.info(mVar, "showAppsLabelConsumer  " + bool3);
                gi.k.l(bool3, PerformancePolicy.ENABLED);
                mVar.f19820n = bool3.booleanValue();
                mVar.a();
                break;
        }
    }
}
