package a2;

import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.app.usage.UsageStats;
import android.content.ComponentName;
import android.content.Context;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.os.CancellationSignal;
import android.text.TextUtils;
import android.util.Property;
import android.view.View;
import android.widget.LinearLayout;
import androidx.picker.controller.strategy.AllSelectStrategy;
import androidx.picker.controller.strategy.AppItemStrategy;
import androidx.picker.controller.strategy.LimitedSelectStrategy;
import androidx.picker.controller.strategy.SingleSelectStrategy;
import androidx.picker.features.composable.title.ComposableTitleViewHolder;
import androidx.picker.loader.select.AppDataSelectableItem;
import androidx.picker.loader.select.SelectableItem;
import androidx.picker.widget.f0;
import androidx.picker.widget.u;
import androidx.preference.SwitchPreferenceCompat;
import androidx.recyclerview.widget.t1;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.entity.MultiDisplayPosition;
import com.honeyspace.sdk.database.field.HiddenType;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.MultiSelectMode;
import com.honeyspace.search.ui.setting.CategoryPreferenceFragment;
import com.honeyspace.ui.common.folderlock.LockOperator;
import com.honeyspace.ui.common.model.HiddenEventOperator;
import com.honeyspace.ui.common.taskScene.TaskSceneExtensionKt;
import com.honeyspace.ui.honeypots.applist.presentation.ApplistFastRecyclerView;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import com.honeyspace.ui.honeypots.history.presentation.HistoryRecyclerView;
import com.sec.android.app.launcher.R;
import eb.o0;
import fa.q;
import fd.v0;
import hb.i0;
import j8.m0;
import java.io.File;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.HashSet;
import java.util.List;
import java.util.concurrent.CancellationException;
import java.util.function.ToIntFunction;
import ka.y1;
import kotlin.jvm.internal.k;
import kotlin.jvm.internal.v;
import kotlin.jvm.internal.z;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.flow.MutableStateFlow;
import md.c0;
import nb.l;
import nm.m;
import r3.h;
import sc.j;
import se.n;
import se.w;
import u4.q0;
import vc.i;

