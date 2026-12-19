package xa;

import android.app.Activity;
import android.app.SearchManager;
import android.content.ComponentName;
import android.content.Context;
import android.content.res.Resources;
import android.icu.lang.UCharacter;
import android.text.Editable;
import android.text.InputFilter;
import android.text.Spanned;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.WindowInsetsController;
import android.widget.Button;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.appcompat.widget.AppCompatImageView;
import androidx.appcompat.widget.SearchView;
import androidx.databinding.DataBindingUtil;
import androidx.databinding.ViewDataBinding;
import androidx.lifecycle.ViewModelLazy;
import androidx.picker.widget.SeslAppPickerSelectLayout;
import androidx.picker.widget.u;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.utils.AppPickerUtils;
import com.honeyspace.common.utils.OverlayAppsHelper;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneySystemController;
import com.honeyspace.sdk.UserHandleWrapper;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.database.field.HiddenType;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.HoneySpacePackageSource;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.IconState;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.honeypots.appspicker.presentation.AppsPickerVoiceSearch;
import com.honeyspace.ui.honeypots.appspicker.viewmodel.AppsPickerViewModel;
import com.sec.android.app.launcher.R;
import dn.n;
import dn.o;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import javax.inject.Inject;
import kotlin.jvm.internal.a0;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class l extends HoneyPot {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final HoneySharedData f25273e;

    @Inject
    public GlobalSettingsDataSource globalSettingsDataSource;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final DeviceStatusSource f25274h;

    @Inject
    public HoneySystemController honeySystemController;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final SALogging f25275i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f25276j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ViewModelLazy f25277k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public va.a f25278l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public SeslAppPickerSelectLayout f25279m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final com.android.systemui.plugins.omni.b f25280n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final LinkedHashMap f25281o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f25282p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public SearchView f25283q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public EditText f25284r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final boolean f25285s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public boolean f25286t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public String f25287u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final boolean f25288v;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    @Inject
    public l(Context context, HoneySharedData honeySharedData, DeviceStatusSource deviceStatusSource, SALogging sALogging) {
        super(context, null, 2, null);
        gi.k.m(context, "context");
        gi.k.m(honeySharedData, "honeySharedData");
        gi.k.m(deviceStatusSource, "deviceStatusSource");
        gi.k.m(sALogging, "saLogging");
        this.f25273e = honeySharedData;
        this.f25274h = deviceStatusSource;
        this.f25275i = sALogging;
        this.f25276j = "AppPickerPot";
        this.f25277k = new ViewModelLazy(a0.a(AppsPickerViewModel.class), new r9.l(this, 5), new j(this), null, 8, null);
        this.f25280n = new com.android.systemui.plugins.omni.b(9);
        this.f25281o = new LinkedHashMap();
        boolean z2 = false;
        this.f25285s = android.support.v4.media.e.i(context) == 1;
        ModelFeature.Companion companion = ModelFeature.Companion;
        if (companion.isTabletModel() || (DeviceStatusSource.DefaultImpls.isMainState$default(deviceStatusSource, false, 1, null) && companion.isFoldModel())) {
            z2 = true;
        }
        this.f25288v = z2;
    }

    public final void b() {
        String str;
        SALogging sALogging = this.f25275i;
        Context context = getContext();
        if (c().f6774q == 1) {
            str = SALogging.Constants.Screen.SETTINGS_HIDE_APPS;
        } else {
            str = AppPickerUtils.INSTANCE.isHomeFolder() ? SALogging.Constants.Screen.HOME_FOLDER_ADD_APPS : SALogging.Constants.Screen.APPS_FOLDER_ADD_APPS;
        }
        AppPickerUtils appPickerUtils = AppPickerUtils.INSTANCE;
        SALogging.insertEventLog$default(sALogging, context, str, appPickerUtils.isFolderOpened() ? SALogging.Constants.Event.FOLDER_ADD_APPS_CANCEL : SALogging.Constants.Event.CANCEL_HIDE_APPS, 0L, null, null, 56, null);
        BuildersKt__Builders_commonKt.launch$default(getHoneyPotScope(), null, null, new d(this, null), 3, null);
        appPickerUtils.setAppsPickerState(false);
    }

    public final AppsPickerViewModel c() {
        return (AppsPickerViewModel) this.f25277k.getValue();
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void clear() {
        super.clear();
        View rootView = getRootView();
        ViewParent parent = rootView != null ? rootView.getParent() : null;
        gi.k.k(parent, "null cannot be cast to non-null type android.view.ViewGroup");
        ViewGroup viewGroup = (ViewGroup) parent;
        viewGroup.removeViewInLayout(getRootView());
        setRootView(null);
        viewGroup.addView(getView());
    }

    /* JADX WARN: Code duplicated, block: B:205:0x0587  */
    /* JADX WARN: Code duplicated, block: B:207:0x058b  */
    /* JADX WARN: Code duplicated, block: B:209:0x0596  */
    /* JADX WARN: Code duplicated, block: B:215:0x05a6  */
    /* JADX WARN: Code duplicated, block: B:217:0x05a9  */
    /* JADX WARN: Code duplicated, block: B:220:0x05be  */
    /* JADX WARN: Code duplicated, block: B:226:0x05cc  */
    /* JADX WARN: Code duplicated, block: B:228:0x05cf  */
    /* JADX WARN: Code duplicated, block: B:229:0x05d3  */
    /* JADX WARN: Code duplicated, block: B:23:0x008b  */
    /* JADX WARN: Code duplicated, block: B:249:0x0685  */
    /* JADX WARN: Code duplicated, block: B:251:0x068a  */
    /* JADX WARN: Code duplicated, block: B:25:0x009d  */
    /* JADX WARN: Code duplicated, block: B:26:0x009f  */
    /* JADX WARN: Code duplicated, block: B:28:0x00a2  */
    /* JADX WARN: Code duplicated, block: B:30:0x00a8  */
    /* JADX WARN: Code duplicated, block: B:33:0x00b1  */
    /* JADX WARN: Code duplicated, block: B:34:0x00b5  */
    /* JADX WARN: Code duplicated, block: B:36:0x00bb  */
    /* JADX WARN: Code duplicated, block: B:39:0x00c4  */
    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final View createView() {
        boolean z2;
        WindowInsetsController windowInsetsController;
        WindowInsetsController windowInsetsController2;
        WindowInsetsController windowInsetsController3;
        WindowInsetsController windowInsetsController4;
        ViewDataBinding viewDataBinding;
        List listA;
        n2.c cVar;
        String string;
        Editable text;
        va.a aVar;
        va.a aVar2;
        boolean z3;
        boolean z9;
        boolean z10;
        final int i6 = 0;
        View viewInflate = getLayoutInflater().inflate(R.layout.apps_picker_container_view, (ViewGroup) null, false);
        Context context = getContext();
        gi.k.k(context, "null cannot be cast to non-null type android.app.Activity");
        View decorView = ((Activity) context).getWindow().getDecorView();
        gi.k.l(decorView, "context as Activity).window.decorView");
        final int i10 = 1;
        if (c().f6767j.isDefaultTheme()) {
            if ((getContext().getResources().getConfiguration().uiMode & 48) == 32) {
                z2 = true;
            } else {
                z2 = false;
            }
            if (z2) {
                windowInsetsController3 = decorView.getWindowInsetsController();
                if (windowInsetsController3 != null) {
                    windowInsetsController3.setSystemBarsAppearance(0, 8);
                }
                windowInsetsController4 = decorView.getWindowInsetsController();
                if (windowInsetsController4 != null) {
                    windowInsetsController4.setSystemBarsAppearance(0, 16);
                }
            } else {
                windowInsetsController = decorView.getWindowInsetsController();
                if (windowInsetsController != null) {
                    windowInsetsController.setSystemBarsAppearance(8, 8);
                }
                windowInsetsController2 = decorView.getWindowInsetsController();
                if (windowInsetsController2 != null) {
                    windowInsetsController2.setSystemBarsAppearance(16, 16);
                }
            }
        } else if ((getContext().getResources().getConfiguration().uiMode & 48) == 32) {
            if ((getContext().getResources().getConfiguration().uiMode & 48) == 32) {
                z2 = true;
            } else {
                z2 = false;
            }
            if (z2) {
                windowInsetsController3 = decorView.getWindowInsetsController();
                if (windowInsetsController3 != null) {
                    windowInsetsController3.setSystemBarsAppearance(0, 8);
                }
                windowInsetsController4 = decorView.getWindowInsetsController();
                if (windowInsetsController4 != null) {
                    windowInsetsController4.setSystemBarsAppearance(0, 16);
                }
            } else {
                windowInsetsController = decorView.getWindowInsetsController();
                if (windowInsetsController != null) {
                    windowInsetsController.setSystemBarsAppearance(8, 8);
                }
                windowInsetsController2 = decorView.getWindowInsetsController();
                if (windowInsetsController2 != null) {
                    windowInsetsController2.setSystemBarsAppearance(16, 16);
                }
            }
        } else if (getContext().getResources().getBoolean(R.bool.use_light_status_navi_bar)) {
            WindowInsetsController windowInsetsController5 = decorView.getWindowInsetsController();
            if (windowInsetsController5 != null) {
                windowInsetsController5.setSystemBarsAppearance(8, 8);
            }
            WindowInsetsController windowInsetsController6 = decorView.getWindowInsetsController();
            if (windowInsetsController6 != null) {
                windowInsetsController6.setSystemBarsAppearance(16, 16);
            }
        } else {
            WindowInsetsController windowInsetsController7 = decorView.getWindowInsetsController();
            if (windowInsetsController7 != null) {
                windowInsetsController7.setSystemBarsAppearance(0, R.color.sesl_primary_text_light);
            }
            WindowInsetsController windowInsetsController8 = decorView.getWindowInsetsController();
            if (windowInsetsController8 != null) {
                windowInsetsController8.setSystemBarsAppearance(0, R.color.sesl_primary_text_light);
            }
        }
        AppPickerUtils appPickerUtils = AppPickerUtils.INSTANCE;
        appPickerUtils.setAppsPickerState(true);
        int i11 = va.a.f24383q;
        va.a aVar3 = (va.a) ViewDataBinding.bind(DataBindingUtil.getDefaultComponent(), viewInflate, R.layout.apps_picker_container_view);
        AppsPickerViewModel appsPickerViewModelC = c();
        Context context2 = getContext();
        DeviceStatusSource deviceStatusSource = this.f25274h;
        appsPickerViewModelC.f6769l = new wa.d(context2, deviceStatusSource);
        aVar3.c(appsPickerViewModelC);
        this.f25278l = aVar3;
        AppsPickerViewModel appsPickerViewModelC2 = c();
        appsPickerViewModelC2.getClass();
        int folderId = appPickerUtils.getFolderId();
        appsPickerViewModelC2.f6773p = folderId;
        appsPickerViewModelC2.f6774q = folderId == 0 ? 1 : 2;
        LinearLayout linearLayout = aVar3.f24387j;
        if (linearLayout.getChildCount() > 0) {
            linearLayout.removeAllViews();
        }
        if (this.f25288v) {
            LayoutInflater layoutInflater = getLayoutInflater();
            int i12 = va.e.f24401i;
            va.e eVar = (va.e) ViewDataBinding.inflateInternal(layoutInflater, R.layout.apps_picker_view_fold_tablet, null, false, DataBindingUtil.getDefaultComponent());
            eVar.c(c());
            SeslAppPickerSelectLayout seslAppPickerSelectLayout = eVar.f24402e;
            gi.k.l(seslAppPickerSelectLayout, "apppickerview");
            e(seslAppPickerSelectLayout);
            viewDataBinding = eVar;
        } else {
            LayoutInflater layoutInflater2 = getLayoutInflater();
            int i13 = va.c.f24397i;
            va.c cVar2 = (va.c) ViewDataBinding.inflateInternal(layoutInflater2, R.layout.apps_picker_view, null, false, DataBindingUtil.getDefaultComponent());
            cVar2.c(c());
            SeslAppPickerSelectLayout seslAppPickerSelectLayout2 = cVar2.f24398e;
            gi.k.l(seslAppPickerSelectLayout2, "apppickerview");
            e(seslAppPickerSelectLayout2);
            viewDataBinding = cVar2;
        }
        linearLayout.addView(viewDataBinding.getRoot());
        this.f25282p = 0;
        k2.g gVar = new k2.g(getContext());
        List<n2.d> listA2 = gVar.f16042e.a(gVar.f16043h);
        x1.b.c(gVar, "getPackages=" + listA2.size());
        AppsPickerViewModel appsPickerViewModelC3 = c();
        if (appsPickerViewModelC3.f6774q == 2) {
            LogTagBuildersKt.info(appsPickerViewModelC3, "load() folderId=" + appsPickerViewModelC3.f6773p);
            int i14 = appsPickerViewModelC3.f6773p;
            ArrayList<ComponentKey> arrayList = new ArrayList();
            appsPickerViewModelC3.f6772o = appsPickerViewModelC3.f6765h.getActiveItems();
            List<ItemData> honeyData = appsPickerViewModelC3.f6764e.getHoneyData(ContainerType.FOLDER, i14);
            LogTagBuildersKt.info(appsPickerViewModelC3, "init : honeyDataList count = " + honeyData.size() + " containerId=" + i14);
            for (ItemData itemData : honeyData) {
                if (ya.a.f25997a[itemData.getType().ordinal()] == 1) {
                    String component = itemData.getComponent();
                    if (component != null) {
                        ComponentKey componentKey = new ComponentKey(component, itemData.getProfileId());
                        if (appsPickerViewModelC3.f6772o.contains(componentKey) || IconState.Companion.isPromisedState(itemData.getRestored())) {
                            arrayList.add(componentKey);
                        } else {
                            LogTagBuildersKt.info(appsPickerViewModelC3, "folder children is not active");
                        }
                    }
                } else {
                    LogTagBuildersKt.info(appsPickerViewModelC3, "Invalid app picker item");
                }
            }
            if (!arrayList.isEmpty()) {
                appsPickerViewModelC3.f6778u = ((ComponentKey) arrayList.get(0)).getUserId();
            }
            ArrayList arrayList2 = new ArrayList();
            for (ComponentKey componentKey2 : arrayList) {
                arrayList2.add(new mm.f(componentKey2.getComponentName().getPackageName(), Integer.valueOf(componentKey2.getUserId())));
            }
            arrayList2.addAll(appsPickerViewModelC3.a());
            listA = arrayList2;
        } else {
            listA = appsPickerViewModelC3.a();
        }
        AppsPickerViewModel appsPickerViewModelC4 = c();
        appsPickerViewModelC4.getClass();
        ArrayList arrayList3 = new ArrayList();
        ArrayList arrayList4 = appsPickerViewModelC4.f6771n;
        arrayList4.clear();
        HiddenType hiddenType = HiddenType.GAME;
        HoneySpacePackageSource honeySpacePackageSource = appsPickerViewModelC4.f6765h;
        arrayList4.addAll(honeySpacePackageSource.getHiddenItems(hiddenType));
        arrayList4.addAll(honeySpacePackageSource.getHiddenItems(HiddenType.USER_AND_GAME));
        Iterator it = arrayList4.iterator();
        while (it.hasNext()) {
            String packageName = ((ComponentKey) it.next()).getComponentName().getPackageName();
            gi.k.l(packageName, "componentKey.componentName.packageName");
            arrayList3.add(packageName);
        }
        boolean z11 = c().f6774q == 2;
        LinkedHashMap linkedHashMap = this.f25281o;
        if (z11) {
            FolderItem folderItem = AppPickerUtils.INSTANCE.getFolderItem();
            if (folderItem != null && folderItem.getProfileId() == UserHandleWrapper.INSTANCE.getMyUserId()) {
                listA2.removeIf(new com.honeyspace.ui.common.widget.d(6, new h((ArrayList) listA, this, 1)));
                for (n2.d dVar : listA2) {
                    String strO = dVar.o();
                    int i15 = dVar.f().f18014i;
                    Iterator it2 = linkedHashMap.entrySet().iterator();
                    while (true) {
                        if (!it2.hasNext()) {
                            z10 = false;
                            break;
                        }
                        Map.Entry entry = (Map.Entry) it2.next();
                        if (n.h0(((n2.c) entry.getKey()).f18012e, strO, false) && ((n2.c) entry.getKey()).f18014i == i15) {
                            z10 = true;
                            break;
                        }
                    }
                    dVar.a(z10);
                }
                this.f25282p = linkedHashMap.size();
            } else {
                listA2.removeIf(new com.honeyspace.ui.common.widget.d(5, new h((ArrayList) listA, this, 0)));
            }
        } else {
            for (n2.d dVar2 : listA2) {
                String strO2 = dVar2.o();
                int i16 = dVar2.f().f18014i;
                Iterator it3 = linkedHashMap.entrySet().iterator();
                while (true) {
                    if (!it3.hasNext()) {
                        cVar = null;
                        break;
                    }
                    Map.Entry entry2 = (Map.Entry) it3.next();
                    if (n.h0(((n2.c) entry2.getKey()).f18012e, strO2, false) && ((n2.c) entry2.getKey()).f18014i == i16) {
                        cVar = (n2.c) entry2.getKey();
                        break;
                    }
                }
                dVar2.a((listA.contains(new mm.f(dVar2.o(), Integer.valueOf(dVar2.f().f18014i))) && cVar == null) || gi.k.d(linkedHashMap.get(cVar), Boolean.TRUE));
                if (dVar2.g()) {
                    this.f25282p++;
                }
            }
            listA2.removeIf(new com.honeyspace.ui.common.widget.d(7, new t.a(arrayList3, 1)));
        }
        listA2.removeIf(new com.honeyspace.ui.common.widget.d(8, new i(this, i6)));
        SeslAppPickerSelectLayout seslAppPickerSelectLayout3 = this.f25279m;
        if (seslAppPickerSelectLayout3 == null) {
            gi.k.Z("appPickerView");
            throw null;
        }
        seslAppPickerSelectLayout3.d();
        seslAppPickerSelectLayout3.n(listA2);
        if (seslAppPickerSelectLayout3.f2331j) {
            seslAppPickerSelectLayout3.f2330i.k(seslAppPickerSelectLayout3.f2333l.b());
            seslAppPickerSelectLayout3.post(new androidx.picker.widget.e(seslAppPickerSelectLayout3, 4));
        }
        int size = listA2.size();
        View view = seslAppPickerSelectLayout3.f2339r;
        if (size == 0) {
            view.setVisibility(0);
        } else {
            view.setVisibility(4);
        }
        seslAppPickerSelectLayout3.f2328e.k(listA2);
        if (this.f25282p > 0) {
            va.a aVar4 = this.f25278l;
            if (aVar4 == null) {
                gi.k.Z("appsPickerContainerViewBinding");
                throw null;
            }
            TextView textView = aVar4.f24391n;
            gi.k.l(textView, "appsPickerContainerViewBinding.selectCountText");
            Resources resources = getContext().getResources();
            int i17 = this.f25282p;
            textView.setText(resources.getQuantityString(R.plurals.selected_count, i17, Integer.valueOf(i17)));
        }
        f();
        SearchView searchView = aVar3.f24390m;
        this.f25283q = searchView;
        boolean zB = c().b();
        Button button = aVar3.f24388k;
        Button button2 = aVar3.f24389l;
        if (zB && (!DeviceStatusSource.DefaultImpls.isMainState$default(deviceStatusSource, false, 1, null) || !ModelFeature.Companion.isFoldModel())) {
            button2.setVisibility(0);
            button.setVisibility(8);
        }
        int color = getContext().getColor(R.color.apps_picker_back_icon_tint_color);
        ImageView imageView = aVar3.f24385h;
        imageView.setColorFilter(color);
        HoneySystemController honeySystemController = this.honeySystemController;
        if (honeySystemController == null) {
            gi.k.Z("honeySystemController");
            throw null;
        }
        AppsPickerVoiceSearch appsPickerVoiceSearch = aVar3.f24392o;
        appsPickerVoiceSearch.setSystemController(honeySystemController);
        appsPickerVoiceSearch.setAppsPickerMode(c().f6774q);
        searchView.setIconified(true);
        searchView.setVisibility(0);
        appsPickerVoiceSearch.setVisibility(8);
        searchView.clearFocus();
        View viewFindViewById = searchView.findViewById(R.id.search_close_btn);
        gi.k.l(viewFindViewById, "searchview.findViewById(…btn\n                    )");
        AppCompatImageView appCompatImageView = (AppCompatImageView) viewFindViewById;
        appCompatImageView.setBackgroundResource(R.drawable.apps_picker_search_close_button_bg);
        boolean z12 = this.f25285s;
        if (z12) {
            appCompatImageView.setPadding(0, 0, getContext().getResources().getDimensionPixelSize(R.dimen.close_button_padding), 0);
        } else {
            appCompatImageView.setPadding(0, 0, 0, 0);
        }
        appCompatImageView.setOnClickListener(new v1.d(13, aVar3, this));
        if (z12) {
            searchView.setLayoutDirection(0);
        }
        GlobalSettingsDataSource globalSettingsDataSource = this.globalSettingsDataSource;
        if (globalSettingsDataSource == null) {
            gi.k.Z("globalSettingsDataSource");
            throw null;
        }
        Integer num = (Integer) globalSettingsDataSource.get(GlobalSettingKeys.INSTANCE.getBUTTON_BACKGROUND_ENABLED()).getValue();
        if (num == null || num.intValue() != 0) {
            button.setBackgroundResource(R.drawable.panel_btn_bg);
            button2.setBackgroundResource(R.drawable.panel_btn_bg);
        }
        searchView.setOnSearchClickListener(new View.OnClickListener(this) { // from class: xa.c

            /* JADX INFO: renamed from: h, reason: collision with root package name */
            public final /* synthetic */ l f25257h;

            {
                this.f25257h = this;
            }

            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                String str;
                int i18 = i6;
                l lVar = this.f25257h;
                switch (i18) {
                    case 0:
                        gi.k.m(lVar, "this$0");
                        va.a aVar5 = lVar.f25278l;
                        if (aVar5 == null) {
                            gi.k.Z("appsPickerContainerViewBinding");
                            throw null;
                        }
                        aVar5.f24391n.setVisibility(8);
                        va.a aVar6 = lVar.f25278l;
                        if (aVar6 == null) {
                            gi.k.Z("appsPickerContainerViewBinding");
                            throw null;
                        }
                        aVar6.f24392o.setVisibility(0);
                        SALogging sALogging = lVar.f25275i;
                        Context context3 = lVar.getContext();
                        if (lVar.c().f6774q == 1) {
                            str = SALogging.Constants.Screen.SETTINGS_HIDE_APPS;
                        } else {
                            str = AppPickerUtils.INSTANCE.isHomeFolder() ? SALogging.Constants.Screen.HOME_FOLDER_ADD_APPS : SALogging.Constants.Screen.APPS_FOLDER_ADD_APPS;
                        }
                        SALogging.insertEventLog$default(sALogging, context3, str, AppPickerUtils.INSTANCE.isFolderOpened() ? SALogging.Constants.Event.FOLDER_ADD_APPS_SEARCH : SALogging.Constants.Event.SEARCH_HIDE_APPS, 0L, null, null, 56, null);
                        lVar.f25286t = true;
                        return;
                    case 1:
                        gi.k.m(lVar, "this$0");
                        lVar.b();
                        return;
                    case 2:
                        gi.k.m(lVar, "this$0");
                        LogTagBuildersKt.info(lVar, "Click done button");
                        lVar.b();
                        BuildersKt__Builders_commonKt.launch$default(lVar.getHoneyPotScope(), null, null, new k(lVar, null), 3, null);
                        return;
                    default:
                        gi.k.m(lVar, "this$0");
                        LogTagBuildersKt.info(lVar, "Click done button");
                        lVar.b();
                        BuildersKt__Builders_commonKt.launch$default(lVar.getHoneyPotScope(), null, null, new k(lVar, null), 3, null);
                        return;
                }
            }
        });
        searchView.setOnQueryTextListener(new e(aVar3, this));
        String str = this.f25287u;
        if (str == null || str.length() == 0) {
            EditText editText = this.f25284r;
            string = (editText == null || (text = editText.getText()) == null) ? null : text.toString();
        } else {
            string = this.f25287u;
        }
        if (this.f25286t) {
            aVar = this.f25278l;
            if (aVar != null) {
                gi.k.Z("appsPickerContainerViewBinding");
                throw null;
            }
            aVar.f24391n.setVisibility(8);
            aVar2 = this.f25278l;
            if (aVar2 != null) {
                gi.k.Z("appsPickerContainerViewBinding");
                throw null;
            }
            aVar2.f24392o.setVisibility(0);
            if (string != null || string.length() == 0) {
                z3 = true;
            } else {
                z3 = false;
            }
            if (!z3) {
                d(string);
            }
            appsPickerVoiceSearch.setVisibility(8);
            this.f25287u = null;
            searchView.setIconified(false);
            searchView.setFocusable(true);
            if (this.f25286t) {
                searchView.u(string, false);
                if (string != null || string.length() == 0) {
                    z9 = true;
                } else {
                    z9 = false;
                }
                if (z9) {
                    appsPickerVoiceSearch.setVisibility(0);
                }
            } else {
                searchView.u(string, true);
            }
        } else if (!(string == null || string.length() == 0)) {
            aVar = this.f25278l;
            if (aVar != null) {
                gi.k.Z("appsPickerContainerViewBinding");
                throw null;
            }
            aVar.f24391n.setVisibility(8);
            aVar2 = this.f25278l;
            if (aVar2 != null) {
                gi.k.Z("appsPickerContainerViewBinding");
                throw null;
            }
            aVar2.f24392o.setVisibility(0);
            if (string != null) {
                z3 = true;
            } else {
                z3 = true;
            }
            if (!z3) {
                d(string);
            }
            appsPickerVoiceSearch.setVisibility(8);
            this.f25287u = null;
            searchView.setIconified(false);
            searchView.setFocusable(true);
            if (this.f25286t) {
                searchView.u(string, false);
                if (string != null) {
                    z9 = true;
                } else {
                    z9 = true;
                }
                if (z9) {
                    appsPickerVoiceSearch.setVisibility(0);
                }
            } else {
                searchView.u(string, true);
            }
        }
        Object systemService = getContext().getSystemService(OverlayAppsHelper.DATA_SEARCH);
        gi.k.k(systemService, "null cannot be cast to non-null type android.app.SearchManager");
        SearchManager searchManager = (SearchManager) systemService;
        ComponentName componentName = new ComponentName(getContext().getPackageName(), "com.sec.android.app.launcher.apppicker.AppPickerActivity");
        SearchView searchView2 = this.f25283q;
        if (searchView2 != null) {
            searchView2.setSearchableInfo(searchManager.getSearchableInfo(componentName));
            EditText editText2 = (EditText) searchView2.findViewById(R.id.search_src_text);
            this.f25284r = editText2;
            if (editText2 != null) {
                final Context context3 = getContext();
                gi.k.m(context3, "context");
                editText2.setFilters(new InputFilter[]{new InputFilter() { // from class: xa.a

                    /* JADX INFO: renamed from: a, reason: collision with root package name */
                    public final /* synthetic */ int f25254a = 30;

                    @Override // android.text.InputFilter
                    public final CharSequence filter(CharSequence charSequence, int i18, int i19, Spanned spanned, int i20, int i21) {
                        boolean z13;
                        Context context4 = context3;
                        gi.k.m(context4, "$context");
                        if (i18 != 0 || i19 != 0) {
                            int length = spanned.length() - (i21 - i20);
                            int i22 = this.f25254a;
                            int i23 = i22 - length;
                            if (i23 <= 0) {
                                b.a(context4, i22);
                            } else if (i23 == 1 && i19 - i18 == 2) {
                                b.a(context4, i22);
                                int i24 = i23 + i18;
                                if (charSequence.length() == 2 && i20 == i22 - 1 && i21 == i22) {
                                    return charSequence.subSequence(i18, i24);
                                }
                            } else {
                                int i25 = i19 - i18;
                                if (i23 < i25 && i23 < i25) {
                                    b.a(context4, i22);
                                    int i26 = i23 + i18;
                                    int i27 = i26 - 1;
                                    if (UCharacter.hasBinaryProperty(charSequence.toString().codePointAt(i27), 57)) {
                                        i26 = i27;
                                    }
                                    Iterable iterableM0 = n.m0(charSequence);
                                    boolean z14 = false;
                                    if (!(iterableM0 instanceof Collection) || !((Collection) iterableM0).isEmpty()) {
                                        an.b it4 = iterableM0.iterator();
                                        while (true) {
                                            if (!it4.f538i) {
                                                z13 = false;
                                                break;
                                            }
                                            int iCodePointAt = charSequence.toString().codePointAt(it4.a());
                                            if (127232 <= iCodePointAt && iCodePointAt < 127488) {
                                                z13 = true;
                                                break;
                                            }
                                        }
                                    } else {
                                        z13 = false;
                                        break;
                                    }
                                    if (!z13) {
                                        CharSequence charSequenceSubSequence = charSequence.subSequence(i18, i26);
                                        if (i22 == i26) {
                                            char cO0 = o.O0(charSequenceSubSequence);
                                            if (55296 <= cO0 && cO0 < 56320) {
                                                z14 = true;
                                            }
                                            if (z14) {
                                                return charSequence.subSequence(i18, i22 - 1);
                                            }
                                        }
                                        return charSequenceSubSequence;
                                    }
                                }
                            }
                            return "";
                        }
                        return null;
                    }
                }});
            }
            EditText editText3 = this.f25284r;
            if (editText3 != null) {
                editText3.setPrivateImeOptions("disableImage=true;disableSticker=true;disableGifKeyboard=true");
            }
            EditText editText4 = this.f25284r;
            if (editText4 != null) {
                editText4.setOnFocusChangeListener(new a7.b(2, this));
            }
        }
        SeslAppPickerSelectLayout seslAppPickerSelectLayout4 = this.f25279m;
        if (seslAppPickerSelectLayout4 == null) {
            gi.k.Z("appPickerView");
            throw null;
        }
        seslAppPickerSelectLayout4.setOnStateChangeListener(new e(aVar3, this));
        imageView.setOnClickListener(new View.OnClickListener(this) { // from class: xa.c

            /* JADX INFO: renamed from: h, reason: collision with root package name */
            public final /* synthetic */ l f25257h;

            {
                this.f25257h = this;
            }

            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                String str2;
                int i18 = i10;
                l lVar = this.f25257h;
                switch (i18) {
                    case 0:
                        gi.k.m(lVar, "this$0");
                        va.a aVar5 = lVar.f25278l;
                        if (aVar5 == null) {
                            gi.k.Z("appsPickerContainerViewBinding");
                            throw null;
                        }
                        aVar5.f24391n.setVisibility(8);
                        va.a aVar6 = lVar.f25278l;
                        if (aVar6 == null) {
                            gi.k.Z("appsPickerContainerViewBinding");
                            throw null;
                        }
                        aVar6.f24392o.setVisibility(0);
                        SALogging sALogging = lVar.f25275i;
                        Context context4 = lVar.getContext();
                        if (lVar.c().f6774q == 1) {
                            str2 = SALogging.Constants.Screen.SETTINGS_HIDE_APPS;
                        } else {
                            str2 = AppPickerUtils.INSTANCE.isHomeFolder() ? SALogging.Constants.Screen.HOME_FOLDER_ADD_APPS : SALogging.Constants.Screen.APPS_FOLDER_ADD_APPS;
                        }
                        SALogging.insertEventLog$default(sALogging, context4, str2, AppPickerUtils.INSTANCE.isFolderOpened() ? SALogging.Constants.Event.FOLDER_ADD_APPS_SEARCH : SALogging.Constants.Event.SEARCH_HIDE_APPS, 0L, null, null, 56, null);
                        lVar.f25286t = true;
                        return;
                    case 1:
                        gi.k.m(lVar, "this$0");
                        lVar.b();
                        return;
                    case 2:
                        gi.k.m(lVar, "this$0");
                        LogTagBuildersKt.info(lVar, "Click done button");
                        lVar.b();
                        BuildersKt__Builders_commonKt.launch$default(lVar.getHoneyPotScope(), null, null, new k(lVar, null), 3, null);
                        return;
                    default:
                        gi.k.m(lVar, "this$0");
                        LogTagBuildersKt.info(lVar, "Click done button");
                        lVar.b();
                        BuildersKt__Builders_commonKt.launch$default(lVar.getHoneyPotScope(), null, null, new k(lVar, null), 3, null);
                        return;
                }
            }
        });
        final int i18 = 2;
        button.setOnClickListener(new View.OnClickListener(this) { // from class: xa.c

            /* JADX INFO: renamed from: h, reason: collision with root package name */
            public final /* synthetic */ l f25257h;

            {
                this.f25257h = this;
            }

            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                String str2;
                int i19 = i18;
                l lVar = this.f25257h;
                switch (i19) {
                    case 0:
                        gi.k.m(lVar, "this$0");
                        va.a aVar5 = lVar.f25278l;
                        if (aVar5 == null) {
                            gi.k.Z("appsPickerContainerViewBinding");
                            throw null;
                        }
                        aVar5.f24391n.setVisibility(8);
                        va.a aVar6 = lVar.f25278l;
                        if (aVar6 == null) {
                            gi.k.Z("appsPickerContainerViewBinding");
                            throw null;
                        }
                        aVar6.f24392o.setVisibility(0);
                        SALogging sALogging = lVar.f25275i;
                        Context context4 = lVar.getContext();
                        if (lVar.c().f6774q == 1) {
                            str2 = SALogging.Constants.Screen.SETTINGS_HIDE_APPS;
                        } else {
                            str2 = AppPickerUtils.INSTANCE.isHomeFolder() ? SALogging.Constants.Screen.HOME_FOLDER_ADD_APPS : SALogging.Constants.Screen.APPS_FOLDER_ADD_APPS;
                        }
                        SALogging.insertEventLog$default(sALogging, context4, str2, AppPickerUtils.INSTANCE.isFolderOpened() ? SALogging.Constants.Event.FOLDER_ADD_APPS_SEARCH : SALogging.Constants.Event.SEARCH_HIDE_APPS, 0L, null, null, 56, null);
                        lVar.f25286t = true;
                        return;
                    case 1:
                        gi.k.m(lVar, "this$0");
                        lVar.b();
                        return;
                    case 2:
                        gi.k.m(lVar, "this$0");
                        LogTagBuildersKt.info(lVar, "Click done button");
                        lVar.b();
                        BuildersKt__Builders_commonKt.launch$default(lVar.getHoneyPotScope(), null, null, new k(lVar, null), 3, null);
                        return;
                    default:
                        gi.k.m(lVar, "this$0");
                        LogTagBuildersKt.info(lVar, "Click done button");
                        lVar.b();
                        BuildersKt__Builders_commonKt.launch$default(lVar.getHoneyPotScope(), null, null, new k(lVar, null), 3, null);
                        return;
                }
            }
        });
        final int i19 = 3;
        button2.setOnClickListener(new View.OnClickListener(this) { // from class: xa.c

            /* JADX INFO: renamed from: h, reason: collision with root package name */
            public final /* synthetic */ l f25257h;

            {
                this.f25257h = this;
            }

            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                String str2;
                int i110 = i19;
                l lVar = this.f25257h;
                switch (i110) {
                    case 0:
                        gi.k.m(lVar, "this$0");
                        va.a aVar5 = lVar.f25278l;
                        if (aVar5 == null) {
                            gi.k.Z("appsPickerContainerViewBinding");
                            throw null;
                        }
                        aVar5.f24391n.setVisibility(8);
                        va.a aVar6 = lVar.f25278l;
                        if (aVar6 == null) {
                            gi.k.Z("appsPickerContainerViewBinding");
                            throw null;
                        }
                        aVar6.f24392o.setVisibility(0);
                        SALogging sALogging = lVar.f25275i;
                        Context context4 = lVar.getContext();
                        if (lVar.c().f6774q == 1) {
                            str2 = SALogging.Constants.Screen.SETTINGS_HIDE_APPS;
                        } else {
                            str2 = AppPickerUtils.INSTANCE.isHomeFolder() ? SALogging.Constants.Screen.HOME_FOLDER_ADD_APPS : SALogging.Constants.Screen.APPS_FOLDER_ADD_APPS;
                        }
                        SALogging.insertEventLog$default(sALogging, context4, str2, AppPickerUtils.INSTANCE.isFolderOpened() ? SALogging.Constants.Event.FOLDER_ADD_APPS_SEARCH : SALogging.Constants.Event.SEARCH_HIDE_APPS, 0L, null, null, 56, null);
                        lVar.f25286t = true;
                        return;
                    case 1:
                        gi.k.m(lVar, "this$0");
                        lVar.b();
                        return;
                    case 2:
                        gi.k.m(lVar, "this$0");
                        LogTagBuildersKt.info(lVar, "Click done button");
                        lVar.b();
                        BuildersKt__Builders_commonKt.launch$default(lVar.getHoneyPotScope(), null, null, new k(lVar, null), 3, null);
                        return;
                    default:
                        gi.k.m(lVar, "this$0");
                        LogTagBuildersKt.info(lVar, "Click done button");
                        lVar.b();
                        BuildersKt__Builders_commonKt.launch$default(lVar.getHoneyPotScope(), null, null, new k(lVar, null), 3, null);
                        return;
                }
            }
        });
        LogTagBuildersKt.info(this, "createView itemId = " + getHoneyData().getId());
        gi.k.l(viewInflate, "it");
        return viewInflate;
    }

    public final void d(String str) {
        SeslAppPickerSelectLayout seslAppPickerSelectLayout = this.f25279m;
        if (seslAppPickerSelectLayout == null) {
            gi.k.Z("appPickerView");
            throw null;
        }
        seslAppPickerSelectLayout.f2345y = this.f25280n;
        seslAppPickerSelectLayout.f2328e.j(str, seslAppPickerSelectLayout.f2346z);
    }

    public final void e(SeslAppPickerSelectLayout seslAppPickerSelectLayout) {
        this.f25279m = seslAppPickerSelectLayout;
        u appPickerStateView = seslAppPickerSelectLayout.getAppPickerStateView();
        appPickerStateView.setLayoutDirection(appPickerStateView.getContext().getResources().getConfiguration().getLayoutDirection());
        appPickerStateView.setHasFixedSize(true);
        appPickerStateView.seslSetFastScrollerEnabled(true);
        appPickerStateView.seslSetGoToTopEnabled(true);
        seslAppPickerSelectLayout.setBackgroundColor(seslAppPickerSelectLayout.getResources().getColor(c().f6767j.isDefaultTheme() ? R.color.default_apps_picker_bg_color : R.color.apps_picker_bg_color, null));
        if (AppPickerUtils.INSTANCE.isFolderOpened()) {
            return;
        }
        seslAppPickerSelectLayout.setSelected(true);
        seslAppPickerSelectLayout.f2331j = true;
        seslAppPickerSelectLayout.f2330i.k(seslAppPickerSelectLayout.f2333l.b());
        seslAppPickerSelectLayout.post(new androidx.picker.widget.e(seslAppPickerSelectLayout, 1));
        seslAppPickerSelectLayout.setSelectedViewTitle(seslAppPickerSelectLayout.getContext().getResources().getString(R.string.hidden_apps));
    }

    public final void f() {
        boolean zIsEmpty = this.f25281o.isEmpty();
        if (!c().b() || (DeviceStatusSource.DefaultImpls.isMainState$default(this.f25274h, false, 1, null) && ModelFeature.Companion.isFoldModel())) {
            va.a aVar = this.f25278l;
            if (aVar == null) {
                gi.k.Z("appsPickerContainerViewBinding");
                throw null;
            }
            aVar.f24388k.setTextColor(getContext().getColor(R.color.apps_picker_done_button_color));
            if (zIsEmpty) {
                va.a aVar2 = this.f25278l;
                if (aVar2 == null) {
                    gi.k.Z("appsPickerContainerViewBinding");
                    throw null;
                }
                aVar2.f24388k.setEnabled(false);
                va.a aVar3 = this.f25278l;
                if (aVar3 != null) {
                    aVar3.f24388k.setAlpha(0.4f);
                    return;
                } else {
                    gi.k.Z("appsPickerContainerViewBinding");
                    throw null;
                }
            }
            va.a aVar4 = this.f25278l;
            if (aVar4 == null) {
                gi.k.Z("appsPickerContainerViewBinding");
                throw null;
            }
            aVar4.f24388k.setEnabled(true);
            va.a aVar5 = this.f25278l;
            if (aVar5 != null) {
                aVar5.f24388k.setAlpha(1.0f);
                return;
            } else {
                gi.k.Z("appsPickerContainerViewBinding");
                throw null;
            }
        }
        va.a aVar6 = this.f25278l;
        if (aVar6 == null) {
            gi.k.Z("appsPickerContainerViewBinding");
            throw null;
        }
        aVar6.f24389l.setTextColor(getContext().getColor(R.color.apps_picker_done_button_color));
        if (zIsEmpty) {
            va.a aVar7 = this.f25278l;
            if (aVar7 == null) {
                gi.k.Z("appsPickerContainerViewBinding");
                throw null;
            }
            aVar7.f24389l.setEnabled(false);
            va.a aVar8 = this.f25278l;
            if (aVar8 != null) {
                aVar8.f24389l.setAlpha(0.4f);
                return;
            } else {
                gi.k.Z("appsPickerContainerViewBinding");
                throw null;
            }
        }
        va.a aVar9 = this.f25278l;
        if (aVar9 == null) {
            gi.k.Z("appsPickerContainerViewBinding");
            throw null;
        }
        aVar9.f24389l.setEnabled(true);
        va.a aVar10 = this.f25278l;
        if (aVar10 != null) {
            aVar10.f24389l.setAlpha(1.0f);
        } else {
            gi.k.Z("appsPickerContainerViewBinding");
            throw null;
        }
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f25276j;
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void onCreate() {
        Flow flowOnEach;
        Flow flowOnEach2;
        super.onCreate();
        HoneySharedData honeySharedData = this.f25273e;
        MutableSharedFlow event = HoneySharedDataKt.getEvent(honeySharedData, "GetVoiceSearchText");
        if (event != null && (flowOnEach2 = FlowKt.onEach(event, new f(this, null))) != null) {
            FlowKt.launchIn(flowOnEach2, getHoneyPotScope());
        }
        MutableSharedFlow event2 = HoneySharedDataKt.getEvent(honeySharedData, "LocateApp");
        if (event2 == null || (flowOnEach = FlowKt.onEach(event2, new g(this, null))) == null) {
            return;
        }
        FlowKt.launchIn(flowOnEach, getHoneyPotScope());
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final void onViewCreated() {
        super.onViewCreated();
        LogTagBuildersKt.info(this, "onViewCreated");
    }
}
