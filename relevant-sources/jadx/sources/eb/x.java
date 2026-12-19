package eb;

import android.R;
import android.app.ActivityOptions;
import android.content.Context;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.view.ContextThemeWrapper;
import android.view.View;
import android.widget.Toast;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.log.SALoggingUtils;
import com.honeyspace.common.reflection.ActivityOptionsReflection;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem;
import com.samsung.app.honeyspace.edge.appsedge.ui.setting.viewmodel.AvailableListViewModel;
import com.samsung.app.honeyspace.edge.fromrecent.entity.FromRecentItem;
import com.samsung.app.honeyspace.edge.fromrecent.viewmodel.FromRecentViewModel;
import java.util.HashMap;
import java.util.LinkedHashMap;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.flow.MutableStateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class x extends kotlin.jvm.internal.k implements um.f {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f9622e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ HoneyPot f9623h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f9624i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ x(HoneyPot honeyPot, Object obj, int i6) {
        super(3);
        this.f9622e = i6;
        this.f9623h = honeyPot;
        this.f9624i = obj;
    }

    @Override // um.f
    public final Object invoke(Object obj, Object obj2, Object obj3) {
        FolderItem folderItem;
        MutableLiveData<Drawable> icon;
        mm.n nVar = mm.n.f17980a;
        int i6 = this.f9622e;
        boolean z2 = false;
        Drawable value = null;
        Object obj4 = this.f9624i;
        HoneyPot honeyPot = this.f9623h;
        switch (i6) {
            case 0:
                int iIntValue = ((Number) obj).intValue();
                boolean zBooleanValue = ((Boolean) obj2).booleanValue();
                boolean zBooleanValue2 = ((Boolean) obj3).booleanValue();
                o0 o0Var = (o0) honeyPot;
                bb.g gVar = o0Var.f9503n;
                if (gVar != null) {
                    hb.i0 i0Var = (hb.i0) obj4;
                    if (gVar.f3688e.getIconSupplier() != null && (folderItem = gVar.f3689h) != null) {
                        folderItem.setOptions(i0Var.f13087r);
                        folderItem.getColor().setValue(folderItem.getUseCustomColor() ? Integer.valueOf(iIntValue) : Integer.valueOf(i0Var.S().getColorIndex(iIntValue)));
                        LogTagBuildersKt.info(i0Var, "setColorUpdater " + iIntValue + " " + folderItem.getColor().getValue() + " " + folderItem.getOptions() + " " + i0Var.d0());
                        if (zBooleanValue) {
                            o0.D(o0Var, gVar.f3689h, zBooleanValue2, 2);
                        }
                        if (o0Var.p().i()) {
                            w2 w2VarP = o0Var.p();
                            FolderItem folderItem2 = gVar.f3689h;
                            if (folderItem2 != null && (icon = folderItem2.getIcon()) != null) {
                                value = icon.getValue();
                            }
                            u1 u1Var = w2VarP.f9613h;
                            if (u1Var != null) {
                                u1Var.b(value);
                            }
                            if (o0Var.n().q0()) {
                                IconStyle iconStyleO = o0Var.o(gVar);
                                IconStyle iconStyle = o0Var.n().I;
                                if (iconStyle != null && iconStyleO.getTextColor() == iconStyle.getTextColor()) {
                                    z2 = true;
                                }
                                boolean z3 = !z2;
                                if (z3) {
                                    o0Var.n().b1(iconStyleO.getTextColor());
                                }
                                u1 u1Var2 = o0Var.p().f9613h;
                                if (u1Var2 != null) {
                                    u1Var2.f(z3);
                                }
                            }
                        }
                    }
                }
                break;
            case 1:
                AppsEdgeItem appsEdgeItem = (AppsEdgeItem) obj2;
                ((Boolean) obj3).booleanValue();
                gi.k.m((View) obj, "v");
                oj.g gVar2 = (oj.g) honeyPot;
                LogTagBuildersKt.info(gVar2, "onClick");
                if (appsEdgeItem != null) {
                    Context context = (Context) obj4;
                    MutableStateFlow state = HoneySharedDataKt.getState(gVar2.f19439e, "FavoriteCount");
                    if (!((state != null ? ((Number) state.getValue()).intValue() : 0) >= 22)) {
                        AvailableListViewModel availableListViewModelA = gVar2.a();
                        IconItem item = appsEdgeItem.getItem();
                        availableListViewModelA.getClass();
                        gi.k.m(item, ParserConstants.TAG_ITEM);
                        LogTagBuildersKt.info(availableListViewModelA, "onItemClick()");
                        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(availableListViewModelA), null, null, new pj.d(availableListViewModelA, item, null), 3, null);
                    } else {
                        gi.k.m(context, "context");
                        Toast.makeText(new ContextThemeWrapper(context, R.style.Theme.DeviceDefault.Light), context.getResources().getString(com.sec.android.app.launcher.R.string.maximum_task_popup, 22), 0).show();
                    }
                }
                break;
            default:
                FromRecentItem fromRecentItem = (FromRecentItem) obj;
                String str = (String) obj2;
                int iIntValue2 = ((Number) obj3).intValue();
                gi.k.m(str, SALogging.Constants.Detail.KEY_TYPE);
                if (fromRecentItem != null) {
                    Context context2 = (Context) obj4;
                    FromRecentViewModel fromRecentViewModelB = ((qk.n) honeyPot).b();
                    fromRecentViewModelB.getClass();
                    gi.k.m(context2, "context");
                    IconItem item2 = fromRecentItem.getItem();
                    if (item2 instanceof AppItem) {
                        AppItem appItem = (AppItem) item2;
                        ComponentKey component = appItem.getComponent();
                        lk.t tVar = (lk.t) fromRecentViewModelB.f8022h;
                        tVar.getClass();
                        gi.k.m(component, "component");
                        BuildersKt__Builders_commonKt.launch$default(tVar.f17268n, tVar.f17269o, null, new lk.s(component, tVar, null), 2, null);
                        int taskId = fromRecentItem.getTaskId();
                        LogTagBuildersKt.info(fromRecentViewModelB, "onItemClick taskId=" + taskId + ", cn=" + appItem.getComponent().getComponentName());
                        gi.a aVar = fromRecentViewModelB.f8023i;
                        if (taskId > -1) {
                            int taskId2 = fromRecentItem.getTaskId();
                            aVar.getClass();
                            LogTagBuildersKt.info(aVar, "startActivityByTaskId() taskId=" + taskId2);
                            ActivityOptions activityOptionsMakeBasic = ActivityOptions.makeBasic();
                            gi.k.l(activityOptionsMakeBasic, "makeBasic()");
                            new ActivityOptionsReflection().setLaunchInFocusedStageRoot(activityOptionsMakeBasic);
                            mi.e eVar = aVar.f12229i;
                            if (eVar.f17884b == null) {
                                eVar.f17884b = new mi.c();
                            }
                            mi.c cVar = eVar.f17884b;
                            gi.k.j(cVar);
                            Bundle bundle = activityOptionsMakeBasic.toBundle();
                            if (bundle != null) {
                                bundle.putBoolean("android.pendingIntent.backgroundActivityAllowed", true);
                            }
                            Object objInvokeNormalMethod = cVar.invokeNormalMethod(cVar.f17880h, "startActivityFromRecents", new Class[]{Integer.TYPE, Bundle.class}, Integer.valueOf(taskId2), bundle);
                            if (objInvokeNormalMethod != null) {
                                ((Integer) objInvokeNormalMethod).intValue();
                            }
                        } else {
                            aVar.e(context2, appItem.getComponent().getComponentName(), appItem.getComponent().getUserId(), fromRecentViewModelB.I);
                        }
                        String packageName = appItem.getComponent().getComponentName().getPackageName();
                        gi.k.l(packageName, "item.component.componentName.packageName");
                        HashMap map = new HashMap();
                        map.put(SALoggingUtils.SA_APPLICATION, packageName);
                        map.put("category", str);
                        if (iIntValue2 > 0) {
                            map.put(SALoggingUtils.SA_POSITION, str + "_" + iIntValue2);
                        }
                        SALoggingUtils.INSTANCE.sendEvent("EG_206", (12 & 2) != 0 ? "" : "EG_2090", (12 & 4) == 0 ? null : "", (12 & 8) != 0 ? -1L : 0L, (12 & 16) != 0 ? new LinkedHashMap() : map);
                    }
                }
                break;
        }
        return nVar;
    }
}
