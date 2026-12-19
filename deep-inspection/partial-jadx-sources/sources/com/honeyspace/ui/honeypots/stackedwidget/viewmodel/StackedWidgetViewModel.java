package com.honeyspace.ui.honeypots.stackedwidget.viewmodel;

import android.animation.ValueAnimator;
import android.appwidget.AppWidgetHostView;
import android.appwidget.AppWidgetManager;
import android.content.ComponentName;
import android.content.Context;
import android.os.Bundle;
import android.os.UserHandle;
import android.util.Size;
import android.view.View;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.ViewModel;
import androidx.lifecycle.ViewModelKt;
import cd.e;
import cd.f;
import cd.g;
import cn.n;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.utils.ExtensionFloat;
import com.honeyspace.sdk.ActivityResultInfo;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.PackageOperation;
import com.honeyspace.sdk.source.entity.PendingItem;
import com.honeyspace.sdk.source.entity.StackedWidgetCallback;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.intelligentPlatform.SmartSuggestionsHelper;
import com.honeyspace.ui.common.model.PackageEventOperator;
import com.honeyspace.ui.common.widget.HoneyAppWidgetHost;
import com.honeyspace.ui.common.widget.ResizeResult;
import com.honeyspace.ui.common.widget.WidgetSizeUtil;
import dagger.hilt.android.qualifiers.ApplicationContext;
import dd.a;
import eb.k1;
import gi.k;
import hd.d;
import java.util.ArrayList;
import java.util.Iterator;
import javax.inject.Inject;
import jc.c0;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.SharedFlowKt;
import um.c;

/* JADX INFO: loaded from: classes2.dex */
public final class StackedWidgetViewModel extends ViewModel implements LogTag {
    public final MutableLiveData A;
    public final MutableLiveData B;
    public final MutableLiveData C;
    public final MutableLiveData D;
    public final MutableLiveData E;
    public final MutableLiveData F;
    public final MutableLiveData G;
    public final MutableLiveData H;
    public final MutableLiveData I;
    public final MutableLiveData J;
    public final MutableLiveData K;
    public final MutableLiveData L;
    public final MutableLiveData M;
    public final MutableLiveData N;
    public final MutableLiveData O;
    public final MutableLiveData P;
    public final MutableLiveData Q;
    public final MutableLiveData R;
    public final MutableLiveData S;
    public final MutableLiveData T;
    public final MutableLiveData U;
    public final MutableLiveData V;
    public final MutableLiveData W;
    public final MutableLiveData X;
    public final MutableSharedFlow Y;
    public Job Z;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public StackedWidgetCallback f7122a0;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public boolean f7123b0;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public boolean f7124c0;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public float f7125d0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f7126e;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public Job f7127e0;
    public boolean f0;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public boolean f7128g0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final a f7129h;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public c f7130h0;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final HoneyScreenManager f7131i;

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public f f7132i0;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final WidgetSizeUtil f7133j;

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public final MutableLiveData f7134j0;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final PackageEventOperator f7135k;

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    public final MutableLiveData f7136k0;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final SmartSuggestionsHelper f7137l;

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public boolean f7138l0;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final SALogging f7139m;

    /* JADX INFO: renamed from: m0, reason: collision with root package name */
    public e f7140m0;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final String f7141n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public MutableSharedFlow f7142o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public HoneyPot f7143p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public HoneyAppWidgetHost f7144q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f7145r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public g f7146s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public HoneyState f7147t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final MutableLiveData f7148u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final MutableLiveData f7149v;
    public final ArrayList w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final ArrayList f7150x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final MutableLiveData f7151y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final MutableLiveData f7152z;

