package of;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.view.View;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyData;
import com.honeyspace.ui.common.data.SharedDataConstants;
import com.honeyspace.ui.common.drag.DragAnimationOperator;
import com.honeyspace.ui.common.entity.HoneyPot;
import java.util.Iterator;
import java.util.concurrent.CopyOnWriteArrayList;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class z extends kotlin.jvm.internal.j implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f19396e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public z(int i6, Object obj) {
        super(1, obj, a0.class, "dismissCallBack", "dismissCallBack(Lcom/honeyspace/ui/honeypots/workspace/presentation/StackedWidgetCreateModeBackground;)V");
        this.f19396e = i6;
        if (i6 == 1) {
            super(1, obj, n2.class, "onCancel", "onCancel(Z)V");
            return;
        }
        if (i6 == 2) {
            super(1, obj, b5.class, "shortcutConfigActivityStarter", "shortcutConfigActivityStarter(Landroid/content/Intent;)V");
            return;
        }
        if (i6 == 3) {
            super(1, obj, b5.class, "getStackedWidgetChildPackages", "getStackedWidgetChildPackages(I)Ljava/util/ArrayList;");
        } else if (i6 != 4) {
        } else {
            super(1, obj, b5.class, "onWhiteBgChanged", "onWhiteBgChanged(I)V");
        }
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        DragAnimationOperator dragAnimationOperator;
        Object next;
        Honey honey;
        HoneyData data;
        Bundle bundleData;
        HoneyPot honeyPot;
        HoneyData honeyData;
        mm.n nVar = mm.n.f17980a;
        switch (this.f19396e) {
            case 0:
                y yVar = (y) obj;
                gi.k.m(yVar, "p0");
                a0 a0Var = (a0) this.receiver;
                CopyOnWriteArrayList copyOnWriteArrayList = a0Var.f18935d;
                copyOnWriteArrayList.remove(yVar);
                if (copyOnWriteArrayList.size() == 0) {
                    a0Var.f18934c = null;
                }
                return nVar;
            case 1:
                boolean zBooleanValue = ((Boolean) obj).booleanValue();
                n2 n2Var = (n2) this.receiver;
                n2Var.getClass();
                LogTagBuildersKt.info(n2Var, "onCancel  " + zBooleanValue);
                if (!zBooleanValue) {
                    View rootView = n2Var.f19196p.getRootView();
                    if (rootView != null && (dragAnimationOperator = DragAnimationOperator.Companion.getDragAnimationOperator(rootView)) != null) {
                        dragAnimationOperator.finish();
                    }
                    n2Var.f19187e.F0();
                }
                return nVar;
            case 2:
                Intent intent = (Intent) obj;
                gi.k.m(intent, "p0");
                Context context = ((b5) this.receiver).getContext();
                gi.k.k(context, "null cannot be cast to non-null type android.app.Activity");
                ((Activity) context).startActivityForResult(intent, 1);
                return nVar;
            case 3:
                int iIntValue = ((Number) obj).intValue();
                Iterator<T> it = ((b5) this.receiver).getHoneys().iterator();
                do {
                    if (it.hasNext()) {
                        next = it.next();
                        Honey honey2 = (Honey) next;
                        honeyPot = honey2 instanceof HoneyPot ? (HoneyPot) honey2 : null;
                    } else {
                        next = null;
                    }
                    honey = (Honey) next;
                    if (honey != null || (data = honey.getData()) == null || (bundleData = data.getBundleData()) == null) {
                        return null;
                    }
                    return bundleData.getStringArrayList(SharedDataConstants.STACKED_WIDGET_CHILDREN_COMPONENT_KEY);
                } while (!((honeyPot == null || (honeyData = honeyPot.getHoneyData()) == null || honeyData.getId() != iIntValue) ? false : true));
                honey = (Honey) next;
                return honey != null ? null : null;
            default:
                b5.c((b5) this.receiver, ((Number) obj).intValue());
                return nVar;
        }
    }
}
