package u4;

import com.honeyspace.gesture.GestureInputHandler;
import com.honeyspace.gesture.inputconsumer.InputConsumerFactory;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.ui.common.InstallSessionHelper;
import com.honeyspace.ui.common.MultiSelectPanel;
import com.honeyspace.ui.common.QuickOptionUtilImpl;
import com.honeyspace.ui.common.accessibility.HoneyAccessibilityDelegate;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.minusonepage.MinusOnePageUtils;
import com.honeyspace.ui.common.quickoption.GlobalOptionView;
import java.util.function.Predicate;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class o0 implements Predicate {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f23633a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ um.c f23634b;

    public /* synthetic */ o0(int i6, um.c cVar) {
        this.f23633a = i6;
        this.f23634b = cVar;
    }

    @Override // java.util.function.Predicate
    public final boolean test(Object obj) {
        int i6 = this.f23633a;
        um.c cVar = this.f23634b;
        switch (i6) {
            case 0:
                gi.k.m(cVar, "$tmp0");
                return ((Boolean) cVar.invoke(obj)).booleanValue();
            case 1:
                gi.k.m(cVar, "$tmp0");
                return ((Boolean) cVar.invoke(obj)).booleanValue();
            case 2:
                gi.k.m(cVar, "$tmp0");
                return ((Boolean) cVar.invoke(obj)).booleanValue();
            case 3:
                gi.k.m(cVar, "$tmp0");
                return ((Boolean) cVar.invoke(obj)).booleanValue();
            case 4:
                gi.k.m(cVar, "$tmp0");
                return ((Boolean) cVar.invoke(obj)).booleanValue();
            case 5:
                return ((Boolean) cVar.invoke(obj)).booleanValue();
            case 6:
                gi.k.m(cVar, "$tmp0");
                return ((Boolean) cVar.invoke(obj)).booleanValue();
            case 7:
                gi.k.m(cVar, "$tmp0");
                return ((Boolean) cVar.invoke(obj)).booleanValue();
            case 8:
                gi.k.m(cVar, "$tmp0");
                return ((Boolean) cVar.invoke(obj)).booleanValue();
            case 9:
                gi.k.m(cVar, "$tmp0");
                return ((Boolean) cVar.invoke(obj)).booleanValue();
            case 10:
                gi.k.m(cVar, "$tmp0");
                return ((Boolean) cVar.invoke(obj)).booleanValue();
            case 11:
                gi.k.m(cVar, "$tmp0");
                return ((Boolean) cVar.invoke(obj)).booleanValue();
            case 12:
                gi.k.m(cVar, "$tmp0");
                return ((Boolean) cVar.invoke(obj)).booleanValue();
            case 13:
                gi.k.m(cVar, "$tmp0");
                return ((Boolean) cVar.invoke(obj)).booleanValue();
            case 14:
                gi.k.m(cVar, "$tmp0");
                return ((Boolean) cVar.invoke(obj)).booleanValue();
            case 15:
                gi.k.m(cVar, "$tmp0");
                return ((Boolean) cVar.invoke(obj)).booleanValue();
            case 16:
                return GestureInputHandler.getHintId$lambda$2$lambda$1(cVar, obj);
            case 17:
                return InputConsumerFactory.checkKeyInject$lambda$46(cVar, obj);
            case 18:
                return AppItem.removeTaskId$lambda$1(cVar, obj);
            case 19:
                gi.k.m(cVar, "$tmp0");
                return ((Boolean) cVar.invoke(obj)).booleanValue();
            case 20:
                gi.k.m(cVar, "$tmp0");
                return ((Boolean) cVar.invoke(obj)).booleanValue();
            case 21:
                return InstallSessionHelper.getInstallerUid$lambda$6(cVar, obj);
            case 22:
                return InstallSessionHelper.getInstallerPackage$lambda$5(cVar, obj);
            case 23:
                return MultiSelectPanel.removeItem$lambda$5(cVar, obj);
            case 24:
                return MultiSelectPanel.removeItem$lambda$6(cVar, obj);
            case 25:
                return QuickOptionUtilImpl.closeComplete$lambda$1(cVar, obj);
            case 26:
                return HoneyAccessibilityDelegate.addCustomActions$lambda$1(cVar, obj);
            case 27:
                return HoneyPot.HoneyDrawingMonitor.finishSelfDrawing$lambda$1(cVar, obj);
            case 28:
                return MinusOnePageUtils.removeResourceData$lambda$9$lambda$8$lambda$7(cVar, obj);
            default:
                return GlobalOptionView._init_$lambda$0(cVar, obj);
        }
    }
}