    @Inject
    public StackedWidgetViewModel(@ApplicationContext Context context, a aVar, HoneyScreenManager honeyScreenManager, WidgetSizeUtil widgetSizeUtil, PackageEventOperator<f> packageEventOperator, SmartSuggestionsHelper smartSuggestionsHelper, SALogging sALogging) {
        k.m(context, "context");
        k.m(aVar, "stackedWidgetRepository");
        k.m(honeyScreenManager, "honeyScreenManager");
        k.m(widgetSizeUtil, "widgetSizeUtil");
        k.m(packageEventOperator, "packageEventOperator");
        k.m(smartSuggestionsHelper, "smartSuggestionsHelper");
        k.m(sALogging, "saLogging");
        this.f7126e = context;
        this.f7129h = aVar;
        this.f7131i = honeyScreenManager;
        this.f7133j = widgetSizeUtil;
        this.f7135k = packageEventOperator;
        this.f7137l = smartSuggestionsHelper;
        this.f7139m = sALogging;
        this.f7141n = "StackedWidgetViewModel";
        this.f7147t = HomeScreen.Normal.INSTANCE;
        MutableLiveData mutableLiveData = new MutableLiveData(null);
        this.f7148u = mutableLiveData;
        this.f7149v = mutableLiveData;
        ArrayList arrayList = new ArrayList();
        this.w = arrayList;
        this.f7150x = arrayList;
        Boolean bool = Boolean.FALSE;
        MutableLiveData mutableLiveData2 = new MutableLiveData(bool);
        this.f7151y = mutableLiveData2;
        this.f7152z = mutableLiveData2;
        MutableLiveData mutableLiveData3 = new MutableLiveData(bool);
        this.A = mutableLiveData3;
        this.B = mutableLiveData3;
        MutableLiveData mutableLiveData4 = new MutableLiveData(bool);
        this.C = mutableLiveData4;
        this.D = mutableLiveData4;
        Float fValueOf = Float.valueOf(0.0f);
        MutableLiveData mutableLiveData5 = new MutableLiveData(fValueOf);
        this.E = mutableLiveData5;
        this.F = mutableLiveData5;
        MutableLiveData mutableLiveData6 = new MutableLiveData(fValueOf);
        this.G = mutableLiveData6;
        this.H = mutableLiveData6;
        MutableLiveData mutableLiveData7 = new MutableLiveData(fValueOf);
        this.I = mutableLiveData7;
        this.J = mutableLiveData7;
        MutableLiveData mutableLiveData8 = new MutableLiveData(fValueOf);
        this.K = mutableLiveData8;
        this.L = mutableLiveData8;
        MutableLiveData mutableLiveData9 = new MutableLiveData(fValueOf);
        this.M = mutableLiveData9;
        this.N = mutableLiveData9;
        MutableLiveData mutableLiveData10 = new MutableLiveData(fValueOf);
        this.O = mutableLiveData10;
        this.P = mutableLiveData10;
        MutableLiveData mutableLiveData11 = new MutableLiveData(0);
        this.Q = mutableLiveData11;
        this.R = mutableLiveData11;
        MutableLiveData mutableLiveData12 = new MutableLiveData(0);
        this.S = mutableLiveData12;
        this.T = mutableLiveData12;
        Boolean bool2 = Boolean.TRUE;
        MutableLiveData mutableLiveData13 = new MutableLiveData(bool2);
        this.U = mutableLiveData13;
        this.V = mutableLiveData13;
        new MutableLiveData(0);
        MutableLiveData mutableLiveData14 = new MutableLiveData(bool2);
        this.W = mutableLiveData14;
        this.X = mutableLiveData14;
        this.Y = SharedFlowKt.MutableSharedFlow$default(0, 0, null, 7, null);
        MutableLiveData mutableLiveData15 = new MutableLiveData(bool);
        this.f7134j0 = mutableLiveData15;
        this.f7136k0 = mutableLiveData15;
        FlowKt.launchIn(FlowKt.onEach(((ad.e) aVar).f405i, new hd.f(this, null)), ViewModelKt.getViewModelScope(this));
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0016  */
    public static final Object a(StackedWidgetViewModel stackedWidgetViewModel, PackageOperation packageOperation, Continuation continuation) {
        hd.c cVar;
        stackedWidgetViewModel.getClass();
        if (continuation instanceof hd.c) {
            cVar = (hd.c) continuation;
            int i6 = cVar.f13596k;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                cVar.f13596k = i6 - Integer.MIN_VALUE;
            } else {
                cVar = new hd.c(stackedWidgetViewModel, continuation);
            }
        } else {
            cVar = new hd.c(stackedWidgetViewModel, continuation);
        }
        hd.c cVar2 = cVar;
        Object obj = cVar2.f13594i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = cVar2.f13596k;
        int i11 = 1;
        if (i10 == 0) {
            uh.a.l0(obj);
            boolean z2 = packageOperation instanceof PackageOperation.Removed;
            ArrayList arrayList = stackedWidgetViewModel.w;
            if (z2) {
                ArrayList arrayList2 = new ArrayList(n.u0(arrayList, 10));
                Iterator it = arrayList.iterator();
                while (it.hasNext()) {
                    arrayList2.add(((e) it.next()).f4532a);
                }
                d dVar = new d(stackedWidgetViewModel, 0);
                stackedWidgetViewModel.f7135k.handlePackageRemoved(arrayList2, (PackageOperation.Removed) packageOperation, dVar);
            } else if (packageOperation instanceof PackageOperation.Changed) {
                PackageEventOperator packageEventOperator = stackedWidgetViewModel.f7135k;
                ArrayList arrayList3 = new ArrayList(n.u0(arrayList, 10));
                Iterator it2 = arrayList.iterator();
                while (it2.hasNext()) {
                    arrayList3.add(((e) it2.next()).f4532a);
                }
                c0 c0Var = c0.f15210q;
                c0 c0Var2 = c0.f15211r;
                c0 c0Var3 = c0.f15212s;
                d dVar2 = new d(stackedWidgetViewModel, i11);
                cVar2.f13592e = stackedWidgetViewModel;
                cVar2.f13593h = packageOperation;
                cVar2.f13596k = 1;
                if (packageEventOperator.handlePackageChanged(arrayList3, (PackageOperation.Changed) packageOperation, true, null, c0Var, c0Var2, c0Var3, dVar2, cVar2) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
            return mm.n.f17980a;
        }
        if (i10 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        packageOperation = cVar2.f13593h;
        stackedWidgetViewModel = cVar2.f13592e;
        uh.a.l0(obj);
        if (k.d(((PackageOperation.Changed) packageOperation).getPackageName(), SmartSuggestionsHelper.SMART_SUGGESTIONS_PACKAGE)) {
            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(stackedWidgetViewModel), Dispatchers.getDefault(), null, new hd.e(stackedWidgetViewModel, null), 2, null);
        }
        return mm.n.f17980a;
    }

    public final void b(BaseItem baseItem, int i6) {
        boolean z2;
        int i10;
        k.m(baseItem, "addItem");
        if (baseItem instanceof PendingItem) {
            ad.e eVar = (ad.e) this.f7129h;
            int newHoneyId = eVar.f403e.getNewHoneyId();
            PendingItem pendingItem = (PendingItem) baseItem;
            ComponentName componentName = pendingItem.getComponentName();
            UserHandle user = pendingItem.getUser();
            int iAllocateAppWidgetId = i().allocateAppWidgetId();
            HoneyAppWidgetHost honeyAppWidgetHostI = i();
            if (AppWidgetManager.getInstance(this.f7126e).bindAppWidgetIdIfAllowed(iAllocateAppWidgetId, user, componentName, new Bundle())) {
                z2 = true;
            } else {
                honeyAppWidgetHostI.deleteAppWidgetId(iAllocateAppWidgetId, "by stack widget bind");
                z2 = false;
            }
            if (z2) {
                i10 = iAllocateAppWidgetId;
            } else {
                LogTagBuildersKt.info(this, "Unable to bind app widget id : " + iAllocateAppWidgetId + ", component : " + componentName);
                i10 = -1;
            }
            String strFlattenToShortString = pendingItem.getComponentName().flattenToShortString();
            k.l(strFlattenToShortString, "addItem.componentName.flattenToShortString()");
            g gVar = this.f7146s;
            int spanX = gVar != null ? gVar.f4546b : pendingItem.getSpanX();
            g gVar2 = this.f7146s;
            f fVar = new f(newHoneyId, i10, strFlattenToShortString, spanX, gVar2 != null ? gVar2.f4547c : pendingItem.getSpanY(), pendingItem.getUser(), i6, 0, false, 384);
            c cVar = this.f7130h0;
            if (cVar == null) {
                k.Z("widgetConfigurationRunnable");
                throw null;
            }
            if (((Boolean) cVar.invoke(Integer.valueOf(fVar.f4536h))).booleanValue()) {
                this.f7132i0 = fVar;
                return;
            }
            MutableLiveData mutableLiveData = this.W;
            mutableLiveData.setValue(Boolean.TRUE);
            c(i6, null, fVar);
            eVar.b(fVar, this.f7145r);
            mutableLiveData.setValue(Boolean.FALSE);
            SALogging.insertEventLog$default(this.f7139m, this.f7126e, SALogging.Constants.Screen.EDIT_STACKED_WIDGETS, SALogging.Constants.Event.STACKED_WIDGET_ADDWIDGET, 0L, "2", null, 40, null);
        }
    }

    public final void c(int i6, View view, f fVar) {
        ArrayList arrayList = this.w;
        ArrayList arrayList2 = new ArrayList();
        Iterator it = arrayList.iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            Object next = it.next();
            if (((e) next).f4532a.f4541m >= i6) {
                arrayList2.add(next);
            }
        }
        Iterator it2 = arrayList2.iterator();
        while (it2.hasNext()) {
            f fVar2 = ((e) it2.next()).f4532a;
            fVar2.f4541m++;
            ((ad.e) this.f7129h).c(fVar2, this.f7145r);
        }
        if (arrayList.size() >= i6) {
            arrayList.add(i6, new e(0, view, fVar));
            return;
        }
        LogTagBuildersKt.warn(this, "addWidgetToChildItems. wrong rank! size=" + arrayList.size() + ", rank=" + i6);
    }

    public final void d(boolean z2) {
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        valueAnimatorOfFloat.setDuration(300L);
        valueAnimatorOfFloat.addUpdateListener(new k1(this, z2));
        valueAnimatorOfFloat.start();
    }

    public final void e(String str) {
        if (this.f7132i0 != null) {
            LogTagBuildersKt.info(this, "cancel config activity due to ".concat(str));
            s(new ActivityResultInfo(5, 0, null));
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void f(boolean z2) {
        this.f7123b0 = z2;
        this.f7124c0 = false;
        Float f10 = (Float) this.G.getValue();
        this.f7125d0 = f10 == null ? this.f7125d0 : f10.floatValue();
        this.E.setValue(Float.valueOf(1.0f));
        this.Z = null;
    }

    public final mm.n g(f fVar, boolean z2, String str) {
        Object next;
        k.m(fVar, ParserConstants.TAG_ITEM);
        ArrayList arrayList = this.w;
        Iterator it = arrayList.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!k.d(((e) next).f4532a, fVar));
        e eVar = (e) next;
        if (eVar == null) {
            return null;
        }
        int i6 = this.f7145r;
        f fVar2 = eVar.f4532a;
        LogTagBuildersKt.info(this, "Id=" + i6 + ", delete child item appWidgetId=" + fVar2.f4536h);
        MutableLiveData mutableLiveData = this.C;
        mutableLiveData.setValue(Boolean.FALSE);
        if (z2) {
            i().deleteAppWidgetId(fVar2.f4536h, "By Stacked widget - ".concat(str));
        }
        arrayList.remove(eVar);
        ad.e eVar2 = (ad.e) this.f7129h;
        eVar2.a(fVar2, "by package remove");
        ArrayList arrayList2 = new ArrayList();
        for (Object obj : arrayList) {
            if (((e) obj).f4532a.f4541m > fVar2.f4541m) {
                arrayList2.add(obj);
            }
        }
        Iterator it2 = arrayList2.iterator();
        while (it2.hasNext()) {
            f fVar3 = ((e) it2.next()).f4532a;
            fVar3.f4541m--;
            eVar2.c(fVar3, this.f7145r);
        }
        mutableLiveData.setValue(Boolean.TRUE);
        return mm.n.f17980a;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f7141n;
    }

    public final void h(int i6, boolean z2) {
        Object next;
        ArrayList arrayList = this.w;
        Iterator it = arrayList.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!(((e) next).f4532a.f4536h == i6));
        e eVar = (e) next;
        if (eVar != null) {
            int i10 = this.f7145r;
            f fVar = eVar.f4532a;
            LogTagBuildersKt.info(this, "Id=" + i10 + ", delete from Edit appWidgetId = " + fVar.f4536h);
            MutableLiveData mutableLiveData = this.W;
            mutableLiveData.setValue(Boolean.TRUE);
            if (z2) {
                i().deleteAppWidgetId(fVar.f4536h, "by stack widget");
            }
            arrayList.remove(eVar);
            ad.e eVar2 = (ad.e) this.f7129h;
            eVar2.a(fVar, "by user");
            ArrayList arrayList2 = new ArrayList();
            for (Object obj : arrayList) {
                if (((e) obj).f4532a.f4541m > fVar.f4541m) {
                    arrayList2.add(obj);
                }
            }
            Iterator it2 = arrayList2.iterator();
            while (it2.hasNext()) {
                f fVar2 = ((e) it2.next()).f4532a;
                fVar2.f4541m--;
                eVar2.c(fVar2, this.f7145r);
            }
            mutableLiveData.setValue(Boolean.FALSE);
            this.A.setValue(Boolean.TRUE);
            SALogging.insertEventLog$default(this.f7139m, this.f7126e, SALogging.Constants.Screen.EDIT_STACKED_WIDGETS, SALogging.Constants.Event.STACKED_WIDGET_DELETEWIDGET, 0L, "1", null, 40, null);
            if (!arrayList.isEmpty() || this.f0) {
                return;
            }
            HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(this.f7131i, HomeScreen.Normal.INSTANCE, 0.0f, false, false, false, false, false, 450L, 0.0f, 382, null);
        }
    }

    public final HoneyAppWidgetHost i() {
        HoneyAppWidgetHost honeyAppWidgetHost = this.f7144q;
        if (honeyAppWidgetHost != null) {
            return honeyAppWidgetHost;
        }
        k.Z("appWidgetHost");
        throw null;
    }

    public final boolean j() {
        return this.w.size() < 7;
    }

    public final ArrayList k() {
        ArrayList arrayList = this.w;
        ArrayList arrayList2 = new ArrayList();
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            ComponentName componentNameUnflattenFromString = ComponentName.unflattenFromString(((e) it.next()).f4532a.f4537i);
            if (componentNameUnflattenFromString != null) {
                arrayList2.add(componentNameUnflattenFromString);
            }
        }
        return arrayList2;
    }

