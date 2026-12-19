package hj;

import android.app.PendingIntent;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.view.View;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.LoggingConstants;
import com.honeyspace.common.log.SALoggingUtils;
import com.honeyspace.common.utils.MultiWindowUtils;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.IconState;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.ui.common.util.SplitBounds;
import com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem;
import com.samsung.app.honeyspace.edge.appsedge.data.entity.item.ItemKt;
import com.samsung.app.honeyspace.edge.appsedge.ui.panel.viewmodel.AppsEdgeViewModel;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends kotlin.jvm.internal.k implements um.f {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ z f13719e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(z zVar) {
        super(3);
        this.f13719e = zVar;
    }

    /* JADX WARN: Code duplicated, block: B:107:0x02a9  */
    /* JADX WARN: Code duplicated, block: B:109:0x02e1  */
    /* JADX WARN: Code duplicated, block: B:110:0x02e4  */
    /* JADX WARN: Code duplicated, block: B:113:0x0310  */
    /* JADX WARN: Code duplicated, block: B:114:0x0313  */
    /* JADX WARN: Code duplicated, block: B:117:0x0325  */
    /* JADX WARN: Code duplicated, block: B:118:0x0339  */
    /* JADX WARN: Code duplicated, block: B:120:0x033e  */
    /* JADX WARN: Code duplicated, block: B:123:0x0364  */
    /* JADX WARN: Code duplicated, block: B:125:0x0371  */
    /* JADX WARN: Code duplicated, block: B:129:0x039f  */
    /* JADX WARN: Code duplicated, block: B:130:0x03b3  */
    /* JADX WARN: Code duplicated, block: B:141:0x0376 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:143:0x0153 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:145:0x013b A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:41:0x00ed  */
    /* JADX WARN: Code duplicated, block: B:43:0x00fc  */
    /* JADX WARN: Code duplicated, block: B:44:0x0104  */
    /* JADX WARN: Code duplicated, block: B:46:0x0108  */
    /* JADX WARN: Code duplicated, block: B:52:0x0128  */
    /* JADX WARN: Code duplicated, block: B:56:0x012e  */
    /* JADX WARN: Code duplicated, block: B:59:0x0141  */
    /* JADX WARN: Code duplicated, block: B:64:0x0161  */
    /* JADX WARN: Code duplicated, block: B:65:0x0164  */
    /* JADX WARN: Code duplicated, block: B:67:0x017b  */
    /* JADX WARN: Code duplicated, block: B:68:0x017d  */
    /* JADX WARN: Code duplicated, block: B:71:0x0184  */
    /* JADX WARN: Code duplicated, block: B:72:0x019d  */
    /* JADX WARN: Code duplicated, block: B:76:0x01c1  */
    /* JADX WARN: Code duplicated, block: B:79:0x01ee  */
    /* JADX WARN: Code duplicated, block: B:81:0x021c  */
    /* JADX WARN: Code duplicated, block: B:83:0x0250  */
    /* JADX WARN: Code duplicated, block: B:84:0x0255  */
    /* JADX WARN: Code duplicated, block: B:87:0x0260  */
    /* JADX WARN: Code duplicated, block: B:88:0x0265  */
    /* JADX WARN: Code duplicated, block: B:91:0x0270  */
    /* JADX WARN: Code duplicated, block: B:93:0x0273  */
    /* JADX WARN: Code duplicated, block: B:94:0x0275  */
    /* JADX WARN: Code duplicated, block: B:96:0x027d  */
    /* JADX WARN: Code duplicated, block: B:97:0x0284  */
    /* JADX WARN: Code duplicated, block: B:99:0x0288  */
    @Override // um.f
    public final Object invoke(Object obj, Object obj2, Object obj3) {
        gi.a aVar;
        IconItem item;
        boolean z2;
        Context context;
        Intent intentB;
        PairAppsItem pairAppsItem;
        Integer num;
        boolean z3;
        boolean z9;
        SplitBounds splitBounds;
        Intent intent;
        boolean appsStackedVertically;
        float leftTaskPercent;
        float cellTopTaskPercent;
        ArrayList arrayList;
        boolean z10;
        int size;
        String string;
        PendingIntent service;
        w wVar;
        Integer num2;
        StringBuilder sb2;
        boolean z11;
        SALoggingUtils sALoggingUtils;
        String str;
        String str2;
        MutableLiveData<IconState> iconState;
        IconState value;
        View view = (View) obj;
        AppsEdgeItem appsEdgeItem = (AppsEdgeItem) obj2;
        boolean zBooleanValue = ((Boolean) obj3).booleanValue();
        gi.k.m(view, "view");
        z zVar = this.f13719e;
        if (zBooleanValue && appsEdgeItem != null) {
            ej.a aVar2 = zVar.f13830n;
            z.a(zVar, aVar2 != null ? aVar2.f9854m : null, R.string.favorite_removed);
            AppsEdgeViewModel appsEdgeViewModel = zVar.f13824h;
            appsEdgeViewModel.getClass();
            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(appsEdgeViewModel), appsEdgeViewModel.f7779s, null, new jj.e(appsEdgeViewModel, appsEdgeItem, null), 2, null);
        } else if (appsEdgeItem == null) {
            zVar.f13824h.t();
        } else if (appsEdgeItem instanceof AppsEdgeItem.Folder) {
            z.d(zVar, ((AppsEdgeItem.Folder) appsEdgeItem).getItem().getId());
        } else if (zVar.f13826j) {
            AppsEdgeViewModel appsEdgeViewModel2 = zVar.f13824h;
            appsEdgeViewModel2.getClass();
            LogTagBuildersKt.info(appsEdgeViewModel2, "performClick : item=" + appsEdgeItem);
            if (((Boolean) appsEdgeViewModel2.f7781u.getValue()).booleanValue()) {
                if (appsEdgeItem.getItem().getIconState().getValue() == IconState.DISABLED) {
                    LogTagBuildersKt.info(appsEdgeViewModel2, "performClick : disabled");
                } else {
                    boolean z12 = false;
                    if (appsEdgeItem.getItem().getIconState().getValue() == IconState.APP_SUSPENDED || appsEdgeItem.getItem().getIconState().getValue() == IconState.APP_TIMER_SUSPENDED) {
                        aVar = appsEdgeViewModel2.f7773m;
                        aVar.getClass();
                        item = appsEdgeItem.getItem();
                        z2 = item instanceof AppItem;
                        context = aVar.f12227e;
                        if (z2) {
                            intentB = aVar.b((AppItem) item);
                        } else if (item instanceof PairAppsItem) {
                            pairAppsItem = (PairAppsItem) item;
                            pi.k kVar = aVar.f12233m;
                            kVar.getClass();
                            num = (Integer) kVar.f20389a.get(ki.a.f16549j).getValue();
                            if (num == null && num.intValue() == 1) {
                                z3 = true;
                            } else {
                                z3 = false;
                            }
                            if (z3) {
                                z9 = true;
                            } else {
                                arrayList = new ArrayList();
                                for (PairAppsItem.PairAppChildren pairAppChildren : pairAppsItem.getChildren()) {
                                    if (!MultiWindowUtils.INSTANCE.isSupportMultiWindow(context, pairAppChildren.getComponentKey())) {
                                        arrayList.add(pairAppChildren.getLabel());
                                    }
                                }
                                if (arrayList.isEmpty()) {
                                    z9 = true;
                                } else {
                                    aVar.f12234n.getClass();
                                    gi.b.a(context);
                                    String data = pairAppsItem.getData();
                                    if (pairAppsItem.getChildren().size() == 3) {
                                        z10 = true;
                                    } else {
                                        z10 = false;
                                    }
                                    size = arrayList.size();
                                    if (size == 1) {
                                        string = context.getResources().getString(R.string.delete_pair_app_one, arrayList.get(0));
                                        gi.k.l(string, "{\n            context.re…p_one, apps[0])\n        }");
                                    } else if (size == 2 || !z10) {
                                        string = context.getResources().getString(R.string.delete_pair_app_all);
                                        gi.k.l(string, "{\n            context.re…e_pair_app_all)\n        }");
                                    } else {
                                        string = context.getResources().getString(R.string.delete_pair_app_two, arrayList.get(0), arrayList.get(1));
                                        gi.k.l(string, "{\n            context.re…ps[0], apps[1])\n        }");
                                    }
                                    Intent intent2 = new Intent();
                                    intent2.setClassName(context, "com.samsung.app.honeyspace.edge.appsedge.app.DeletePairAppActivity");
                                    intent2.addFlags(268435456);
                                    intent2.putExtra("message", string);
                                    intent2.putExtra("itemInfo", data);
                                    context.startActivity(intent2);
                                    z9 = false;
                                }
                            }
                            if (z9) {
                                splitBounds = ((AppsEdgeItem.Pair) appsEdgeItem).getSplitBounds();
                                intent = new Intent();
                                intent.setAction("com.samsung.app.honeyspace.edge.appsedge.action.LAUNCH_MULTI_ITEM");
                                intent.setClassName(context, "com.samsung.app.honeyspace.edge.appsedge.app.AppLauncherService");
                                intent.setFlags(268435456);
                                intent.putExtra("activity_launch_multi", pairAppsItem.getData());
                                intent.putExtra("isActivity", true);
                                intent.putExtra("launch_pair_app", true);
                                if (splitBounds != null) {
                                    appsStackedVertically = splitBounds.getAppsStackedVertically();
                                    intent.putExtra("isRecentItem", true);
                                    intent.putExtra("leftTopTaskId", splitBounds.getLeftTopTaskId());
                                    intent.putExtra("rightBottomTaskId", splitBounds.getRightBottomTaskId());
                                    intent.putExtra("cellTaskId", splitBounds.getCellTaskId());
                                    intent.putExtra("appsStackedVertically", appsStackedVertically);
                                    intent.putExtra("cellPosition", splitBounds.getCellPosition());
                                    if (appsStackedVertically) {
                                        leftTaskPercent = splitBounds.getTopTaskPercent();
                                    } else {
                                        leftTaskPercent = splitBounds.getLeftTaskPercent();
                                    }
                                    intent.putExtra("dividerRatio", leftTaskPercent);
                                    if (appsStackedVertically) {
                                        cellTopTaskPercent = splitBounds.getCellLeftTaskPercent();
                                    } else {
                                        cellTopTaskPercent = splitBounds.getCellTopTaskPercent();
                                    }
                                    intent.putExtra("cellDividerRatio", cellTopTaskPercent);
                                }
                                intentB = intent;
                            } else {
                                intentB = null;
                            }
                        } else {
                            intentB = null;
                        }
                        if (intentB == null) {
                            service = null;
                        } else {
                            service = PendingIntent.getService(context, 0, intentB, 167772160);
                        }
                        if (service == null) {
                            LogTagBuildersKt.info(appsEdgeViewModel2, "performClick : pendingIntent is null");
                        } else {
                            wVar = appsEdgeViewModel2.f7782v;
                            if (wVar != null) {
                                gi.k.Z("panelClient");
                                throw null;
                            }
                            wVar.f13812a.invoke(view, service);
                            num2 = (Integer) appsEdgeViewModel2.f7769i.get(ki.a.f16546g).getValue();
                            if (num2 != null && num2.intValue() == 1) {
                                z12 = true;
                            }
                            if (appsEdgeItem instanceof AppsEdgeItem.App) {
                                IconItem item2 = appsEdgeItem.getItem();
                                gi.k.k(item2, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                                ComponentName componentName = ((AppItem) item2).getComponent().getComponentName();
                                z11 = !appsEdgeItem.isFavorite();
                                sALoggingUtils = SALoggingUtils.INSTANCE;
                                String strA = pi.c.a();
                                LinkedHashMap linkedHashMap = new LinkedHashMap();
                                String packageName = componentName.getPackageName();
                                gi.k.l(packageName, "cn.packageName");
                                linkedHashMap.put("detail", packageName);
                                if (z11) {
                                    str = "Recent";
                                } else {
                                    str = "Apps edge";
                                }
                                linkedHashMap.put(SALoggingUtils.SA_SOURCE, str);
                                sALoggingUtils.sendEvent(strA, (12 & 2) != 0 ? "" : "EG_2001", (12 & 4) == 0 ? null : "", (12 & 8) != 0 ? -1L : 0L, (12 & 16) != 0 ? new LinkedHashMap() : linkedHashMap);
                                String strA2 = pi.c.a();
                                LinkedHashMap linkedHashMap2 = new LinkedHashMap();
                                String packageName2 = componentName.getPackageName();
                                gi.k.l(packageName2, "cn.packageName");
                                linkedHashMap2.put("detail", packageName2);
                                if (z12) {
                                    str2 = "Tap_Tap";
                                } else {
                                    str2 = "Touch and hold_Tap";
                                }
                                linkedHashMap2.put(SALoggingUtils.SA_SOURCE, str2);
                                sALoggingUtils.sendEvent(strA2, (12 & 2) != 0 ? "" : "EG_2011", (12 & 4) == 0 ? null : "", (12 & 8) != 0 ? -1L : 0L, (12 & 16) != 0 ? new LinkedHashMap() : linkedHashMap2);
                                if (!appsEdgeItem.isFavorite()) {
                                    sALoggingUtils.sendEvent(pi.c.a(), (12 & 2) != 0 ? "" : "EG_2013", (12 & 4) == 0 ? LoggingConstants.VALUE_A : "", (12 & 8) != 0 ? -1L : 0L, (12 & 16) != 0 ? new LinkedHashMap() : null);
                                }
                            } else if (appsEdgeItem instanceof AppsEdgeItem.Pair) {
                                SALoggingUtils sALoggingUtils2 = SALoggingUtils.INSTANCE;
                                String strA3 = pi.c.a();
                                IconItem item3 = appsEdgeItem.getItem();
                                gi.k.k(item3, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.PairAppsItem");
                                sb2 = new StringBuilder();
                                for (PairAppsItem.PairAppChildren pairAppChildren2 : ((PairAppsItem) item3).getChildren()) {
                                    if (!dn.n.s0(sb2)) {
                                        sb2.append(ItemKt.OLD_DELIMITER_USER_ID);
                                    }
                                    sb2.append(pairAppChildren2.getComponentKey().getComponentName().getPackageName());
                                }
                                String string2 = sb2.toString();
                                gi.k.l(string2, "detail.toString()");
                                sALoggingUtils2.sendEvent(strA3, (12 & 2) != 0 ? "" : "EG_2008", (12 & 4) == 0 ? string2 : "", (12 & 8) != 0 ? -1L : 0L, (12 & 16) != 0 ? new LinkedHashMap() : null);
                                if (!appsEdgeItem.isFavorite()) {
                                    SALoggingUtils.INSTANCE.sendEvent(pi.c.a(), (12 & 2) != 0 ? "" : "EG_2013", (12 & 4) == 0 ? LoggingConstants.VALUE_B : "", (12 & 8) != 0 ? -1L : 0L, (12 & 16) != 0 ? new LinkedHashMap() : null);
                                }
                            }
                        }
                    } else {
                        IconItem item4 = appsEdgeItem.getItem();
                        if (!(item4 instanceof IconItem)) {
                            item4 = null;
                        }
                        if ((item4 == null || (iconState = item4.getIconState()) == null || (value = iconState.getValue()) == null || !value.isGrayOrDimState()) ? false : true) {
                            LogTagBuildersKt.info(appsEdgeViewModel2, "performClick : grayOrDimState");
                        } else {
                            aVar = appsEdgeViewModel2.f7773m;
                            aVar.getClass();
                            item = appsEdgeItem.getItem();
                            z2 = item instanceof AppItem;
                            context = aVar.f12227e;
                            if (z2) {
                                intentB = aVar.b((AppItem) item);
                            } else if (item instanceof PairAppsItem) {
                                pairAppsItem = (PairAppsItem) item;
                                pi.k kVar2 = aVar.f12233m;
                                kVar2.getClass();
                                num = (Integer) kVar2.f20389a.get(ki.a.f16549j).getValue();
                                if (num == null) {
                                    z3 = false;
                                } else {
                                    z3 = true;
                                }
                                if (z3) {
                                    z9 = true;
                                } else {
                                    arrayList = new ArrayList();
                                    while (r11.hasNext()) {
                                        if (!MultiWindowUtils.INSTANCE.isSupportMultiWindow(context, pairAppChildren.getComponentKey())) {
                                            arrayList.add(pairAppChildren.getLabel());
                                        }
                                    }
                                    if (arrayList.isEmpty()) {
                                        z9 = true;
                                    } else {
                                        aVar.f12234n.getClass();
                                        gi.b.a(context);
                                        String data2 = pairAppsItem.getData();
                                        if (pairAppsItem.getChildren().size() == 3) {
                                            z10 = true;
                                        } else {
                                            z10 = false;
                                        }
                                        size = arrayList.size();
                                        if (size == 1) {
                                            string = context.getResources().getString(R.string.delete_pair_app_one, arrayList.get(0));
                                            gi.k.l(string, "{\n            context.re…p_one, apps[0])\n        }");
                                        } else if (size == 2) {
                                            string = context.getResources().getString(R.string.delete_pair_app_all);
                                            gi.k.l(string, "{\n            context.re…e_pair_app_all)\n        }");
                                        } else {
                                            string = context.getResources().getString(R.string.delete_pair_app_all);
                                            gi.k.l(string, "{\n            context.re…e_pair_app_all)\n        }");
                                        }
                                        Intent intent3 = new Intent();
                                        intent3.setClassName(context, "com.samsung.app.honeyspace.edge.appsedge.app.DeletePairAppActivity");
                                        intent3.addFlags(268435456);
                                        intent3.putExtra("message", string);
                                        intent3.putExtra("itemInfo", data2);
                                        context.startActivity(intent3);
                                        z9 = false;
                                    }
                                }
                                if (z9) {
                                    splitBounds = ((AppsEdgeItem.Pair) appsEdgeItem).getSplitBounds();
                                    intent = new Intent();
                                    intent.setAction("com.samsung.app.honeyspace.edge.appsedge.action.LAUNCH_MULTI_ITEM");
                                    intent.setClassName(context, "com.samsung.app.honeyspace.edge.appsedge.app.AppLauncherService");
                                    intent.setFlags(268435456);
                                    intent.putExtra("activity_launch_multi", pairAppsItem.getData());
                                    intent.putExtra("isActivity", true);
                                    intent.putExtra("launch_pair_app", true);
                                    if (splitBounds != null) {
                                        appsStackedVertically = splitBounds.getAppsStackedVertically();
                                        intent.putExtra("isRecentItem", true);
                                        intent.putExtra("leftTopTaskId", splitBounds.getLeftTopTaskId());
                                        intent.putExtra("rightBottomTaskId", splitBounds.getRightBottomTaskId());
                                        intent.putExtra("cellTaskId", splitBounds.getCellTaskId());
                                        intent.putExtra("appsStackedVertically", appsStackedVertically);
                                        intent.putExtra("cellPosition", splitBounds.getCellPosition());
                                        if (appsStackedVertically) {
                                            leftTaskPercent = splitBounds.getTopTaskPercent();
                                        } else {
                                            leftTaskPercent = splitBounds.getLeftTaskPercent();
                                        }
                                        intent.putExtra("dividerRatio", leftTaskPercent);
                                        if (appsStackedVertically) {
                                            cellTopTaskPercent = splitBounds.getCellLeftTaskPercent();
                                        } else {
                                            cellTopTaskPercent = splitBounds.getCellTopTaskPercent();
                                        }
                                        intent.putExtra("cellDividerRatio", cellTopTaskPercent);
                                    }
                                    intentB = intent;
                                } else {
                                    intentB = null;
                                }
                            } else {
                                intentB = null;
                            }
                            if (intentB == null) {
                                service = null;
                            } else {
                                service = PendingIntent.getService(context, 0, intentB, 167772160);
                            }
                            if (service == null) {
                                LogTagBuildersKt.info(appsEdgeViewModel2, "performClick : pendingIntent is null");
                            } else {
                                wVar = appsEdgeViewModel2.f7782v;
                                if (wVar != null) {
                                    gi.k.Z("panelClient");
                                    throw null;
                                }
                                wVar.f13812a.invoke(view, service);
                                num2 = (Integer) appsEdgeViewModel2.f7769i.get(ki.a.f16546g).getValue();
                                if (num2 != null) {
                                    z12 = true;
                                }
                                if (appsEdgeItem instanceof AppsEdgeItem.App) {
                                    IconItem item5 = appsEdgeItem.getItem();
                                    gi.k.k(item5, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                                    ComponentName componentName2 = ((AppItem) item5).getComponent().getComponentName();
                                    z11 = !appsEdgeItem.isFavorite();
                                    sALoggingUtils = SALoggingUtils.INSTANCE;
                                    String strA4 = pi.c.a();
                                    LinkedHashMap linkedHashMap3 = new LinkedHashMap();
                                    String packageName3 = componentName2.getPackageName();
                                    gi.k.l(packageName3, "cn.packageName");
                                    linkedHashMap3.put("detail", packageName3);
                                    if (z11) {
                                        str = "Recent";
                                    } else {
                                        str = "Apps edge";
                                    }
                                    linkedHashMap3.put(SALoggingUtils.SA_SOURCE, str);
                                    sALoggingUtils.sendEvent(strA4, (12 & 2) != 0 ? "" : "EG_2001", (12 & 4) == 0 ? null : "", (12 & 8) != 0 ? -1L : 0L, (12 & 16) != 0 ? new LinkedHashMap() : linkedHashMap3);
                                    String strA5 = pi.c.a();
                                    LinkedHashMap linkedHashMap4 = new LinkedHashMap();
                                    String packageName4 = componentName2.getPackageName();
                                    gi.k.l(packageName4, "cn.packageName");
                                    linkedHashMap4.put("detail", packageName4);
                                    if (z12) {
                                        str2 = "Tap_Tap";
                                    } else {
                                        str2 = "Touch and hold_Tap";
                                    }
                                    linkedHashMap4.put(SALoggingUtils.SA_SOURCE, str2);
                                    sALoggingUtils.sendEvent(strA5, (12 & 2) != 0 ? "" : "EG_2011", (12 & 4) == 0 ? null : "", (12 & 8) != 0 ? -1L : 0L, (12 & 16) != 0 ? new LinkedHashMap() : linkedHashMap4);
                                    if (!appsEdgeItem.isFavorite()) {
                                        sALoggingUtils.sendEvent(pi.c.a(), (12 & 2) != 0 ? "" : "EG_2013", (12 & 4) == 0 ? LoggingConstants.VALUE_A : "", (12 & 8) != 0 ? -1L : 0L, (12 & 16) != 0 ? new LinkedHashMap() : null);
                                    }
                                } else if (appsEdgeItem instanceof AppsEdgeItem.Pair) {
                                    SALoggingUtils sALoggingUtils3 = SALoggingUtils.INSTANCE;
                                    String strA6 = pi.c.a();
                                    IconItem item6 = appsEdgeItem.getItem();
                                    gi.k.k(item6, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.PairAppsItem");
                                    sb2 = new StringBuilder();
                                    while (r1.hasNext()) {
                                        if (!dn.n.s0(sb2)) {
                                            sb2.append(ItemKt.OLD_DELIMITER_USER_ID);
                                        }
                                        sb2.append(pairAppChildren2.getComponentKey().getComponentName().getPackageName());
                                    }
                                    String string3 = sb2.toString();
                                    gi.k.l(string3, "detail.toString()");
                                    sALoggingUtils3.sendEvent(strA6, (12 & 2) != 0 ? "" : "EG_2008", (12 & 4) == 0 ? string3 : "", (12 & 8) != 0 ? -1L : 0L, (12 & 16) != 0 ? new LinkedHashMap() : null);
                                    if (!appsEdgeItem.isFavorite()) {
                                        SALoggingUtils.INSTANCE.sendEvent(pi.c.a(), (12 & 2) != 0 ? "" : "EG_2013", (12 & 4) == 0 ? LoggingConstants.VALUE_B : "", (12 & 8) != 0 ? -1L : 0L, (12 & 16) != 0 ? new LinkedHashMap() : null);
                                    }
                                }
                            }
                        }
                    }
                }
            }
        } else {
            ej.a aVar3 = zVar.f13830n;
            z.a(zVar, aVar3 != null ? aVar3.f9854m : null, R.string.favorite_removed);
            AppsEdgeViewModel appsEdgeViewModel3 = zVar.f13824h;
            appsEdgeViewModel3.getClass();
            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(appsEdgeViewModel3), appsEdgeViewModel3.f7779s, null, new jj.e(appsEdgeViewModel3, appsEdgeItem, null), 2, null);
        }
        return mm.n.f17980a;
    }
}
