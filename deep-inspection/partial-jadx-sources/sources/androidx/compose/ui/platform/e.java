package androidx.compose.ui.platform;

import android.appwidget.AppWidgetProviderInfo;
import android.content.pm.LauncherActivityInfo;
import android.content.res.Resources;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import androidx.picker.features.composable.left.ComposableCheckBoxViewHolder;
import androidx.picker.features.composable.left.ComposableRadioButtonViewHolder;
import androidx.picker.features.composable.title.ComposableTitleViewHolder;
import androidx.picker.features.composable.widget.ComposableAllAppSwitchViewHolder;
import androidx.picker.features.composable.widget.ComposableSwitchViewHolder;
import androidx.picker.widget.f0;
import androidx.picker.widget.u;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.database.entity.MultiDisplayPosition;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.search.ui.honeypot.presentation.DexSearchTipCardDialogLaunchActivity;
import com.honeyspace.search.ui.setting.CategoryPreferenceFragment;
import com.honeyspace.ui.honeypots.applist.presentation.AppsMonetizeContainer;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import com.sec.android.app.launcher.plugins.monetize.Monetize;
import f9.k2;
import g1.k0;
import hc.k3;
import ic.q;
import java.io.File;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.concurrent.CancellationException;
import ka.y1;
import kotlinx.coroutines.Job;
import u4.q0;