    public final int l() {
        WidgetSizeUtil.Companion companion = WidgetSizeUtil.Companion;
        return WidgetSizeUtil.Companion.getDefaultWidgetPadding$default(companion, p().getContext(), 0.0f, 2, null).right + WidgetSizeUtil.Companion.getDefaultWidgetPadding$default(companion, p().getContext(), 0.0f, 2, null).left;
    }

    public final int m() {
        WidgetSizeUtil.Companion companion = WidgetSizeUtil.Companion;
        return WidgetSizeUtil.Companion.getDefaultWidgetPadding$default(companion, p().getContext(), 0.0f, 2, null).top + WidgetSizeUtil.Companion.getDefaultWidgetPadding$default(companion, p().getContext(), 0.0f, 2, null).bottom;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final Size n() {
        int iQ;
        Integer num = (Integer) this.Q.getValue();
        int iQ2 = 0;
        if (num != null) {
            iQ = (int) (q() * (num.intValue() - l()));
        } else {
            iQ = 0;
        }
        Integer num2 = (Integer) this.S.getValue();
        if (num2 != null) {
            iQ2 = (int) (q() * (num2.intValue() - m()));
        }
        return new Size(iQ, iQ2);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final int o() {
        cd.d dVar;
        cd.c cVar = (cd.c) this.f7148u.getValue();
        if (cVar == null || (dVar = cVar.f4520b) == null) {
            return 0;
        }
        return (dVar.f4526i - n().getWidth()) - dVar.f4529l;
    }

    public final HoneyPot p() {
        HoneyPot honeyPot = this.f7143p;
        if (honeyPot != null) {
            return honeyPot;
        }
        k.Z("parentHoneyPot");
        throw null;
    }

    public final float q() {
        g gVar = this.f7146s;
        if (gVar == null) {
            return 0.8f;
        }
        if (p().getContext().getResources().getConfiguration().orientation == 2) {
            return (gVar.f4546b >= 4 || gVar.f4547c >= 4) ? 0.6f : 0.8f;
        }
        return gVar.f4547c >= 4 ? 0.58f : 0.8f;
    }

    public final boolean r() {
        int size = this.f7150x.size();
        int size2 = ((ad.e) this.f7129h).f403e.getHoneyData(ContainerType.STACK_WIDGET, this.f7145r).size();
        StringBuilder sbS = android.support.v4.media.e.s("itemId=", this.f7145r, " isStackedWidgetRemoveNeeded - childItemsCount: ", size, ", childCountFromRepository: ");
        sbS.append(size2);
        LogTagBuildersKt.info(this, sbS.toString());
        return size <= 1 && size2 <= 1;
    }

    public final void s(ActivityResultInfo activityResultInfo) {
        if (activityResultInfo == null) {
            this.f7132i0 = null;
            return;
        }
        if (this.f7132i0 == null) {
            return;
        }
        int i6 = this.f7145r;
        int requestCode = activityResultInfo.getRequestCode();
        int resultCode = activityResultInfo.getResultCode();
        StringBuilder sbS = android.support.v4.media.e.s("Id=", i6, ", Activity result received  requestCode : ", requestCode, ", resultCode : ");
        sbS.append(resultCode);
        LogTagBuildersKt.info(this, sbS.toString());
        if (activityResultInfo.getRequestCode() == 5) {
            int resultCode2 = activityResultInfo.getResultCode();
            if (resultCode2 != -1) {
                if (resultCode2 != 0) {
                    return;
                }
                f fVar = this.f7132i0;
                if (fVar != null) {
                    LogTagBuildersKt.info(this, "Id=" + this.f7145r + ", activity result canceled");
                    i().deleteAppWidgetId(fVar.f4536h, "by stack widget - Activity.RESULT_CANCELED");
                }
                this.f7132i0 = null;
                return;
            }
            f fVar2 = this.f7132i0;
            if (fVar2 != null) {
                LogTagBuildersKt.info(this, "Id=" + this.f7145r + ", activity result OK");
                MutableLiveData mutableLiveData = this.W;
                Boolean bool = Boolean.TRUE;
                mutableLiveData.setValue(bool);
                c(fVar2.f4541m, null, fVar2);
                ((ad.e) this.f7129h).b(fVar2, this.f7145r);
                mutableLiveData.setValue(Boolean.FALSE);
                if (k.d(this.f7147t, HomeScreen.StackedWidgetEdit.INSTANCE) || k.d(this.f7147t, HomeScreen.EditStackWidgetList.INSTANCE)) {
                    this.A.setValue(bool);
                }
                SALogging.insertEventLog$default(this.f7139m, this.f7126e, SALogging.Constants.Screen.EDIT_STACKED_WIDGETS, SALogging.Constants.Event.STACKED_WIDGET_ADDWIDGET, 0L, "2", null, 40, null);
            }
            this.f7132i0 = null;
        }
    }

    public final void t(int i6) {
        if (i6 >= 0) {
            ArrayList arrayList = this.w;
            if (i6 < arrayList.size()) {
                LogTagBuildersKt.info(this, "pop widget rank=" + i6);
                MutableLiveData mutableLiveData = this.W;
                mutableLiveData.setValue(Boolean.TRUE);
                this.f7140m0 = (e) arrayList.get(i6);
                arrayList.remove(i6);
                ArrayList arrayList2 = new ArrayList();
                for (Object obj : arrayList) {
                    if (((e) obj).f4532a.f4541m >= i6) {
                        arrayList2.add(obj);
                    }
                }
                Iterator it = arrayList2.iterator();
                while (it.hasNext()) {
                    f fVar = ((e) it.next()).f4532a;
                    fVar.f4541m--;
                    ((ad.e) this.f7129h).c(fVar, this.f7145r);
                }
                mutableLiveData.setValue(Boolean.FALSE);
                return;
            }
        }
        LogTagBuildersKt.info(this, "failed pop widget rank=" + i6);
    }

    public final void u() {
        g gVar = this.f7146s;
        int i6 = gVar != null ? gVar.f4548d : 0;
        if (i6 == -1) {
            LogTagBuildersKt.info(this, "recoverPreviousWidgetPage() return, prevIdx: " + i6);
        } else {
            LogTagBuildersKt.info(this, "recoverPreviousWidgetPage() snap to prevIdx: " + i6);
            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new hd.k(this, i6, null), 3, null);
        }
    }

    public final void updateCurrentPage(int i6) {
        LogTagBuildersKt.info(this, "Id=" + this.f7145r + ", updateCurrentPage page=" + i6);
        g gVar = this.f7146s;
        if (gVar != null) {
            gVar.f4550f = i6;
        }
        int i10 = this.f7145r;
        HoneyDataSource honeyDataSource = ((ad.e) this.f7129h).f403e;
        ItemData honeyData = honeyDataSource.getHoneyData(i10);
        if (honeyData == null || honeyData.getRank() == i6) {
            return;
        }
        honeyData.setRank(i6);
        honeyDataSource.updateItem(honeyData);
    }

    public final void v() {
        um.e removeCallback;
        LogTagBuildersKt.info(this, "Id=" + this.f7145r + ", removeStackedWidget");
        ArrayList arrayList = this.w;
        f fVar = arrayList.size() == 0 ? null : ((e) arrayList.get(0)).f4532a;
        arrayList.clear();
        StackedWidgetCallback stackedWidgetCallback = this.f7122a0;
        if (stackedWidgetCallback == null || (removeCallback = stackedWidgetCallback.getRemoveCallback()) == null) {
            return;
        }
        removeCallback.invoke(Integer.valueOf(this.f7145r), fVar);
    }

    public final void w(e eVar, AppWidgetHostView appWidgetHostView) {
        Object next;
        k.m(appWidgetHostView, "view");
        Iterator it = this.w.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!(((e) next).f4532a.f4536h == eVar.f4532a.f4536h));
        e eVar2 = (e) next;
        if (eVar2 != null) {
            eVar2.f4533b = appWidgetHostView;
            int i6 = this.f7145r;
            f fVar = eVar2.f4532a;
            StringBuilder sbS = android.support.v4.media.e.s("setWidgetView stackedWidgetId=", i6, ", rank=", fVar.f4541m, ",appWidgetId=");
            sbS.append(fVar.f4536h);
            sbS.append(", view=");
            sbS.append(appWidgetHostView);
            LogTagBuildersKt.info(this, sbS.toString());
        }
    }

