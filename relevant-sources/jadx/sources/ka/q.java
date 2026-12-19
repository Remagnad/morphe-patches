package ka;

import android.animation.AnimatorSet;
import android.content.ComponentName;
import android.content.Context;
import android.graphics.Rect;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import androidx.databinding.DataBindingUtil;
import androidx.databinding.ObservableArrayList;
import androidx.databinding.ViewDataBinding;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.MutableLiveData;
import androidx.recyclerview.widget.t2;
import com.android.systemui.shared.launcher.ViewCompat;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.AccessibilityUtils;
import com.honeyspace.common.utils.OverlayAppsHelper;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyActionController;
import com.honeyspace.sdk.HoneyData;
import com.honeyspace.sdk.HoneyScreen;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.ItemSearchable;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.quickoption.PopupAnchorInfo;
import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.FolderOption;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.IconState;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.sdk.source.entity.ModelItemSupplier;
import com.honeyspace.sdk.transition.CloseTarget;
import com.honeyspace.sdk.transition.SearchableView;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.CellLayout;
import com.honeyspace.ui.common.FastRecyclerView;
import com.honeyspace.ui.common.FastRecyclerViewKeyListener;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.common.iconview.LiveIconSupplier;
import com.honeyspace.ui.common.universalswitch.UniversalSwitchAction;
import com.honeyspace.ui.common.universalswitch.UniversalSwitchEvent;
import com.honeyspace.ui.common.universalswitch.UniversalSwitchInfo;
import com.honeyspace.ui.common.universalswitch.UniversalSwitchOperable;
import com.honeyspace.ui.common.util.VibratorUtil;
import com.honeyspace.ui.honeypots.applist.presentation.ApplistCellLayout;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class q extends FastRecyclerView.FastRecyclerViewAdapter implements ma.c {
    public final mm.j A;
    public UniversalSwitchAction B;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f16328e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ApplistViewModel f16329h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final HoneyPot f16330i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final LifecycleOwner f16331j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final QuickOptionUtil f16332k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final CoroutineScope f16333l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final HoneySharedData f16334m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final String f16335n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final ArrayList f16336o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final ArrayList f16337p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final ArrayList f16338q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final String f16339r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final la.a f16340s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final la.b f16341t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final HashMap f16342u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final HashMap f16343v;
    public final boolean w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final k f16344x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final i f16345y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final FastRecyclerViewKeyListener f16346z;

    public q(Context context, ApplistViewModel applistViewModel, HoneyPot honeyPot, LifecycleOwner lifecycleOwner, HoneyActionController honeyActionController, QuickOptionUtil quickOptionUtil, CoroutineScope coroutineScope, HoneySharedData honeySharedData, VibratorUtil vibratorUtil, AccessibilityUtils accessibilityUtils) {
        gi.k.m(context, "context");
        gi.k.m(applistViewModel, "viewModel");
        gi.k.m(honeyPot, "parentHoney");
        gi.k.m(lifecycleOwner, "applistPotLifeCycle");
        gi.k.m(quickOptionUtil, "quickOptionUtil");
        gi.k.m(coroutineScope, "scope");
        gi.k.m(honeySharedData, "honeySharedData");
        gi.k.m(vibratorUtil, "vibratorUtil");
        gi.k.m(accessibilityUtils, "accessibilityUtils");
        this.f16328e = context;
        this.f16329h = applistViewModel;
        this.f16330i = honeyPot;
        this.f16331j = lifecycleOwner;
        this.f16332k = quickOptionUtil;
        this.f16333l = coroutineScope;
        this.f16334m = honeySharedData;
        this.f16335n = "AppListFastRecyclerViewAdapter";
        this.f16336o = new ArrayList();
        this.f16337p = new ArrayList();
        ArrayList arrayList = new ArrayList();
        this.f16338q = arrayList;
        String type = honeyPot.getRoot().getType();
        this.f16339r = type;
        this.f16342u = new HashMap();
        this.f16343v = new HashMap();
        this.w = gi.k.d(type, HoneyType.OVERLAY_APPS.getType());
        k kVar = new k(this);
        this.f16344x = kVar;
        i iVar = new i(this);
        this.f16345y = iVar;
        this.f16346z = new FastRecyclerViewKeyListener();
        this.A = gi.k.G(new c(this, 1));
        this.B = new p(this);
        ObservableArrayList observableArrayList = applistViewModel.D;
        observableArrayList.addOnListChangedCallback(kVar);
        applistViewModel.f6655h0 = this;
        applistViewModel.f6684r0.addOnListChangedCallback(iVar);
        Iterator<T> it = observableArrayList.iterator();
        while (it.hasNext()) {
            arrayList.add((ha.e) it.next());
        }
        String str = this.f16339r;
        if (gi.k.d(str, HoneyType.APP_SCREEN.getType())) {
            this.f16340s = new la.c(this.f16329h, this.f16338q, this.f16330i, honeyActionController);
            this.f16341t = new la.h(this.f16329h, this.f16338q, this.f16336o, this.f16332k, this.f16330i, vibratorUtil);
        } else if (gi.k.d(str, HoneyType.OVERLAY_APPS.getType())) {
            this.f16340s = new la.i(this.f16328e, this.f16329h);
            this.f16341t = new la.l(this.f16328e, this.f16329h, this.f16333l, this.f16334m);
        }
        this.f16346z.getCurrentState().setValue(this.f16329h.f6695v0);
        this.f16346z.addTabKeyCallback(new c(this, 0));
    }

    public static List s(List list, boolean z2) {
        ArrayList arrayList = new ArrayList(cn.n.u0(list, 10));
        Iterator it = list.iterator();
        while (it.hasNext()) {
            ha.e eVar = (ha.e) it.next();
            arrayList.add(new ha.l(eVar.c().getId(), eVar.d(), eVar.e(), z2));
        }
        return nm.m.W0(arrayList);
    }

    public final Honey a(ha.e eVar) {
        Object next;
        gi.k.m(eVar, ParserConstants.TAG_ITEM);
        Iterator<T> it = this.f16330i.getHoneys().iterator();
        while (it.hasNext()) {
            next = it.next();
            HoneyData data = ((Honey) next).getData();
            boolean z2 = false;
            if (data != null && data.getId() == eVar.c().getId()) {
                z2 = true;
            }
            if (z2) {
                return (Honey) next;
            }
        }
        next = null;
        return (Honey) next;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final void addPage(t2 t2Var, int i6) {
        d dVar = (d) t2Var;
        gi.k.m(dVar, "holder");
        LogTagBuildersKt.info(this, "addPage " + i6);
        this.f16336o.add(i6, dVar.f16242e);
        this.f16337p.add(i6, dVar);
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final void bindEmptyViewHolder(t2 t2Var, int i6) {
        d dVar = (d) t2Var;
        gi.k.m(dVar, "holder");
        ga.a aVar = dVar.f16242e;
        aVar.getClass();
        aVar.f12086e.requestLayout();
        LogTagBuildersKt.info(this, "onBindViewHolder " + i6);
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final void bindViewHolder(t2 t2Var, int i6) {
        d dVar = (d) t2Var;
        gi.k.m(dVar, "holder");
        ga.a aVar = dVar.f16242e;
        aVar.getClass();
        ApplistCellLayout applistCellLayout = aVar.f12086e;
        gi.k.l(applistCellLayout, "holder.binding.cellLayout");
        ArrayList arrayList = this.f16338q;
        ArrayList arrayList2 = new ArrayList();
        for (Object obj : arrayList) {
            if (((ha.e) obj).d() == i6) {
                arrayList2.add(obj);
            }
        }
        Iterator it = arrayList2.iterator();
        while (it.hasNext()) {
            g(applistCellLayout, (ha.e) it.next());
        }
        applistCellLayout.requestLayout();
        LogTagBuildersKt.info(this, "onBindViewHolder " + i6);
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final t2 createViewHolder(ViewGroup viewGroup, int i6) {
        gi.k.m(viewGroup, "parent");
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(viewGroup.getContext());
        int i10 = ga.a.f12085i;
        ga.a aVar = (ga.a) ViewDataBinding.inflateInternal(layoutInflaterFrom, R.layout.applist_cell_layout, viewGroup, false, DataBindingUtil.getDefaultComponent());
        ApplistViewModel applistViewModel = this.f16329h;
        aVar.c(applistViewModel);
        int i11 = applistViewModel.f6660j0;
        int i12 = applistViewModel.f6663k0;
        ApplistCellLayout applistCellLayout = aVar.f12086e;
        applistCellLayout.setGridSize(i11, i12);
        CommonSettingsDataSource commonSettingsDataSource = (CommonSettingsDataSource) this.A.getValue();
        gi.k.m(commonSettingsDataSource, "commonSettingsDataSource");
        applistCellLayout.f6588h = applistViewModel;
        applistCellLayout.f6589i = commonSettingsDataSource;
        aVar.setLifecycleOwner(this.f16331j);
        return new d(aVar);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    public final View d(ha.e eVar) {
        IconStyle iconStyle;
        IconItem iconItemC = eVar.c();
        gi.k.k(iconItemC, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
        AppItem appItem = (AppItem) iconItemC;
        ApplistViewModel applistViewModel = this.f16329h;
        appItem.setMultiSelectMode(applistViewModel.f0);
        int i6 = 2;
        Object[] objArr = new Object[2];
        objArr[0] = ItemType.APP.getValue();
        ha.q qVar = (ha.q) applistViewModel.J().getValue();
        appItem.setStyle(new MutableLiveData<>((qVar == null || (iconStyle = qVar.f12999r) == null) ? null : iconStyle.copy((32766 & 1) != 0 ? iconStyle.iconSize : 0, (32766 & 2) != 0 ? iconStyle.hideLabel : false, (32766 & 4) != 0 ? iconStyle.orientation : 0, (32766 & 8) != 0 ? iconStyle.maxLine : 0, (32766 & 16) != 0 ? iconStyle.textColor : 0, (32766 & 32) != 0 ? iconStyle.drawablePadding : 0, (32766 & 64) != 0 ? iconStyle.textSize : 0.0f, (32766 & 128) != 0 ? iconStyle.hideBadge : false, (32766 & 256) != 0 ? iconStyle.shadowRadius : 0.0f, (32766 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? iconStyle.shadowDx : 0.0f, (32766 & 1024) != 0 ? iconStyle.shadowDy : 0.0f, (32766 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0 ? iconStyle.shadowColor : 0, (32766 & AppTransitionParams.TransitionParams.FLAG_SCALE) != 0 ? iconStyle.iconPadding : null, (32766 & AppTransitionParams.TransitionParams.FLAG_CROP) != 0 ? iconStyle.adjustIconSize : false, (32766 & AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON) != 0 ? iconStyle.applyThemeLabel : false)));
        int i10 = 1;
        objArr[1] = appItem;
        ArrayList arrayListQ = uh.a.Q(objArr);
        n(eVar);
        Honey honeyCreateHoney$default = HoneyPot.createHoney$default(this.f16330i, null, HoneyType.APPICON.getType(), appItem.getId(), arrayListQ, 1, null);
        boolean z2 = this.w;
        if (z2) {
            this.f16343v.put(appItem.getComponent(), honeyCreateHoney$default);
        }
        if (honeyCreateHoney$default == null) {
            LogTagBuildersKt.info(this, "HoneyIcon is null...");
            return null;
        }
        View view = honeyCreateHoney$default.getView();
        LiveIconSupplier.Companion.attach(appItem, view);
        if (z2 && IconState.Companion.isPromisedState(appItem.getIconState().getValue())) {
            view.setClickable(false);
            view.setEnabled(false);
        }
        view.setOnClickListener(new androidx.picker.widget.o(this, eVar, 4, appItem));
        view.setOnLongClickListener(new a(this, eVar, i10));
        view.setOnTouchListener(new b(this, appItem, i10, eVar));
        view.setOnKeyListener(this.f16346z);
        if ((view instanceof UniversalSwitchOperable) && !z2) {
            ((UniversalSwitchOperable) view).setUniversalSwitchInfo(new UniversalSwitchInfo(eVar, appItem.getComponent().getComponentName(), "App", new c(this, i6), this.B, this.f16330i));
        }
        return view;
    }

    @Override // ma.c
    public final void e() {
        h();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final View f(ha.e eVar) {
        int i6;
        IconStyle iconStyle;
        IconItem iconItemC = eVar.c();
        gi.k.k(iconItemC, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.FolderItem");
        FolderItem folderItem = (FolderItem) iconItemC;
        ApplistViewModel applistViewModel = this.f16329h;
        folderItem.setMultiSelectMode(applistViewModel.f0);
        Object[] objArr = new Object[2];
        int i10 = 0;
        objArr[0] = ItemType.FOLDER.getValue();
        ha.q qVar = (ha.q) applistViewModel.J().getValue();
        folderItem.setStyle(new MutableLiveData<>((qVar == null || (iconStyle = qVar.f12999r) == null) ? null : iconStyle.copy((32766 & 1) != 0 ? iconStyle.iconSize : 0, (32766 & 2) != 0 ? iconStyle.hideLabel : false, (32766 & 4) != 0 ? iconStyle.orientation : 0, (32766 & 8) != 0 ? iconStyle.maxLine : 0, (32766 & 16) != 0 ? iconStyle.textColor : 0, (32766 & 32) != 0 ? iconStyle.drawablePadding : 0, (32766 & 64) != 0 ? iconStyle.textSize : 0.0f, (32766 & 128) != 0 ? iconStyle.hideBadge : false, (32766 & 256) != 0 ? iconStyle.shadowRadius : 0.0f, (32766 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? iconStyle.shadowDx : 0.0f, (32766 & 1024) != 0 ? iconStyle.shadowDy : 0.0f, (32766 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0 ? iconStyle.shadowColor : 0, (32766 & AppTransitionParams.TransitionParams.FLAG_SCALE) != 0 ? iconStyle.iconPadding : null, (32766 & AppTransitionParams.TransitionParams.FLAG_CROP) != 0 ? iconStyle.adjustIconSize : false, (32766 & AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON) != 0 ? iconStyle.applyThemeLabel : false)));
        AppScreen.Normal normal = AppScreen.Normal.INSTANCE;
        h hVar = new h(this, folderItem);
        int i11 = 3;
        if (gi.k.d(this.f16339r, HoneyType.OVERLAY_APPS.getType())) {
            i6 = OverlayAppsHelper.INSTANCE.getMode() == 1 ? 4 : 3;
        } else {
            i6 = 1;
        }
        objArr[1] = new FolderOption(folderItem, normal, hVar, i6, null, ((Boolean) applistViewModel.G.getValue()).booleanValue(), false, 80, null);
        List listP = uh.a.P(objArr);
        n(eVar);
        Honey honeyCreateHoney$default = HoneyPot.createHoney$default(this.f16330i, null, HoneyType.FOLDER.getType(), folderItem.getId(), listP, 1, null);
        if (honeyCreateHoney$default == null) {
            LogTagBuildersKt.info(this, "HoneyIcon is null...");
            return null;
        }
        View view = honeyCreateHoney$default.getView();
        view.setOnLongClickListener(new a(this, eVar, i10));
        view.setOnTouchListener(new b(this, folderItem, i10, eVar));
        view.setOnKeyListener(this.f16346z);
        if ((view instanceof UniversalSwitchOperable) && !this.w) {
            ((UniversalSwitchOperable) view).setUniversalSwitchInfo(new UniversalSwitchInfo(eVar, null, UniversalSwitchEvent.TYPE_APPS_FOLDER, new c(this, i11), this.B, this.f16330i));
        }
        return view;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r3v0 */
    /* JADX WARN: Type inference failed for: r3v1, types: [android.view.View] */
    /* JADX WARN: Type inference failed for: r3v2 */
    /* JADX WARN: Type inference failed for: r3v3 */
    /* JADX WARN: Type inference failed for: r3v7 */
    /* JADX WARN: Type inference failed for: r3v8 */
    /* JADX WARN: Type inference failed for: r3v9 */
    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final CloseTarget.Value findCloseTarget(ModelItemSupplier modelItemSupplier, an.c cVar) {
        gi.k.m(modelItemSupplier, "targetItem");
        gi.k.m(cVar, "pageList");
        ComponentName componentName = modelItemSupplier instanceof ha.c ? ((ha.c) modelItemSupplier).f12930e.getComponent().getComponentName() : null;
        Iterator it = cVar.iterator();
        ?? r10 = 0;
        while (it.hasNext()) {
            ApplistCellLayout applistCellLayout = ((ga.a) this.f16336o.get(((nm.t) it).a())).f12086e;
            gi.k.l(applistCellLayout, "pageItems[currentPage].cellLayout");
            int childCount = applistCellLayout.getChildCount();
            for (int i6 = 0; i6 < childCount; i6++) {
                KeyEvent.Callback childAt = applistCellLayout.getChildAt(i6);
                gi.k.l(childAt, "getChildAt(index)");
                r10 = r10;
                if (childAt instanceof SearchableView) {
                    SearchableView searchableView = (SearchableView) childAt;
                    r10 = r10;
                    if (searchableView.getItemId() == modelItemSupplier.getItem().getId()) {
                        LogTagBuildersKt.info(this, "findCloseTarget : " + searchableView.getItemId() + ", " + componentName);
                        r10 = childAt;
                    }
                }
            }
        }
        if (r10 != 0) {
            return new CloseTarget.Value(r10, componentName, false, 4, null);
        }
        return null;
    }

    public final void g(ApplistCellLayout applistCellLayout, ha.e eVar) {
        IconItem iconItemC = eVar.c();
        boolean z2 = iconItemC instanceof AppItem;
        View viewF = null;
        View viewD = null;
        boolean z3 = this.w;
        if (!z2) {
            if (!(iconItemC instanceof FolderItem)) {
                LogTagBuildersKt.errorInfo(this, "invalid type");
                return;
            }
            if (z3) {
                HashMap map = this.f16342u;
                IconItem iconItemC2 = eVar.c();
                gi.k.k(iconItemC2, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.FolderItem");
                View viewF2 = (View) map.get(Integer.valueOf(((FolderItem) iconItemC2).getId()));
                if (viewF2 != null) {
                    ViewExtensionKt.removeFromParent(viewF2);
                } else {
                    viewF2 = f(eVar);
                    if (viewF2 != null) {
                        ViewExtensionKt.removeFromParent(viewF2);
                        IconItem iconItemC3 = eVar.c();
                        gi.k.k(iconItemC3, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.FolderItem");
                        map.put(Integer.valueOf(((FolderItem) iconItemC3).getId()), viewF2);
                    }
                }
                viewF = viewF2;
            } else {
                viewF = f(eVar);
            }
            if (viewF != null) {
                try {
                    applistCellLayout.addItem(viewF, eVar.e());
                    return;
                } catch (IllegalStateException e3) {
                    LogTagBuildersKt.errorInfo(this, "FolderItem IllegalStateException " + ((Object) eVar.c().getLabel().getValue()) + " " + e3);
                    return;
                }
            }
            return;
        }
        if (z3) {
            HashMap map2 = this.f16343v;
            IconItem iconItemC4 = eVar.c();
            gi.k.k(iconItemC4, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
            Honey honey = (Honey) map2.get(((AppItem) iconItemC4).getComponent());
            if (honey != null) {
                IconItem iconItemC5 = eVar.c();
                gi.k.k(iconItemC5, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                AppItem appItem = (AppItem) iconItemC5;
                HoneyData data = honey.getData();
                if (data != null) {
                    List<Object> data2 = data.getData();
                    Object obj = data2 != null ? data2.get(1) : null;
                    IconItem iconItem = obj instanceof IconItem ? (IconItem) obj : null;
                    if (iconItem != null) {
                        iconItem.setContrastWord(appItem.getContrastWord());
                    }
                    honey.updateData(data);
                }
                map2.put(appItem.getComponent(), honey);
                viewD = honey.getView();
                ViewExtensionKt.removeFromParent(viewD);
            } else {
                View viewD2 = d(eVar);
                if (viewD2 != null) {
                    ViewExtensionKt.removeFromParent(viewD2);
                    viewD = viewD2;
                }
            }
        } else {
            viewD = d(eVar);
        }
        if (viewD != null) {
            if (eVar.b()) {
                ApplistViewModel applistViewModel = this.f16329h;
                applistCellLayout.addViewToCellWithAnimation(viewD, applistViewModel.f6672n0, applistViewModel.f6675o0, eVar.e());
                eVar.f();
                return;
            }
            try {
                applistCellLayout.addItem(viewD, eVar.e());
            } catch (IllegalStateException e10) {
                LogTagBuildersKt.errorInfo(this, "AppItem IllegalStateException " + ((Object) eVar.c().getLabel().getValue()) + " " + e10);
            }
        }
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final int getItemCount() {
        ArrayList arrayList = this.f16338q;
        ArrayList arrayList2 = new ArrayList(cn.n.u0(arrayList, 10));
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            arrayList2.add(Integer.valueOf(((ha.e) it.next()).d()));
        }
        return nm.m.E0(arrayList2).size();
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter, com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f16335n;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final UniversalSwitchAction getUniversalSwitchAction() {
        return this.B;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final t2 getViewHolder(int i6) {
        ArrayList arrayList = this.f16337p;
        if (i6 >= arrayList.size() || i6 < 0) {
            return null;
        }
        return (d) arrayList.get(i6);
    }

    public final void h() {
        boolean z2;
        int size = this.f16336o.size() - 1;
        while (-1 < size) {
            ArrayList arrayList = this.f16338q;
            if (!(arrayList instanceof Collection) || !arrayList.isEmpty()) {
                Iterator it = arrayList.iterator();
                do {
                    if (!it.hasNext()) {
                        z2 = true;
                        break;
                    }
                    z2 = false;
                } while (!(((ha.e) it.next()).d() == size));
            } else {
                z2 = true;
                break;
            }
            if (!z2) {
                return;
            }
            notifyRemoveViewHolder(size);
            size--;
        }
    }

    /* JADX WARN: Code duplicated, block: B:11:0x0039  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // ma.c
    public final void j(List list, List list2, boolean z2, boolean z3, boolean z9, boolean z10, um.a aVar, g1.r rVar) {
        boolean z11;
        Object next;
        gi.k.m(list, "removed");
        gi.k.m(list2, "updated");
        if (z9) {
            ApplistViewModel applistViewModel = this.f16329h;
            if (applistViewModel.M1 || this.f16330i.getHoneyScreenManager().getCurrentHoneyScreen() != HoneyScreen.Name.APPS || gi.k.c((Float) applistViewModel.f6649e0.getValue(), 0.0f)) {
                z11 = false;
            } else {
                z11 = true;
            }
        } else {
            z11 = false;
        }
        boolean z12 = z11;
        AnimatorSet animatorSet = new AnimatorSet();
        animatorSet.addListener(new m(z9, this));
        animatorSet.addListener(new l(this, list2, z3, z10, z9, aVar));
        Iterator it = list.iterator();
        while (it.hasNext()) {
            ha.e eVar = (ha.e) it.next();
            ArrayList arrayList = this.f16338q;
            Iterator it2 = arrayList.iterator();
            do {
                if (!it2.hasNext()) {
                    next = null;
                    break;
                }
                next = it2.next();
            } while (!((Boolean) rVar.invoke(eVar, (ha.e) next)).booleanValue());
            ha.e eVar2 = (ha.e) next;
            if (eVar2 != null) {
                if (z2) {
                    if (z12) {
                        Honey honeyA = a(eVar);
                        if (honeyA != null) {
                            View view = honeyA.getView();
                            IconView iconView = view instanceof IconView ? (IconView) view : null;
                            if (iconView != null) {
                                animatorSet.play(iconView.getRemoveAnimation(new r9.p(iconView, this, eVar2, honeyA, 2)));
                            }
                        }
                    } else {
                        q(eVar2);
                        n(eVar);
                    }
                }
                arrayList.remove(eVar2);
            }
        }
        if (z12) {
            animatorSet.start();
            return;
        }
        t(s(list2, z3));
        if (z10) {
            h();
        }
        if (aVar != null) {
            aVar.mo181invoke();
        }
    }

    @Override // ma.c
    public final void k(ha.e eVar, AppItem appItem) {
        gi.k.m(eVar, ParserConstants.TAG_ITEM);
        LogTagBuildersKt.info(this, "notifyLocateApp() item: " + eVar + ", itemInFolder: " + appItem);
        Honey honeyA = a(eVar);
        if (honeyA != null) {
            ItemSearchable itemSearchable = honeyA instanceof ItemSearchable ? (ItemSearchable) honeyA : null;
            if (itemSearchable != null) {
                itemSearchable.locateApp(appItem);
            }
        }
    }

    @Override // ma.c
    public final void m(List list) {
        gi.k.m(list, "positions");
        t(list);
    }

    public final void n(ha.e eVar) {
        Honey honeyA = a(eVar);
        if (honeyA != null) {
            HoneyPot.removeHoney$default(this.f16330i, honeyA, false, 2, null);
        }
    }

    @Override // ma.c
    public final void o(ha.e eVar, r9.p pVar) {
        Honey honeyA = a(eVar);
        if (honeyA != null) {
            honeyA.onDataChanged(pVar);
        }
    }

    @Override // ma.c
    public final void p() {
        h();
    }

    public final mm.n q(ha.e eVar) {
        View view;
        Honey honeyA = a(eVar);
        if (honeyA == null || (view = honeyA.getView()) == null) {
            return null;
        }
        ViewParent parent = view.getParent();
        CellLayout cellLayout = parent instanceof CellLayout ? (CellLayout) parent : null;
        if (cellLayout == null) {
            return null;
        }
        cellLayout.removeView(view);
        return mm.n.f17980a;
    }

    public final boolean r(View view, PopupAnchorInfo popupAnchorInfo) {
        if (this.w || !(view instanceof IconView) || gi.k.d(this.f16329h.f6695v0, AppScreen.Select.INSTANCE)) {
            return true;
        }
        QuickOptionUtil.DefaultImpls.showForIcon$default(this.f16332k, popupAnchorInfo, view, this.f16330i, null, false, false, 56, null);
        return true;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final void release() {
        ApplistViewModel applistViewModel = this.f16329h;
        applistViewModel.D.removeOnListChangedCallback(this.f16344x);
        applistViewModel.f6684r0.removeOnListChangedCallback(this.f16345y);
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final void removePage(int i6) {
        LogTagBuildersKt.info(this, "removePage " + i6);
        this.f16336o.remove(i6);
        this.f16337p.remove(i6);
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final void setUniversalSwitchAction(UniversalSwitchAction universalSwitchAction) {
        gi.k.m(universalSwitchAction, "<set-?>");
        this.B = universalSwitchAction;
    }

    /* JADX WARN: Code duplicated, block: B:37:0x00b2  */
    /* JADX WARN: Code duplicated, block: B:46:0x00d3  */
    /* JADX WARN: Code duplicated, block: B:48:0x00d8  */
    /* JADX WARN: Code duplicated, block: B:54:0x00f8  */
    /* JADX WARN: Code duplicated, block: B:73:0x00c3 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:76:0x0009 A[SYNTHETIC] */
    public final void t(List list) {
        int size;
        int iD;
        Object next;
        View view;
        View view2;
        Rect rect;
        ViewGroup viewGroup;
        boolean z2;
        boolean z3;
        ha.e eVar;
        ArrayList<f> arrayList = new ArrayList();
        Iterator it = list.iterator();
        while (it.hasNext()) {
            ha.l lVar = (ha.l) it.next();
            Iterator it2 = this.f16338q.iterator();
            do {
                if (!it2.hasNext()) {
                    next = null;
                    break;
                } else {
                    next = it2.next();
                    eVar = (ha.e) next;
                }
            } while (!(eVar.c().getId() == lVar.f12950a && !(eVar.e() == lVar.f12952c && eVar.d() == lVar.f12951b)));
            ha.e eVar2 = (ha.e) next;
            if (eVar2 != null) {
                ApplistViewModel applistViewModel = this.f16329h;
                if (!applistViewModel.f6664k1) {
                    Honey honeyA = a(eVar2);
                    if (honeyA != null) {
                        view2 = honeyA.getView();
                    } else {
                        view = null;
                    }
                    if (view != null) {
                        rect = new Rect();
                        view.getDrawingRect(rect);
                        ViewParent parent = view.getParent();
                        viewGroup = parent instanceof ViewGroup ? (ViewGroup) parent : null;
                        if (viewGroup != null) {
                            viewGroup.offsetDescendantRectToMyCoords(view, rect);
                        }
                        ViewExtensionKt.removeFromParent(view);
                        z2 = lVar.f12953d;
                        if (eVar2.d() == lVar.f12951b && gi.k.d(applistViewModel.f6667l1, PreferenceDataSource.SortType.ALPHABETIC_GRID.name())) {
                            z3 = false;
                        } else {
                            z3 = z2;
                        }
                        eVar2.g(lVar.f12951b);
                        eVar2.h(lVar.f12952c);
                        arrayList.add(new f(view, eVar2, rect.centerX(), rect.centerY(), z3));
                    }
                } else if (eVar2.c() instanceof AppItem) {
                    HashMap map = this.f16343v;
                    IconItem iconItemC = eVar2.c();
                    gi.k.k(iconItemC, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                    Honey honey = (Honey) map.get(((AppItem) iconItemC).getComponent());
                    if (honey == null || (view2 = honey.getView()) == null) {
                        Honey honeyA2 = a(eVar2);
                        if (honeyA2 != null) {
                            view2 = honeyA2.getView();
                        } else {
                            view2 = null;
                        }
                    }
                } else {
                    HashMap map2 = this.f16342u;
                    IconItem iconItemC2 = eVar2.c();
                    gi.k.k(iconItemC2, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.FolderItem");
                    view2 = (View) map2.get(Integer.valueOf(((FolderItem) iconItemC2).getId()));
                    if (view2 == null) {
                        Honey honeyA3 = a(eVar2);
                        if (honeyA3 != null) {
                            view2 = honeyA3.getView();
                        } else {
                            view2 = null;
                        }
                    }
                }
                view = view2;
                if (view != null) {
                    rect = new Rect();
                    view.getDrawingRect(rect);
                    ViewParent parent2 = view.getParent();
                    if (parent2 instanceof ViewGroup) {
                    }
                    if (viewGroup != null) {
                        viewGroup.offsetDescendantRectToMyCoords(view, rect);
                    }
                    ViewExtensionKt.removeFromParent(view);
                    z2 = lVar.f12953d;
                    if (eVar2.d() == lVar.f12951b) {
                        z3 = z2;
                    } else {
                        z3 = z2;
                    }
                    eVar2.g(lVar.f12951b);
                    eVar2.h(lVar.f12952c);
                    arrayList.add(new f(view, eVar2, rect.centerX(), rect.centerY(), z3));
                }
            }
        }
        for (f fVar : arrayList) {
            ArrayList arrayList2 = this.f16336o;
            int size2 = arrayList2.size();
            int iD2 = fVar.f16250b.d();
            ha.e eVar3 = fVar.f16250b;
            if (size2 <= iD2 && (size = arrayList2.size()) <= (iD = eVar3.d())) {
                while (true) {
                    notifyAddEmptyViewHolder(size);
                    if (size == iD) {
                        break;
                    } else {
                        size++;
                    }
                }
            }
            boolean z9 = fVar.f16253e;
            View view3 = fVar.f16249a;
            if (z9) {
                ((ga.a) arrayList2.get(eVar3.d())).f12086e.addViewToCellWithAnimation(view3, fVar.f16251c, fVar.f16252d, eVar3.e());
            } else {
                ((ga.a) arrayList2.get(eVar3.d())).f12086e.addItem(view3, eVar3.e());
            }
        }
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final void updateItemAccessibility(int i6) {
        ArrayList arrayList = this.f16337p;
        ArrayList<ApplistCellLayout> arrayList2 = new ArrayList(cn.n.u0(arrayList, 10));
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            arrayList2.add(((d) it.next()).f16242e.f12086e);
        }
        for (ApplistCellLayout applistCellLayout : arrayList2) {
            gi.k.l(applistCellLayout, "cellLayout");
            int childCount = applistCellLayout.getChildCount();
            for (int i10 = 0; i10 < childCount; i10++) {
                View childAt = applistCellLayout.getChildAt(i10);
                gi.k.l(childAt, "getChildAt(index)");
                childAt.setImportantForAccessibility(i6);
            }
        }
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final void updateItemForKeyboard(int i6) {
        ArrayList arrayList = this.f16337p;
        ArrayList<ApplistCellLayout> arrayList2 = new ArrayList(cn.n.u0(arrayList, 10));
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            arrayList2.add(((d) it.next()).f16242e.f12086e);
        }
        for (ApplistCellLayout applistCellLayout : arrayList2) {
            gi.k.l(applistCellLayout, "cellLayout");
            int childCount = applistCellLayout.getChildCount();
            for (int i10 = 0; i10 < childCount; i10++) {
                View childAt = applistCellLayout.getChildAt(i10);
                gi.k.l(childAt, "getChildAt(index)");
                childAt.setFocusable(i6);
            }
        }
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final void updatePageAccessibility(int i6) {
        ArrayList arrayList = this.f16337p;
        ArrayList arrayList2 = new ArrayList(cn.n.u0(arrayList, 10));
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            ((d) it.next()).f16242e.f12086e.setImportantForAccessibility(i6);
            arrayList2.add(mm.n.f17980a);
        }
    }
}