/* JADX INFO: loaded from: classes.dex */
public final class e extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f1448e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f1449h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ e(int i6, Object obj) {
        super(1);
        this.f1448e = i6;
        this.f1449h = obj;
    }

    public final void invoke(String str) {
        int i6 = this.f1448e;
        Object obj = this.f1449h;
        switch (i6) {
            case 4:
                gi.k.m(str, "it");
                v1.j jVar = (v1.j) obj;
                k9.c.N0(jVar.f24208l, str, ((Number) jVar.f24209m.getValue()).intValue());
                break;
            default:
                gi.k.m(str, "it");
                ComposableTitleViewHolder composableTitleViewHolder = (ComposableTitleViewHolder) obj;
                k9.c.N0(composableTitleViewHolder.titleView, str, composableTitleViewHolder.getHighlightColor());
                break;
        }
    }

    public final void invoke(Throwable th2) {
        switch (this.f1448e) {
            case 2:
                if (th2 != null) {
                    ((k0) this.f1449h).f11505h.setValue(new g1.i(th2));
                }
                Object obj = k0.f11497l;
                k0 k0Var = (k0) this.f1449h;
                synchronized (obj) {
                    k0.f11496k.remove(k0Var.c().getAbsolutePath());
                }
                return;
            case 14:
                Job.DefaultImpls.cancel$default((Job) this.f1449h, (CancellationException) null, 1, (Object) null);
                return;
            case 15:
                Job.DefaultImpls.cancel$default((Job) this.f1449h, (CancellationException) null, 1, (Object) null);
                return;
            default:
                ((q) this.f1449h).getClass();
                return;
        }
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        int i6 = this.f1448e;
        Object obj2 = this.f1449h;
        mm.n nVar = mm.n.f17980a;
        switch (i6) {
            case 2:
                invoke((Throwable) obj);
                return nVar;
            case 3:
                invoke(((Boolean) obj).booleanValue());
                return nVar;
            case 4:
                invoke((String) obj);
                return nVar;
            case 5:
                invoke(((Boolean) obj).booleanValue());
                return nVar;
            case 6:
                if (((Boolean) obj).booleanValue()) {
                    b2.d dVar = (b2.d) obj2;
                    HashSet hashSet = dVar.f3629b;
                    if (hashSet != null) {
                        if (hashSet.size() >= dVar.f3628a) {
                            return Boolean.FALSE;
                        }
                    } else {
                        gi.k.Z("selectedSet");
                        throw null;
                    }
                }
                return Boolean.TRUE;
            case 7:
                int iIntValue = ((Number) obj).intValue();
                return Integer.valueOf(iIntValue != 0 ? ((Resources) obj2).getDimensionPixelOffset(iIntValue) : 0);
            case 8:
                invoke(((Boolean) obj).booleanValue());
                return nVar;
            case 9:
                invoke(((Boolean) obj).booleanValue());
                return nVar;
            case 10:
                invoke((String) obj);
                return nVar;
            case 11:
                invoke(((Boolean) obj).booleanValue());
                return nVar;
            case 12:
                invoke(((Boolean) obj).booleanValue());
                return nVar;
            case 13:
                invoke(((Boolean) obj).booleanValue());
                return nVar;
            case 14:
                invoke((Throwable) obj);
                return nVar;
            case 15:
                invoke((Throwable) obj);
                return nVar;
            case 16:
                return Boolean.valueOf(gi.k.d(((File) obj).getName(), ((q0) obj2).f23650u + ".vcf"));
            case 17:
                LauncherActivityInfo launcherActivityInfo = (LauncherActivityInfo) obj;
                gi.k.m(launcherActivityInfo, "it");
                LauncherActivityInfo launcherActivityInfo2 = (LauncherActivityInfo) obj2;
                return Boolean.valueOf(launcherActivityInfo.getComponentName().equals(launcherActivityInfo2.getComponentName()) && gi.k.d(launcherActivityInfo.getUser(), launcherActivityInfo2.getUser()));
            case 18:
                AppWidgetProviderInfo appWidgetProviderInfo = (AppWidgetProviderInfo) obj;
                gi.k.m(appWidgetProviderInfo, "it");
                AppWidgetProviderInfo appWidgetProviderInfo2 = (AppWidgetProviderInfo) obj2;
                return Boolean.valueOf(appWidgetProviderInfo.provider.equals(appWidgetProviderInfo2.provider) && gi.k.d(appWidgetProviderInfo.getProfile(), appWidgetProviderInfo2.getProfile()));
            case 19:
                ItemData itemData = (ItemData) obj;
                gi.k.m(itemData, "it");
                return Boolean.valueOf(itemData.getId() == ((ItemData) obj2).getId());
            case 20:
                return Boolean.valueOf(((ItemGroupData) obj).getId() == ((ItemGroupData) obj2).getId());
            case 21:
                return Boolean.valueOf(((MultiDisplayPosition) obj).getId() == ((MultiDisplayPosition) obj2).getId());
            case 22:
                mm.f fVar = (mm.f) obj;
                gi.k.m(fVar, "it");
                return Boolean.valueOf(gi.k.d((ComponentKey) obj2, fVar.f17966e));
            case 23:
                invoke(((Boolean) obj).booleanValue());
                return nVar;
            case 24:
                invoke(((Boolean) obj).booleanValue());
                return nVar;
            case 25:
                invoke(((Boolean) obj).booleanValue());
                return nVar;
            case 26:
                Boolean bool = (Boolean) obj;
                y1 y1Var = (y1) obj2;
                LogTagBuildersKt.info(y1Var, "observer called");
                if (y1Var.f16418p.f15162j != null) {
                    gi.k.l(bool, "value");
                    if (bool.booleanValue()) {
                        y1.a(y1Var);
                        ga.g gVar = y1Var.w;
                        ja.d dVar2 = y1Var.f16418p;
                        if (gVar != null) {
                            View root = gVar.getRoot();
                            gi.k.l(root, "view.root");
                            Monetize monetize = dVar2.f15162j;
                            if (monetize != null) {
                                monetize.onInitialize(root);
                            }
                        }
                        if (y1Var.h().U0) {
                            ga.g gVar2 = y1Var.w;
                            AppsMonetizeContainer appsMonetizeContainer = gVar2 != null ? gVar2.f12105e : null;
                            if (appsMonetizeContainer != null) {
                                appsMonetizeContainer.setVisibility(0);
                            }
                            y1Var.h().H0(y1Var.getContext());
                            Monetize monetize2 = dVar2.f15162j;
                            if (monetize2 != null) {
                                monetize2.startMonetize();
                            }
                        }
                    }
                }
                return nVar;
            case 27:
                invoke(((Boolean) obj).booleanValue());
                return nVar;
            case 28:
                Integer num = (Integer) obj;
                k3 k3Var = (k3) obj2;
                ImageView imageView = k3Var.f13382y;
                if (imageView != null) {
                    ViewGroup.LayoutParams layoutParams = imageView.getLayoutParams();
                    gi.k.k(layoutParams, "null cannot be cast to non-null type android.widget.LinearLayout.LayoutParams");
                    LinearLayout.LayoutParams layoutParams2 = (LinearLayout.LayoutParams) layoutParams;
                    gi.k.l(num, "gravity");
                    layoutParams2.gravity = num.intValue();
                    ImageView imageView2 = k3Var.f13382y;
                    if (imageView2 != null) {
                        imageView2.setLayoutParams(layoutParams2);
                        return nVar;
                    }
                    gi.k.Z("moreTaskButtonView");
                    throw null;
                }
                gi.k.Z("moreTaskButtonView");
                throw null;
            default:
                invoke((Throwable) obj);
                return nVar;
        }
    }

    public final void invoke(boolean z2) {
        androidx.picker.widget.b bVar;
        int i6 = this.f1448e;
        int i10 = 0;
        Object obj = this.f1449h;
        switch (i6) {
            case 3:
                ((v1.e) obj).f24195o.setChecked(z2);
                return;
            case 5:
                ((v1.m) obj).t(!z2);
                return;
            case 8:
                ((ComposableCheckBoxViewHolder) obj).checkBox.setChecked(z2);
                return;
            case 9:
                ((ComposableRadioButtonViewHolder) obj).radioButton.setChecked(z2);
                return;
            case 11:
                ComposableAllAppSwitchViewHolder composableAllAppSwitchViewHolder = (ComposableAllAppSwitchViewHolder) obj;
                composableAllAppSwitchViewHolder.fromUser = false;
                composableAllAppSwitchViewHolder.f0switch.setChecked(z2);
                return;
            case 12:
                ((ComposableSwitchViewHolder) obj).f1switch.setChecked(z2);
                return;
            case 13:
                f0 f0Var = ((m2.e) obj).f17404a;
                if (f0Var == null || (bVar = ((u) f0Var.f2600e).f2776n) == null) {
                    return;
                }
                bVar.b(z2);
                return;
            case 23:
                k2 k2Var = ((DexSearchTipCardDialogLaunchActivity) obj).tipCardDataManager;
                if (k2Var != null) {
                    k2Var.b(z2);
                    return;
                } else {
                    gi.k.Z("tipCardDataManager");
                    throw null;
                }
            case 24:
                r9.n nVar = (r9.n) obj;
                nVar.f21416m.setSearchableEnable("WEB_SEARCH", z2);
                nVar.f21412i.c(150L);
                return;
            case 25:
                CategoryPreferenceFragment categoryPreferenceFragment = (CategoryPreferenceFragment) obj;
                categoryPreferenceFragment.v().b(z2);
                categoryPreferenceFragment.s().X(z2);
                categoryPreferenceFragment.u().setSearchableEnable("BRANCH", z2);
                return;
            default:
                ApplistViewModel applistViewModel = ((la.h) obj).f16805e;
                applistViewModel.getClass();
                LogTagBuildersKt.info(applistViewModel, "cancelDrag " + z2);
                if (z2) {
                    ArrayList arrayList = applistViewModel.f6666l0;
                    Iterator it = arrayList.iterator();
                    while (it.hasNext()) {
                        applistViewModel.C.removeIf(new com.honeyspace.ui.common.widget.d(4, new ma.k((BaseItem) it.next(), i10)));
                    }
                    arrayList.clear();
                    applistViewModel.f6681q0.clear();
                    applistViewModel.f6690t0.clear();
                    applistViewModel.l0(false, true);
                }
                applistViewModel.v0();
                return;
        }
    }
}