    public final void x() {
        g gVar = this.f7146s;
        int i6 = gVar != null ? gVar.f4546b : 0;
        int i10 = gVar != null ? gVar.f4547c : 0;
        WidgetSizeUtil widgetSizeUtil = this.f7133j;
        int i11 = i6;
        int i12 = i10;
        Size widgetSizePx$default = WidgetSizeUtil.getWidgetSizePx$default(widgetSizeUtil, i11, i12, widgetSizeUtil.getWorkspaceScreenSize(), this.f7133j.getWorkspaceCurrentGrid(), false, 16, null);
        ResizeResult resizeResultCalculateWidgetSize$default = WidgetSizeUtil.calculateWidgetSize$default(this.f7133j, i11, i12, widgetSizePx$default.getWidth(), widgetSizePx$default.getHeight(), null, 16, null);
        MutableLiveData mutableLiveData = this.Q;
        mutableLiveData.setValue(Integer.valueOf((int) (resizeResultCalculateWidgetSize$default.getScaleToResize() * resizeResultCalculateWidgetSize$default.getWidth())));
        MutableLiveData mutableLiveData2 = this.S;
        mutableLiveData2.setValue(Integer.valueOf((int) (resizeResultCalculateWidgetSize$default.getScaleToResize() * resizeResultCalculateWidgetSize$default.getHeight())));
        g gVar2 = this.f7146s;
        Integer numValueOf = gVar2 != null ? Integer.valueOf(gVar2.f4546b) : null;
        g gVar3 = this.f7146s;
        Integer numValueOf2 = gVar3 != null ? Integer.valueOf(gVar3.f4547c) : null;
        LogTagBuildersKt.info(this, "updateChildLayoutSize , spanX=" + numValueOf + ", spanY=" + numValueOf2 + ", width=" + mutableLiveData.getValue() + ", height=" + mutableLiveData2.getValue());
    }