/* JADX INFO: loaded from: classes.dex */
public final class c extends k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f18e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f19h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f20i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ c(int i6, Object obj, Object obj2) {
        super(1);
        this.f18e = i6;
        this.f20i = obj;
        this.f19h = obj2;
    }

    public final void a(ha.e eVar) {
        int i6 = this.f18e;
        Object obj = this.f19h;
        Object obj2 = this.f20i;
        switch (i6) {
            case 16:
                gi.k.m(eVar, "it");
                HiddenType hiddenType = (HiddenType) obj;
                q qVar = (q) ((ApplistViewModel) obj2).f6654h;
                qVar.getClass();
                gi.k.m(hiddenType, SALogging.Constants.Detail.KEY_TYPE);
                HiddenEventOperator.handleHidden$default(qVar.f10932o, eVar.c().getId(), hiddenType, false, 4, null);
                break;
            default:
                gi.k.m(eVar, "it");
                ApplistViewModel applistViewModel = (ApplistViewModel) obj2;
                ((q) applistViewModel.f6654h).e(eVar, "removed from quick option");
                applistViewModel.f6674o.writeRemoveFolderIdToPostPositionPref((FolderItem) obj);
                break;
        }
    }

    public final void b(Boolean bool) {
        Property property;
        int i6 = this.f18e;
        Object obj = this.f19h;
        Object obj2 = this.f20i;
        switch (i6) {
            case 23:
                j jVar = (j) obj2;
                if (!gi.k.d(bool, Boolean.valueOf(jVar.f22449h.f22422i.getVisibility() == 0))) {
                    if (gi.k.d(bool, Boolean.TRUE)) {
                        i iVar = (i) obj;
                        Context context = iVar.getContext();
                        Object[] objArr = {iVar.getContext()};
                        gi.k.m(context, "context");
                        tf.d dVar = new tf.d(context);
                        tf.a aVar = new tf.a();
                        aVar.f23049a = "Show handoff app";
                        aVar.f23050b = objArr;
                        tf.d.a(dVar, aVar);
                    }
                    i iVar2 = (i) obj;
                    Context context2 = iVar2.getContext();
                    gi.k.l(bool, "show");
                    boolean zBooleanValue = bool.booleanValue();
                    int i10 = iVar2.f24465r;
                    LinearLayout linearLayout = jVar.f22449h.f22422i;
                    gi.k.l(linearLayout, "handOffContainer.container");
                    gi.k.m(context2, "context");
                    AnimatorSet animatorSet = new AnimatorSet();
                    animatorSet.play(ObjectAnimator.ofFloat(linearLayout, (Property<LinearLayout, Float>) View.ALPHA, zBooleanValue ? 0.0f : 1.0f, zBooleanValue ? 1.0f : 0.0f));
                    if (zBooleanValue) {
                        property = View.TRANSLATION_Y;
                        gi.k.l(property, "TRANSLATION_Y");
                    } else if (i10 == 1 || i10 == 2) {
                        property = View.TRANSLATION_X;
                        gi.k.l(property, "TRANSLATION_X");
                    } else {
                        property = View.TRANSLATION_Y;
                        gi.k.l(property, "TRANSLATION_Y");
                    }
                    float dimensionPixelOffset = context2.getResources().getDimensionPixelOffset(R.dimen.hand_off_trans);
                    Float fValueOf = Float.valueOf(0.0f);
                    mm.f fVar = zBooleanValue ? new mm.f(Float.valueOf(-dimensionPixelOffset), fValueOf) : i10 == 2 ? new mm.f(fValueOf, Float.valueOf(dimensionPixelOffset)) : new mm.f(fValueOf, Float.valueOf(-dimensionPixelOffset));
                    animatorSet.play(ObjectAnimator.ofFloat(linearLayout, (Property<LinearLayout, Float>) property, ((Number) fVar.f17966e).floatValue(), ((Number) fVar.f17967h).floatValue()));
                    animatorSet.addListener(new h(linearLayout, zBooleanValue));
                    animatorSet.setDuration(250L);
                    animatorSet.start();
                    iVar2.f24465r = 0;
                }
                break;
            default:
                if (gi.k.d(bool, Boolean.TRUE)) {
                    v0 v0Var = (v0) obj2;
                    v0Var.e().x();
                    ((fd.b) obj).f(v0Var.e().f7150x, v0Var.e().f7146s);
                    cd.g gVar = v0Var.e().f7146s;
                    v0Var.h(gVar != null ? gVar.f4550f : 0, 0);
                    int i11 = v0Var.e().f7145r;
                    cd.g gVar2 = v0Var.e().f7146s;
                    LogTagBuildersKt.info(v0Var, "update done. Id=" + i11 + " currentPage is " + (gVar2 != null ? gVar2.f4550f : 0));
                    if (v0Var.d().f7120h == v0Var.getHoneyData().getId()) {
                        LogTagBuildersKt.info(v0Var, "Id=" + v0Var.e().f7145r + " reopenStackedWidgetEdit");
                        v0Var.f(true);
                    }
                }
                break;
        }
    }

    public final List invoke(List list) {
        int i6 = this.f18e;
        Object obj = this.f19h;
        Object obj2 = this.f20i;
        switch (i6) {
            case 0:
                gi.k.m(list, "input");
                ArrayList arrayListA = ((AllSelectStrategy) obj2).convertAppInfoDataTask.a(list);
                Comparator comparator = (Comparator) obj;
                ArrayList arrayList = new ArrayList();
                arrayList.addAll(arrayListA);
                if (comparator != null) {
                    nm.k.w0(arrayList, comparator);
                }
                return arrayList;
            case 1:
                gi.k.m(list, "input");
                ArrayList arrayListA2 = ((AppItemStrategy) obj2).convertAppInfoDataTask.a(list);
                Comparator comparator2 = (Comparator) obj;
                ArrayList arrayList2 = new ArrayList();
                arrayList2.addAll(arrayListA2);
                if (comparator2 != null) {
                    nm.k.w0(arrayList2, comparator2);
                }
                return arrayList2;
            case 2:
                gi.k.m(list, "input");
                ArrayList arrayListA3 = ((LimitedSelectStrategy) obj2).convertAppInfoDataTask.a(list);
                Comparator comparator3 = (Comparator) obj;
                ArrayList arrayList3 = new ArrayList();
                arrayList3.addAll(arrayListA3);
                if (comparator3 != null) {
                    nm.k.w0(arrayList3, comparator3);
                }
                return arrayList3;
            default:
                gi.k.m(list, "input");
                ArrayList arrayListA4 = ((SingleSelectStrategy) obj2).convertAppInfoDataTask.a(list);
                Comparator comparator4 = (Comparator) obj;
                ArrayList arrayList4 = new ArrayList();
                arrayList4.addAll(arrayListA4);
                if (comparator4 != null) {
                    nm.k.w0(arrayList4, comparator4);
                }
                return arrayList4;
        }
    }

    public final void invoke(View view) {
        int i6 = this.f18e;
        Object obj = this.f19h;
        Object obj2 = this.f20i;
        switch (i6) {
            case 27:
                gi.k.m(view, "it");
                ee.b bVar = (ee.b) obj2;
                if (bVar.f9705a.size() == 1) {
                    se.j jVar = (se.j) obj;
                    jVar.f22496q.invoke(Integer.valueOf(jVar.getBindingAdapterPosition()), new se.g(jVar, bVar, 0));
                } else {
                    ((se.j) obj).f22502x.performClick();
                }
                break;
            case 28:
                gi.k.m(view, "it");
                ee.b bVar2 = (ee.b) obj2;
                if (bVar2.f9705a.size() == 1) {
                    n nVar = (n) obj;
                    nVar.w.b(bVar2, nVar.f22512o, TaskSceneExtensionKt.isFreeFormStyle(TaskSceneExtensionKt.getWindowingMode(bVar2.f9705a), bVar2.f9708d, nVar.v()), new se.f(2, nVar.f22519v), false);
                } else {
                    ((n) obj).f22519v.performClick();
                }
                break;
            default:
                gi.k.m(view, "it");
                ee.b bVar3 = (ee.b) obj2;
                if (bVar3.f9705a.size() == 1) {
                    w wVar = (w) obj;
                    wVar.f22549x.b(bVar3, wVar.f22541o, TaskSceneExtensionKt.isFreeFormStyle(TaskSceneExtensionKt.getWindowingMode(bVar3.f9705a), bVar3.f9708d, wVar.v()), new se.f(3, wVar.w), false);
                } else {
                    ((w) obj).w.performClick();
                }
                break;
        }
    }

    /* JADX WARN: Code duplicated, block: B:127:0x0356  */
    /* JADX WARN: Code duplicated, block: B:85:0x027d  */
    @Override // um.c
    public final Object invoke(Object obj) {
        mm.n nVar = mm.n.f17980a;
        int i6 = this.f18e;
        boolean z2 = false;
        p2.c cVar = null;
        Object obj2 = this.f19h;
        Object obj3 = this.f20i;
        switch (i6) {
            case 0:
                return invoke((List) obj);
            case 1:
                return invoke((List) obj);
            case 2:
                return invoke((List) obj);
            case 3:
                return invoke((List) obj);
            case 4:
                n2.d dVar = (n2.d) obj;
                gi.k.m(dVar, "appInfoData");
                b2.b bVar = (b2.b) obj3;
                p2.c cVar2 = (p2.c) bVar.f3621a.get(dVar.f());
                if (cVar2 != null) {
                    n2.d dVar2 = cVar2.f19581a;
                    if (dVar2 == dVar) {
                        cVar = cVar2;
                    } else if (!dVar2.equals(dVar)) {
                        Drawable icon = dVar.getIcon();
                        if (icon == null) {
                            icon = cVar2.getIcon();
                        }
                        dVar.setIcon(icon);
                        String label = dVar.getLabel();
                        if (label == null) {
                            label = cVar2.getLabel();
                        }
                        dVar.setLabel(label);
                        SelectableItem selectableItem = cVar2.f19583c;
                        AppDataSelectableItem appDataSelectableItem = selectableItem instanceof AppDataSelectableItem ? (AppDataSelectableItem) selectableItem : null;
                        if (appDataSelectableItem != null) {
                            appDataSelectableItem.updateBase(dVar);
                        }
                        cVar2.f19586f.update(dVar);
                        l2.b bVar2 = cVar2.f19582b;
                        bVar2.f16674e.f2320a = dVar;
                        cVar2 = new p2.c(dVar, bVar2, cVar2.f19583c, cVar2.f19584d, cVar2.f19585e);
                        cVar = cVar2;
                    }
                    if (cVar == null) {
                        cVar = (p2.c) ((um.c) obj2).invoke(dVar);
                    }
                } else {
                    cVar = (p2.c) ((um.c) obj2).invoke(dVar);
                }
                bVar.f3621a.put(dVar.f(), cVar);
                return cVar;
            case 5:
                um.c cVar3 = (um.c) obj;
                gi.k.m(cVar3, "createAppInfoViewDatas");
                return new b2.e(cVar3, (um.c) obj3, (um.e) obj2);
            case 6:
                ((Boolean) obj).booleanValue();
                if (gi.k.d((SelectableItem) obj3, ((z) obj2).f16619e)) {
                    return Boolean.FALSE;
                }
                return Boolean.TRUE;
            case 7:
                invoke(((Boolean) obj).booleanValue());
                return nVar;
            case 8:
                invoke(((Boolean) obj).booleanValue());
                return nVar;
            case 9:
                invoke(((Boolean) obj).booleanValue());
                return nVar;
            case 10:
            default:
                invoke((View) obj);
                return nVar;
            case 11:
                CancellationSignal cancellationSignal = (CancellationSignal) obj3;
                gi.k.m(cancellationSignal, "cancellationSignal");
                cancellationSignal.cancel();
                Job.DefaultImpls.cancel$default((Job) obj2, (CancellationException) null, 1, (Object) null);
                return nVar;
            case 12:
                File file = (File) obj;
                gi.k.l(file, "it");
                ((Bundle) obj3).putByteArray("vcf_byte_array", ((q0) obj2).n(file));
                return nVar;
            case 13:
                ItemData itemData = (ItemData) obj;
                gi.k.m(itemData, "it");
                MultiDisplayPosition multiDisplayPosition = itemData.getMultiDisplayPosition();
                if (multiDisplayPosition != null) {
                    List list = (List) obj2;
                    if (((List) obj3).contains(Integer.valueOf(multiDisplayPosition.getContainerId())) && list.contains(Integer.valueOf(itemData.getContainerId()))) {
                        z2 = true;
                    }
                } else {
                    z2 = true;
                }
                return Boolean.valueOf(z2);
            case 14:
                invoke(((Boolean) obj).booleanValue());
                return nVar;
            case 15:
                MultiSelectMode multiSelectMode = (MultiSelectMode) obj;
                ga.c cVar4 = (ga.c) obj3;
                cVar4.f12092h.setMultiSelectMode(multiSelectMode.getVisibility());
                LogTagBuildersKt.info((y1) obj2, "setMultiSelectMode() visibility: " + multiSelectMode.getVisibility());
                boolean visibility = multiSelectMode.getVisibility();
                ApplistFastRecyclerView applistFastRecyclerView = cVar4.f12092h;
                if (visibility) {
                    applistFastRecyclerView.updateCellLayoutAlphaInSelectMode(false);
                } else {
                    applistFastRecyclerView.updateCellLayoutAlphaInSelectMode(true);
                }
                return nVar;
            case 16:
                a((ha.e) obj);
                return nVar;
            case 17:
                a((ha.e) obj);
                return nVar;
            case 18:
                String str = (String) obj;
                gi.k.m(str, "it");
                ((ab.i) obj3).f336i.deleteItem((ItemData) obj2, "invalid deep shortcut in folder(" + str + ")");
                return nVar;
            case 19:
                invoke(((Boolean) obj).booleanValue());
                return nVar;
            case 20:
                invoke(((Boolean) obj).booleanValue());
                return nVar;
            case 21:
                cb.n nVar2 = (cb.n) obj;
                gi.k.m(nVar2, ParserConstants.TAG_ITEM);
                i0 i0Var = (i0) obj3;
                LogTagBuildersKt.info(i0Var, "Package shortcut updated: " + nVar2 + " " + i0Var.d0());
                i0Var.R().b(nVar2, i0Var.f13069i);
                ((v) obj2).f16615e = true;
                return nVar;
            case 22:
                pb.g gVar = (pb.g) obj;
                l lVar = (l) obj3;
                LogTagBuildersKt.info(lVar, "history item update " + lVar.a().f6864v.size());
                Integer num = (Integer) lVar.a().G.getValue();
                if (num != null && num.intValue() == 1) {
                    kb.a aVar = (kb.a) obj2;
                    t1 itemAnimator = aVar.f16434e.getItemAnimator();
                    if (itemAnimator != null && itemAnimator.j()) {
                        z2 = true;
                    }
                    HistoryRecyclerView historyRecyclerView = aVar.f16434e;
                    if (z2) {
                        LogTagBuildersKt.info(lVar, "Cancel item animation.");
                        t1 itemAnimator2 = historyRecyclerView.getItemAnimator();
                        if (itemAnimator2 != null) {
                            itemAnimator2.g();
                        }
                    }
                    ArrayList arrayListG0 = m.G0(new ArrayList(lVar.a().f6864v));
                    int iB = lVar.a().b();
                    if (gi.k.d(gVar.f19949a, "RecentCountDecreased")) {
                        LogTagBuildersKt.info(lVar, "Max count is decreased. set ItemAnimator to Null");
                        historyRecyclerView.setItemAnimator(null);
                    }
                    nb.f fVar = lVar.f18162k;
                    if (fVar != null) {
                        fVar.f18145p = iB;
                        fVar.b(m.W0(lVar.a().f6864v));
                        MutableStateFlow state = HoneySharedDataKt.getState(lVar.f18158e, "HistoryCount");
                        if (state != null) {
                            state.setValue(Integer.valueOf(Math.min(iB, arrayListG0.size())));
                        }
                        BuildersKt__Builders_commonKt.launch$default(lVar.getHoneyPotScope(), null, null, new nb.i(aVar, lVar, null), 3, null);
                    } else {
                        gi.k.Z("historyAdapter");
                        throw null;
                    }
                }
                return nVar;
            case 23:
                b((Boolean) obj);
                return nVar;
            case 24:
                b((Boolean) obj);
                return nVar;
            case 25:
                od.a aVar2 = (od.a) obj;
                if (aVar2 == null) {
                    LogTagBuildersKt.warn((kd.d) obj3, "item removed due to item null");
                    return Boolean.TRUE;
                }
                AppItem appItem = aVar2.f18927a;
                ComponentName componentName = appItem.getComponent().getComponentName();
                if (gi.k.d(componentName.getPackageName(), ((ComponentKey) obj2).getComponentName().getPackageName())) {
                    LogTagBuildersKt.info((kd.d) obj3, "item removed by filter - " + componentName.getPackageName());
                    return Boolean.TRUE;
                }
                kd.d dVar3 = (kd.d) obj3;
                ld.b bVar3 = dVar3.f16461k;
                bVar3.getClass();
                if (m.Z0(new HashSet((HashSet) bVar3.f16848n.f16786i)).contains(appItem.getComponent().getPackageName())) {
                    LogTagBuildersKt.info(dVar3, "item removed by SSecure MaskedApp - " + appItem.getComponent().getPackageName());
                    return Boolean.TRUE;
                }
                return Boolean.FALSE;
            case 26:
                UsageStats usageStats = (UsageStats) obj;
                gi.k.m(usageStats, "stat");
                if (((ToIntFunction) obj3).applyAsInt(usageStats) >= 1 && !((c0) obj2).f17753j.contains(usageStats.getPackageName())) {
                    z2 = true;
                }
                return Boolean.valueOf(z2);
            case 27:
                invoke((View) obj);
                return nVar;
            case 28:
                invoke((View) obj);
                return nVar;
        }
    }

    public final void invoke(boolean z2) {
        int i6 = this.f18e;
        boolean z3 = false;
        Object obj = this.f19h;
        Object obj2 = this.f20i;
        switch (i6) {
            case 7:
                p2.h hVar = (p2.h) obj2;
                if (!TextUtils.isEmpty(((p2.c) hVar).m()) && ((ComposableTitleViewHolder) obj).getSubLabelShowState(hVar)) {
                    z3 = true;
                }
                ComposableTitleViewHolder composableTitleViewHolder = (ComposableTitleViewHolder) obj;
                int layoutId = composableTitleViewHolder.getLayoutId(z3);
                if (composableTitleViewHolder.currentLayoutId != layoutId) {
                    composableTitleViewHolder.currentLayoutId = layoutId;
                    composableTitleViewHolder.adjustLayout(z3);
                }
                break;
            case 8:
                f0 f0Var = ((m2.e) obj2).f17404a;
                if (f0Var != null) {
                    n2.c cVar = ((o2.a) obj).f18536a;
                    androidx.picker.widget.b bVar = ((u) f0Var.f2600e).f2776n;
                    if (bVar != null) {
                        bVar.a(cVar, z2);
                    }
                }
                break;
            case 9:
                f0 f0Var2 = ((m2.e) obj2).f17404a;
                if (f0Var2 != null) {
                    n2.c cVar2 = (n2.c) obj;
                    androidx.picker.widget.b bVar2 = ((u) f0Var2.f2600e).f2776n;
                    if (bVar2 != null) {
                        bVar2.a(cVar2, z2);
                    }
                }
                break;
            case 14:
                if (z2) {
                    ((SwitchPreferenceCompat) obj2).X(true);
                    CategoryPreferenceFragment categoryPreferenceFragment = (CategoryPreferenceFragment) obj;
                    int i10 = CategoryPreferenceFragment.G;
                    categoryPreferenceFragment.x((SwitchPreferenceCompat) categoryPreferenceFragment.t().Y("all_apps"));
                    categoryPreferenceFragment.u().setSearchableEnable("WEB_SEARCH", true);
                }
                break;
            case 19:
                o0 o0Var = (o0) obj2;
                LogTagBuildersKt.info(o0Var, "onDataChanged loaded:" + z2 + " " + o0Var.n().d0());
                if (z2) {
                    o0Var.v(false);
                }
                um.a aVar = (um.a) obj;
                if (aVar != null) {
                    aVar.mo181invoke();
                }
                break;
            default:
                if (z2) {
                    ((LockOperator) ((m0) obj2).f15039j).unLockFolderChildren((List) obj);
                }
                break;
        }
    }
}
