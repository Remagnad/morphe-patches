package xf;

import android.app.Activity;
import android.content.Context;
import android.content.res.Configuration;
import android.os.Bundle;
import android.os.Trace;
import android.view.View;
import android.view.ViewGroup;
import com.honeyspace.common.Rune;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.BackgroundEffectOperator;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyData;
import com.honeyspace.sdk.HoneyInfo;
import com.honeyspace.sdk.HoneyScreen;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneySystemController;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.database.SpaceDataExtractor;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.ui.common.dump.GoogleApprovalDump;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.entity.HoneySpaceUIComponent;
import com.honeyspace.ui.common.iconview.LiveIconSupplier;
import com.honeyspace.ui.common.model.SpaceDataInjector;
import com.honeyspace.ui.common.parser.DataParser;
import com.honeyspace.ui.common.widget.HoneyAppWidgetHostHolder;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import org.xmlpull.v1.XmlPullParserException;

/* JADX INFO: loaded from: classes2.dex */
public final class p extends HoneySpaceUIComponent {

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final float f25695n;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final DataParser f25696e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final SpaceDataInjector f25697h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final SpaceDataExtractor f25698i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final GoogleApprovalDump f25699j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final HoneyAppWidgetHostHolder f25700k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final String f25701l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public ViewGroup f25702m;

    static {
        f25695n = Rune.Companion.getLOW_END_OPTIMIZATION() ? 0.98f : 0.998f;
    }

    @Inject
    public p(DataParser dataParser, SpaceDataInjector spaceDataInjector, SpaceDataExtractor spaceDataExtractor, GoogleApprovalDump googleApprovalDump, HoneyAppWidgetHostHolder honeyAppWidgetHostHolder) {
        gi.k.m(dataParser, "dataParser");
        gi.k.m(spaceDataInjector, "spaceDataInjector");
        gi.k.m(spaceDataExtractor, "spaceDataExtractor");
        gi.k.m(googleApprovalDump, "googleApprovalDump");
        gi.k.m(honeyAppWidgetHostHolder, "appWidgetHostHolder");
        this.f25696e = dataParser;
        this.f25697h = spaceDataInjector;
        this.f25698i = spaceDataExtractor;
        this.f25699j = googleApprovalDump;
        this.f25700k = honeyAppWidgetHostHolder;
        this.f25701l = "OneUiSpace";
    }

