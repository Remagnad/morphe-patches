package eb;

import android.app.Activity;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.graphics.drawable.Drawable;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.ShortcutItem;
import com.honeyspace.ui.common.folderlock.LockOperator;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.Dispatchers;

/* JADX INFO: loaded from: classes2.dex */
public final class g extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f9371e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ o0 f9372h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ g(o0 o0Var, int i6) {
        super(1);
        this.f9371e = i6;
        this.f9372h = o0Var;
    }

    public final void a(FolderItem folderItem) {
        int i6 = this.f9371e;
        o0 o0Var = this.f9372h;
        switch (i6) {
            case 0:
                o0.D(o0Var, folderItem, false, 6);
                break;
            case 1:
                o0.D(o0Var, folderItem, false, 6);
                break;
            case 2:
                o0.D(o0Var, folderItem, false, 6);
                break;
            default:
                o0.D(o0Var, folderItem, false, 6);
                break;
        }
    }

    public final void b(List list) {
        String packageName;
        int i6 = this.f9371e;
        o0 o0Var = this.f9372h;
        switch (i6) {
            case 7:
                gi.k.m(list, "it");
                if (o0Var.n().P != 1) {
                    BuildersKt__Builders_commonKt.launch$default(o0Var.getHoneyPotScope(), Dispatchers.getMain().getImmediate(), null, new h0(o0Var, list, null), 2, null);
                }
                break;
            default:
                gi.k.m(list, "itemList");
                if (o0Var.getRootView() != null) {
                    o0Var.m().a();
                }
                j8.m0 m0VarM = o0Var.m();
                ArrayList arrayList = new ArrayList();
                Iterator it = list.iterator();
                while (it.hasNext()) {
                    BaseItem baseItem = (BaseItem) it.next();
                    if (baseItem instanceof AppItem) {
                        packageName = ((AppItem) baseItem).getComponent().getPackageName();
                    } else if (baseItem instanceof ShortcutItem) {
                        ComponentName component = ((ShortcutItem) baseItem).getIntent().getComponent();
                        packageName = component != null ? component.getPackageName() : null;
                    } else {
                        packageName = "";
                    }
                    if (packageName != null) {
                        arrayList.add(packageName);
                    }
                }
                ArrayList arrayList2 = new ArrayList();
                Iterator it2 = arrayList.iterator();
                while (true) {
                    boolean zHasNext = it2.hasNext();
                    Object obj = m0VarM.f15039j;
                    if (!zHasNext) {
                        if (!arrayList2.isEmpty()) {
                            Context context = m0VarM.f15036e;
                            gi.k.k(context, "null cannot be cast to non-null type android.app.Activity");
                            ((LockOperator) obj).showConfirmDialog((Activity) context, new a2.c(20, m0VarM, arrayList2));
                        }
                        break;
                    } else {
                        Object next = it2.next();
                        if (((LockOperator) obj).isLocked((String) next)) {
                            arrayList2.add(next);
                        }
                    }
                }
                break;
        }
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        mm.n nVar = mm.n.f17980a;
        int i6 = this.f9371e;
        o0 o0Var = this.f9372h;
        switch (i6) {
            case 0:
                a((FolderItem) obj);
                break;
            case 1:
                a((FolderItem) obj);
                break;
            case 2:
                a((FolderItem) obj);
                break;
            case 3:
                a((FolderItem) obj);
                break;
            case 4:
                String str = (String) obj;
                bb.g gVar = o0Var.f9503n;
                if (gVar != null) {
                    LogTagBuildersKt.info(o0Var, "observeTitle: " + o0Var.n().d0());
                    FolderItem folderItem = gVar.f3689h;
                    if (folderItem != null) {
                        folderItem.getLabel().setValue(str);
                    }
                    gVar.f3688e.post(new com.honeyspace.ui.common.widget.a(4, gVar));
                }
                break;
            case 5:
                boolean zBooleanValue = ((Boolean) obj).booleanValue();
                LogTagBuildersKt.info(o0Var, "setFolderItemData loaded: " + o0Var.n().d0());
                if (zBooleanValue) {
                    o0Var.v(false);
                }
                break;
            case 6:
                Intent intent = (Intent) obj;
                gi.k.m(intent, "intent");
                Context context = o0Var.getContext();
                Activity activity = context instanceof Activity ? (Activity) context : null;
                if (activity != null) {
                    activity.startActivityForResult(intent, 2);
                }
                break;
            case 7:
                b((List) obj);
                break;
            case 8:
                cb.n nVar2 = (cb.n) obj;
                gi.k.m(nVar2, ParserConstants.TAG_ITEM);
                j8.m0 m0VarM = o0Var.m();
                String packageName = nVar2.c().getPackageName();
                gi.k.l(packageName, "item.getComponentName().packageName");
                LockOperator lockOperator = (LockOperator) m0VarM.f15039j;
                if (!lockOperator.canLock(packageName)) {
                    LogTagBuildersKt.info(m0VarM, "startAppLockActivity invalid lock package: ".concat(packageName));
                } else if (lockOperator.isLocked(packageName) || ((hb.i0) m0VarM.f15040k).f13074k0) {
                    LogTagBuildersKt.info(m0VarM, "startAppLockActivity already locked: ".concat(packageName));
                    m0VarM.a();
                } else {
                    LogTagBuildersKt.info(m0VarM, "startAppLockActivity request locked: ".concat(packageName));
                    Drawable value = nVar2.d().getIcon().getValue();
                    m0VarM.f(125, LockOperator.REQUEST_LOCK, value != null ? k9.a.v0(value, 0, 0, 7) : null, String.valueOf(nVar2.d().getLabel().getValue()), uh.a.O(packageName));
                }
                break;
            default:
                b((List) obj);
                break;
        }
        return nVar;
    }
}