    public final void y(HoneyState honeyState, float f10) {
        k.m(honeyState, "state");
        boolean z2 = honeyState instanceof HomeScreen.StackedWidgetEdit;
        MutableLiveData mutableLiveData = this.M;
        MutableLiveData mutableLiveData2 = this.I;
        MutableLiveData mutableLiveData3 = this.K;
        MutableLiveData mutableLiveData4 = this.G;
        if (z2) {
            float f11 = this.f7125d0;
            mutableLiveData4.setValue(Float.valueOf((ExtensionFloat.INSTANCE.comp(f11) * f10) + f11));
            mutableLiveData3.setValue(!this.f7128g0 ? Float.valueOf(f10) : Float.valueOf(0.0f));
            mutableLiveData2.setValue(!this.f7128g0 ? Float.valueOf(f10) : Float.valueOf(0.0f));
            mutableLiveData.setValue(Float.valueOf(f10));
            return;
        }
        ExtensionFloat extensionFloat = ExtensionFloat.INSTANCE;
        mutableLiveData4.setValue(Float.valueOf(extensionFloat.comp(f10)));
        mutableLiveData3.setValue(Float.valueOf(extensionFloat.comp(f10)));
        mutableLiveData2.setValue(Float.valueOf(extensionFloat.comp(f10)));
        mutableLiveData.setValue(Float.valueOf(extensionFloat.comp(f10)));
    }
}