    public final Honey b(ViewGroup viewGroup, ItemGroupData itemGroupData, Bundle bundle, boolean z2) {
        Honey honeyCreateHoney = createHoney(new HoneyInfo(null, itemGroupData.getRefPackageName(), itemGroupData.getType(), 1, null), new HoneyData(itemGroupData.getId(), null, null, bundle, 6, null));
        if (honeyCreateHoney == null) {
            return null;
        }
        LogTagBuildersKt.info(this, "addScreen() honey : " + honeyCreateHoney + " enableDrawMonitor=" + z2);
        if (z2) {
            honeyCreateHoney.setEnableDrawingMonitor();
        }
        viewGroup.addView(honeyCreateHoney.getView());
        return honeyCreateHoney;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object c(ViewGroup viewGroup, byte[] bArr, Bundle bundle, Continuation continuation) {
        e eVar;
        if (continuation instanceof e) {
            eVar = (e) continuation;
            int i6 = eVar.f25647i;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                eVar.f25647i = i6 - Integer.MIN_VALUE;
            } else {
                eVar = new e(this, continuation);
            }
        } else {
            eVar = new e(this, continuation);
        }
        Object obj = eVar.f25645e;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = eVar.f25647i;
        mm.n nVar = mm.n.f17980a;
        try {
            if (i10 == 0) {
                uh.a.l0(obj);
                Trace.beginSection("OneUiSpace addScreens");
                eVar.f25647i = 1;
                d(viewGroup, bArr, bundle);
                if (nVar == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i10 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            Trace.endSection();
            return nVar;
        } catch (Throwable th2) {
            Trace.endSection();
            throw th2;
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x001d  */
    @Override // com.honeyspace.ui.common.entity.HoneySpaceUIComponent, com.honeyspace.sdk.HoneySpace
    public final Object compose(ViewGroup viewGroup, byte[] bArr, Bundle bundle, Continuation continuation) {
        g gVar;
        p pVar;
        ViewGroup viewGroup2;
        byte[] bArr2;
        Bundle bundle2;
        if (continuation instanceof g) {
            gVar = (g) continuation;
            int i6 = gVar.f25661m;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                gVar.f25661m = i6 - Integer.MIN_VALUE;
            } else {
                gVar = new g(this, continuation);
            }
        } else {
            gVar = new g(this, continuation);
        }
        Object obj = gVar.f25659k;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = gVar.f25661m;
        mm.n nVar = mm.n.f17980a;
        try {
            if (i10 == 0) {
                uh.a.l0(obj);
                this.f25702m = viewGroup;
                Trace.beginSection("OneUiSpace compose");
                gVar.f25655e = this;
                gVar.f25656h = viewGroup;
                gVar.f25657i = bArr;
                gVar.f25658j = bundle;
                gVar.f25661m = 1;
                if (super.compose(viewGroup, bArr, bundle, gVar) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                pVar = this;
                viewGroup2 = viewGroup;
                bArr2 = bArr;
                bundle2 = bundle;
            } else {
                if (i10 != 1) {
                    if (i10 == 2) {
                        uh.a.l0(obj);
                    }
                    if (i10 == 3) {
                        uh.a.l0(obj);
                    }
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                Bundle bundle3 = gVar.f25658j;
                byte[] bArr3 = gVar.f25657i;
                ViewGroup viewGroup3 = gVar.f25656h;
                p pVar2 = gVar.f25655e;
                uh.a.l0(obj);
                bundle2 = bundle3;
                bArr2 = bArr3;
                viewGroup2 = viewGroup3;
                pVar = pVar2;
            }
            Trace.endSection();
            if (pVar.getHoneyDataSource().getAllHoneyGroupData().isEmpty()) {
                CoroutineDispatcher coroutineDispatcher = Dispatchers.getDefault();
                i iVar = new i(pVar, bArr2, viewGroup2, bundle2, null);
                gVar.f25655e = null;
                gVar.f25656h = null;
                gVar.f25657i = null;
                gVar.f25658j = null;
                gVar.f25661m = 2;
                return BuildersKt.withContext(coroutineDispatcher, iVar, gVar) == coroutine_suspended ? coroutine_suspended : nVar;
            }
            try {
                Trace.beginSection("fillDefaultData");
                pVar.f25696e.fillDefaultData();
                Trace.endSection();
                gVar.f25655e = null;
                gVar.f25656h = null;
                gVar.f25657i = null;
                gVar.f25658j = null;
                gVar.f25661m = 3;
                return pVar.c(viewGroup2, bArr2, bundle2, gVar) == coroutine_suspended ? coroutine_suspended : nVar;
            } catch (Throwable th2) {
                Trace.endSection();
                throw th2;
            }
        } catch (Throwable th3) {
            Trace.endSection();
            throw th3;
        }
    }

    @Override // com.honeyspace.ui.common.entity.HoneySpaceUIComponent, com.honeyspace.sdk.HoneySpace
    public final void configurationChanged(Context context, Configuration configuration, int i6, boolean z2) {
        gi.k.m(context, "uiContext");
        gi.k.m(configuration, "newConfig");
        if (isUIModeChanged(i6)) {
            super.onUiModeChanged(context);
        }
        List<Honey> honeys = getHoneys();
        ArrayList arrayList = new ArrayList();
        for (Object obj : honeys) {
            if (obj instanceof HoneyScreen) {
                arrayList.add(obj);
            }
        }
        boolean z3 = z2 && configuration.semDisplayDeviceType == 5;
        HoneyScreen.Name currentHoneyScreen = (getSystemController().isRunning(HoneySystemController.RunningTransition.GESTURE) || z3) ? HoneyScreen.Name.HOME : getHoneyScreenManager().getCurrentHoneyScreen();
        if (z3) {
            getHoneyScreenManager().gotoScreen(HomeScreen.Normal.INSTANCE);
        }
        ArrayList arrayList2 = new ArrayList();
        ArrayList arrayList3 = new ArrayList();
        for (Object obj2 : arrayList) {
            if (((HoneyScreen) obj2).getName() == currentHoneyScreen) {
                arrayList2.add(obj2);
            } else {
                arrayList3.add(obj2);
            }
        }
        mm.f fVar = new mm.f(arrayList2, arrayList3);
        List list = (List) fVar.a();
        List list2 = (List) fVar.b();
        HoneyScreen honeyScreen = (HoneyScreen) list.get(0);
        if (list.size() > 1) {
            LogTagBuildersKt.warn(this, "configurationChanged() : CurrentScreen size is over 1. " + honeyScreen);
        }
        this.f25700k.refreshHost();
        gi.k.k(honeyScreen, "null cannot be cast to non-null type com.honeyspace.sdk.Honey");
        ((Honey) honeyScreen).setEnableDrawingMonitor();
        honeyScreen.configurationChanged(configuration, i6, z2);
        BackgroundEffectOperator.DefaultImpls.checkAndUpdateBackgroundEffect$default(honeyScreen, false, 1, null);
        LogTagBuildersKt.info(this, "configurationChanged() firstScreen = " + honeyScreen);
        if (!list2.isEmpty()) {
            BuildersKt__Builders_commonKt.launch$default(getHoneySpaceScope(), getMainDispatcher(), null, new l(honeyScreen, this, list2, configuration, i6, z2, null), 2, null);
        }
    }

    /* JADX WARN: Code duplicated, block: B:29:0x00aa  */
    /* JADX WARN: Code duplicated, block: B:40:0x00d8  */
    public final void d(ViewGroup viewGroup, byte[] bArr, Bundle bundle) throws XmlPullParserException, IOException {
        boolean z2;
        Honey honeyB;
        Honey honeyB2;
        if (bArr != null) {
            this.f25697h.injectSpaceData(bArr);
        }
        this.f25700k.refreshHost();
        List<ItemGroupData> allScreens = getHoneyDataSource().getAllScreens();
        LogTagBuildersKt.info(this, "compose() screenList : " + allScreens);
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        for (Object obj : allScreens) {
            if (gi.k.d(((ItemGroupData) obj).getType(), HoneyType.HOME_SCREEN.getType())) {
                arrayList.add(obj);
            } else {
                arrayList2.add(obj);
            }
        }
        ItemGroupData itemGroupData = (ItemGroupData) arrayList.get(0);
        if (arrayList.size() > 1) {
            LogTagBuildersKt.warn(this, "compose() : HomeScreen size is over 1. " + arrayList);
        }
        if (itemGroupData != null) {
            ViewGroup viewGroup2 = this.f25702m;
            if (viewGroup2 != null && viewGroup2.getVisibility() == 0) {
                ViewGroup viewGroup3 = this.f25702m;
                gi.k.k(viewGroup3, "null cannot be cast to non-null type android.view.ViewGroup");
                View childAt = viewGroup3.getChildAt(0);
                Context context = childAt != null ? childAt.getContext() : null;
                gi.k.k(context, "null cannot be cast to non-null type android.app.Activity");
                if (((Activity) context).semIsResumed()) {
                    z2 = true;
                } else {
                    z2 = false;
                }
            } else {
                z2 = false;
            }
            if (z2) {
                String lastScreenType = getLastScreenType();
                if (lastScreenType != null) {
                    List<ItemGroupData> screen = getHoneyDataSource().getScreen(lastScreenType);
                    if (screen.isEmpty()) {
                        honeyB2 = b(viewGroup, itemGroupData, bundle, true);
                    } else {
                        b(viewGroup, itemGroupData, bundle, true);
                        honeyB2 = b(viewGroup, screen.get(0), bundle, false);
                    }
                    if (honeyB2 == null) {
                        honeyB = b(viewGroup, itemGroupData, bundle, true);
                    } else {
                        honeyB = honeyB2;
                    }
                } else {
                    honeyB = b(viewGroup, itemGroupData, bundle, true);
                }
                goToLastInnerMode();
                BuildersKt__Builders_commonKt.launch$default(getHoneySpaceScope(), getMainDispatcher(), null, new f(honeyB, this, arrayList2, lastScreenType, viewGroup, null), 2, null);
                return;
            }
        }
        Iterator<T> it = allScreens.iterator();
        while (it.hasNext()) {
            b(viewGroup, (ItemGroupData) it.next(), bundle, false);
        }
    }

    @Override // com.honeyspace.ui.common.entity.HoneySpaceUIComponent
    public final void dump(String str, PrintWriter printWriter, boolean z2, List list) {
        gi.k.m(str, "prefix");
        gi.k.m(printWriter, "writer");
        gi.k.m(list, "honeys");
        if (z2) {
            this.f25699j.dump(str, printWriter, list);
            return;
        }
        ArrayList arrayList = new ArrayList();
        for (Object obj : list) {
            if (obj instanceof HoneyPot) {
                arrayList.add(obj);
            }
        }
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            ((HoneyPot) it.next()).dump(str, printWriter, false);
        }
    }

    @Override // com.honeyspace.sdk.HoneySpace
    public final Object extractSpaceData(String str, Continuation continuation) {
        return this.f25698i.extract(str, continuation);
    }

    @Override // com.honeyspace.ui.common.entity.ViewModelOwnerHoneySpace, com.honeyspace.sdk.HoneySpace
    public final View getRootView() {
        return this.f25702m;
    }

    @Override // com.honeyspace.ui.common.entity.HoneySpaceUIComponent, com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f25701l;
    }

    @Override // com.honeyspace.ui.common.entity.HoneySpaceUIComponent, com.honeyspace.ui.common.entity.ViewModelOwnerHoneySpace, com.honeyspace.sdk.HoneySpace
    public final void onCreate() {
        Flow flowOnEach;
        super.onCreate();
        LiveIconSupplier.Companion.clearIconMap();
        MutableSharedFlow event = HoneySharedDataKt.getEvent(getHoneySharedData(), "OverviewToggleOnHomeTop");
        if (event == null || (flowOnEach = FlowKt.onEach(event, new o(this, null))) == null) {
            return;
        }
        FlowKt.launchIn(flowOnEach, getHoneySpaceScope());
    }
}
