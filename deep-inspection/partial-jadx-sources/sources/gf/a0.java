package gf;

import android.content.Context;
import android.view.KeyEvent;
import android.view.View;
import android.widget.EditText;
import android.widget.Toast;
import androidx.databinding.DataBindingUtil;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.ViewModelKt;
import androidx.lifecycle.ViewModelLazy;
import com.google.android.material.bottomsheet.BottomSheetBehavior;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.AddWidgetMode;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.HoneySystemController;
import com.honeyspace.sdk.WidgetListMode;
import com.honeyspace.ui.common.data.WidgetListOption;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.entity.ViewModelRetainPolicy;
import com.honeyspace.ui.common.util.EditTitleFilter;
import com.honeyspace.ui.common.util.InputMethodManagerHelper;
import com.honeyspace.ui.common.util.TaskbarUtil;
import com.honeyspace.ui.common.widget.WidgetListData;
import com.honeyspace.ui.honeypots.widgetlist.presentation.AddWidgetView;
import com.honeyspace.ui.honeypots.widgetlist.presentation.ListExpandContainer;
import com.honeyspace.ui.honeypots.widgetlist.presentation.ListRecyclerView;
import com.honeyspace.ui.honeypots.widgetlist.presentation.VoiceSearchIcon;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetExpandViewModel;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListSpaceViewModel;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;
import com.sec.android.app.launcher.R;
import ef.e0;
import ef.f0;
import ef.g0;
import ef.h0;
import ef.i0;
import java.util.ArrayList;
import java.util.List;
import javax.inject.Inject;
import ka.r1;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class a0 extends HoneyPot implements View.OnUnhandledKeyEventListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final SALogging f12123e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final TaskbarUtil f12124h;

    @Inject
    public HoneySystemController honeySystemController;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f12125i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final ViewModelLazy f12126j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ViewModelLazy f12127k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final ViewModelLazy f12128l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public ListRecyclerView f12129m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public h f12130n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public e0 f12131o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public g0 f12132p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public f f12133q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public ef.g f12134r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final u f12135s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final androidx.picker.widget.f f12136t;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    @Inject
    public a0(Context context, SALogging sALogging, TaskbarUtil taskbarUtil) {
        super(context, ViewModelRetainPolicy.HONEY_POT);
        gi.k.m(context, "context");
        gi.k.m(sALogging, "saLogging");
        gi.k.m(taskbarUtil, "taskbarUtil");
        this.f12123e = sALogging;
        this.f12124h = taskbarUtil;
        this.f12125i = "WidgetListPot";
        y yVar = new y(this);
        this.f12126j = new ViewModelLazy(kotlin.jvm.internal.a0.a(WidgetListViewModel.class), new r9.l(this, 22), yVar, null, 8, null);
        z zVar = new z(this);
        this.f12127k = new ViewModelLazy(kotlin.jvm.internal.a0.a(WidgetExpandViewModel.class), new r9.l(this, 23), zVar, null, 8, null);
        x xVar = new x(this);
        this.f12128l = new ViewModelLazy(kotlin.jvm.internal.a0.a(WidgetListSpaceViewModel.class), new r1(this, 5), xVar, null, 8, null);
        this.f12135s = new u(this, 3);
        this.f12136t = new androidx.picker.widget.f(2, this, context);
    }

    public final mm.n a(ArrayList arrayList) {
        ef.g gVar = this.f12134r;
        if (gVar == null) {
            gi.k.Z("addWidgetViewBinding");
            throw null;
        }
        LogTagBuildersKt.info(this, "doOnAddWidgetLoaded: " + arrayList.size());
        f fVarE = e();
        AddWidgetView addWidgetView = gVar.f9746e;
        addWidgetView.getClass();
        addWidgetView.f7384h = gVar;
        WidgetListViewModel widgetListViewModel = gVar.f9752m;
        ef.c cVar = gVar.f9750k;
        if (widgetListViewModel != null) {
            cVar.f9722h.c((WidgetListData) arrayList.get(0));
            cVar.f9723i.c((WidgetListData) arrayList.get(0));
            cVar.f9721e.c((WidgetListData) arrayList.get(0));
        }
        gi.k.l(cVar, "addWidgetPotBinding.addW…stData[0]\n        }\n    }");
        ef.e eVar = gVar.f9751l;
        ef.i iVar = eVar.f9733e;
        ((ef.j) iVar).f9770h = gVar.f9753n;
        iVar.c(gVar.f9752m);
        ListExpandContainer listExpandContainer = eVar.f9734h;
        ef.i iVar2 = eVar.f9733e;
        gi.k.l(iVar2, "this.listExpand");
        listExpandContainer.c(arrayList, iVar2, fVarE, 0, new a(0, addWidgetView));
        ff.d dVar = c().F;
        if (dVar == null) {
            return null;
        }
        BottomSheetBehavior bottomSheetBehaviorX = BottomSheetBehavior.x(gVar.f9748i);
        ff.a aVar = dVar.f11223i;
        int i6 = aVar.f11188e;
        bottomSheetBehaviorX.C(aVar.f11204u);
        return mm.n.f17980a;
    }

    public final h b(ArrayList arrayList) {
        if (this.f12129m == null) {
            gi.k.Z("listRecyclerView");
            throw null;
        }
        LogTagBuildersKt.info(this, "doOnListLoaded: " + arrayList.size());
        return h(arrayList);
    }

    public final WidgetListViewModel c() {
        return (WidgetListViewModel) this.f12126j.getValue();
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void changeState(HoneyState honeyState, float f10) {
        gi.k.m(honeyState, "honeyState");
        WidgetListViewModel widgetListViewModelC = c();
        widgetListViewModelC.getClass();
        boolean z2 = honeyState instanceof WidgetListMode;
        MutableLiveData mutableLiveData = widgetListViewModelC.f7444z;
        MutableLiveData mutableLiveData2 = widgetListViewModelC.B;
        if (z2) {
            mutableLiveData.setValue(Float.valueOf((0.39999998f * f10) + 0.6f));
            mutableLiveData2.setValue(Float.valueOf(f10 * 1.0f));
        } else if (!(honeyState instanceof AddWidgetMode)) {
            mutableLiveData.setValue(Float.valueOf(1.0f - (0.39999998f * f10)));
            mutableLiveData2.setValue(Float.valueOf(1.0f - (f10 * 1.0f)));
        } else {
            mutableLiveData2.setValue(Float.valueOf(1.0f * f10));
            widgetListViewModelC.D.setValue(Float.valueOf(100.0f - (f10 * 100.0f)));
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final View createView() {
        LogTagBuildersKt.info(this, "createView itemId=" + getHoneyData().getId());
        List<Object> data = getHoneyData().getData();
        ViewModelLazy viewModelLazy = this.f12127k;
        TaskbarUtil taskbarUtil = this.f12124h;
        int i6 = 0;
        if (data != null) {
            for (Object obj : data) {
                if ((obj instanceof WidgetListOption) && (((WidgetListOption) obj).getState() instanceof AddWidgetMode)) {
                    ef.g gVar = (ef.g) DataBindingUtil.inflate(getLayoutInflater(), R.layout.add_widget_view, null, false);
                    List<Object> data2 = getHoneyData().getData();
                    if (data2 != null) {
                        for (Object obj2 : data2) {
                            if (obj2 instanceof WidgetListOption) {
                                i((WidgetListOption) obj2);
                            }
                        }
                    }
                    WidgetListViewModel widgetListViewModelC = c();
                    widgetListViewModelC.F = new ff.d(getContext(), widgetListViewModelC.e(), taskbarUtil);
                    if (!((Boolean) widgetListViewModelC.f7437r.getValue()).booleanValue() || d().f7418h) {
                        WidgetListOption widgetListOption = d().f7424n;
                        if (widgetListOption != null) {
                            i(widgetListOption);
                        }
                        widgetListViewModelC.g(d());
                    } else {
                        c().f();
                    }
                    gVar.f9746e.addOnUnhandledKeyEventListener(this);
                    this.f12134r = gVar;
                    setRootView(gVar.getRoot());
                    gVar.c(c());
                    ((ef.h) gVar).f9753n = (WidgetExpandViewModel) viewModelLazy.getValue();
                    gVar.setLifecycleOwner(this);
                    WidgetListViewModel widgetListViewModelC2 = c();
                    if (((Boolean) widgetListViewModelC2.f7437r.getValue()).booleanValue()) {
                        FlowKt.launchIn(FlowKt.onEach(widgetListViewModelC2.f7437r, new s(widgetListViewModelC2, this, null)), getHoneyPotScope());
                    } else {
                        ArrayList arrayList = (ArrayList) widgetListViewModelC2.w.getValue();
                        if (arrayList != null) {
                            a(arrayList);
                        }
                        getHoneyScreenManager().gotoScreen(widgetListViewModelC2.f7433n);
                    }
                    ef.g gVar2 = this.f12134r;
                    if (gVar2 == null) {
                        gi.k.Z("addWidgetViewBinding");
                        throw null;
                    }
                    View root = gVar2.getRoot();
                    gi.k.l(root, "addWidgetViewBinding.root");
                    return root;
                }
            }
        }
        int i10 = 1;
        if (c().f7435p) {
            g0 g0Var = (g0) DataBindingUtil.inflate(getLayoutInflater(), R.layout.widget_list_view_tablet, null, false);
            List<Object> data3 = getHoneyData().getData();
            if (data3 != null) {
                for (Object obj3 : data3) {
                    if (obj3 instanceof WidgetListOption) {
                        i((WidgetListOption) obj3);
                    }
                }
            }
            WidgetListViewModel widgetListViewModelC3 = c();
            widgetListViewModelC3.F = new ff.d(getContext(), widgetListViewModelC3.e(), taskbarUtil);
            MutableStateFlow mutableStateFlow = widgetListViewModelC3.f7437r;
            LogTagBuildersKt.info(widgetListViewModelC3, "loading: " + mutableStateFlow.getValue());
            if (!((Boolean) mutableStateFlow.getValue()).booleanValue() || d().f7418h) {
                WidgetListOption widgetListOption2 = d().f7424n;
                if (widgetListOption2 != null) {
                    i(widgetListOption2);
                }
                widgetListViewModelC3.g(d());
            } else {
                c().f();
            }
            g0Var.f9760m.addOnUnhandledKeyEventListener(this);
            this.f12132p = g0Var;
            setRootView(g0Var.getRoot());
            g0Var.c(c());
            ((h0) g0Var).f9762o = (WidgetExpandViewModel) viewModelLazy.getValue();
            i0 i0Var = g0Var.f9756i;
            gi.k.l(i0Var, "searchBar");
            f(i0Var);
            g0Var.setLifecycleOwner(this);
            ListRecyclerView listRecyclerView = g0Var.f9754e;
            gi.k.l(listRecyclerView, "listRecyclerView");
            this.f12129m = listRecyclerView;
            this.f12133q = e();
            c().w.observe(this, new com.honeyspace.ui.common.d(25, new u(this, i10)));
            c().f7443y.observe(this, new com.honeyspace.ui.common.d(27, new u(this, i6)));
            ArrayList arrayList2 = new ArrayList();
            g0 g0Var2 = this.f12132p;
            if (g0Var2 == null) {
                gi.k.Z("listViewBindingTablet");
                throw null;
            }
            f fVar = this.f12133q;
            if (fVar == null) {
                gi.k.Z("bindingPool");
                throw null;
            }
            q qVar = new q(arrayList2, g0Var2, fVar);
            this.f12130n = qVar;
            listRecyclerView.setAdapter(qVar);
            g();
            c().f7442x.observe(this, new com.honeyspace.ui.common.d(26, new u(this, 2)));
            g0 g0Var3 = this.f12132p;
            if (g0Var3 == null) {
                gi.k.Z("listViewBindingTablet");
                throw null;
            }
            View root2 = g0Var3.getRoot();
            gi.k.l(root2, "listViewBindingTablet.root");
            return root2;
        }
        e0 e0Var = (e0) DataBindingUtil.inflate(getLayoutInflater(), R.layout.widget_list_view, null, false);
        List<Object> data4 = getHoneyData().getData();
        if (data4 != null) {
            for (Object obj4 : data4) {
                if (obj4 instanceof WidgetListOption) {
                    i((WidgetListOption) obj4);
                }
            }
        }
        WidgetListViewModel widgetListViewModelC4 = c();
        widgetListViewModelC4.F = new ff.d(getContext(), widgetListViewModelC4.e(), taskbarUtil);
        MutableStateFlow mutableStateFlow2 = widgetListViewModelC4.f7437r;
        LogTagBuildersKt.info(widgetListViewModelC4, "loading: " + mutableStateFlow2.getValue());
        if (!((Boolean) mutableStateFlow2.getValue()).booleanValue() || d().f7418h) {
            WidgetListOption widgetListOption3 = d().f7424n;
            if (widgetListOption3 != null) {
                i(widgetListOption3);
            }
            widgetListViewModelC4.g(d());
        } else {
            c().f();
        }
        e0Var.f9739j.addOnUnhandledKeyEventListener(this);
        this.f12131o = e0Var;
        setRootView(e0Var.getRoot());
        e0Var.c(c());
        ((f0) e0Var).f9741l = (WidgetExpandViewModel) viewModelLazy.getValue();
        i0 i0Var2 = e0Var.f9738i;
        gi.k.l(i0Var2, "searchBar");
        f(i0Var2);
        BuildersKt__Builders_commonKt.launch$default(getHoneyPotScope(), null, null, new w(this, null), 3, null);
        e0Var.setLifecycleOwner(this);
        ListRecyclerView listRecyclerView2 = e0Var.f9736e;
        gi.k.l(listRecyclerView2, "listRecyclerView");
        this.f12129m = listRecyclerView2;
        this.f12133q = e();
        c().w.observe(this, new com.honeyspace.ui.common.d(25, new u(this, i10)));
        c().f7443y.observe(this, new com.honeyspace.ui.common.d(27, new u(this, i6)));
        ArrayList arrayList3 = new ArrayList();
        e0 e0Var2 = this.f12131o;
        if (e0Var2 == null) {
            gi.k.Z("listViewBinding");
            throw null;
        }
        f fVar2 = this.f12133q;
        if (fVar2 == null) {
            gi.k.Z("bindingPool");
            throw null;
        }
        p pVar = new p(arrayList3, e0Var2, fVar2, getContext());
        this.f12130n = pVar;
        listRecyclerView2.setAdapter(pVar);
        g();
        e0 e0Var3 = this.f12131o;
        if (e0Var3 == null) {
            gi.k.Z("listViewBinding");
            throw null;
        }
        View root3 = e0Var3.getRoot();
        gi.k.l(root3, "listViewBinding.root");
        return root3;
    }

    public final WidgetListSpaceViewModel d() {
        return (WidgetListSpaceViewModel) this.f12128l.getValue();
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void doOnStateChangeEnd(HoneyState honeyState) {
        gi.k.m(honeyState, "honeyState");
        WidgetListSpaceViewModel widgetListSpaceViewModelD = d();
        widgetListSpaceViewModelD.getClass();
        widgetListSpaceViewModelD.f7420j = honeyState;
        if (!(honeyState instanceof WidgetListMode) && !(honeyState instanceof AddWidgetMode)) {
            d().a();
            if (getParent() == null) {
                onDestroy();
                return;
            }
            return;
        }
        if (gi.k.d(honeyState, HomeScreen.EditStackWidgetList.INSTANCE) || gi.k.d(honeyState, HomeScreen.CreateStackWidgetList.INSTANCE)) {
            if (c().G < 3) {
                Toast.makeText(getContext(), R.string.stacked_widget_guide_text, 0).show();
                WidgetListViewModel widgetListViewModelC = c();
                if (widgetListViewModelC.G < 3) {
                    BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(widgetListViewModelC), null, null, new hf.p(widgetListViewModelC, null), 3, null);
                }
            }
        }
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void doOnStateChangeStart(HoneyState honeyState, long j10, boolean z2) {
        gi.k.m(honeyState, "honeyState");
        if (!(honeyState instanceof WidgetListMode)) {
            InputMethodManagerHelper.INSTANCE.hideKeyboard(getContext(), getView());
            return;
        }
        ff.d dVar = c().F;
        if (dVar != null) {
            View rootView = getRootView();
            ff.a aVar = dVar.f11223i;
            if (rootView != null) {
                rootView.setPivotY(aVar.f11211c * 1.0f);
            }
            View rootView2 = getRootView();
            if (rootView2 == null) {
                return;
            }
            rootView2.setPivotX(aVar.f11210b / 2.0f);
        }
    }

    public final f e() {
        f fVar = new f(getLayoutInflater(), getHoneyPotScope());
        BuildersKt__Builders_commonKt.launch$default(fVar.f12150c, null, null, new e(5, fVar, null), 3, null);
        return fVar;
    }

    public final void f(i0 i0Var) {
        HoneySystemController honeySystemController = this.honeySystemController;
        if (honeySystemController == null) {
            gi.k.Z("honeySystemController");
            throw null;
        }
        VoiceSearchIcon voiceSearchIcon = i0Var.f9775j;
        voiceSearchIcon.setSystemController(honeySystemController);
        voiceSearchIcon.setResultCallback(this.f12135s);
        EditTitleFilter editTitleFilter = EditTitleFilter.INSTANCE;
        Context context = getContext();
        EditText editText = i0Var.f9774i;
        gi.k.l(editText, "searchEdit");
        editText.setFilters(EditTitleFilter.getFilter$default(editTitleFilter, context, editText, 100, false, 8, null));
        editText.setOnTouchListener(this.f12136t);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void g() {
        WidgetListViewModel widgetListViewModelC = c();
        boolean z2 = false;
        if (((Boolean) widgetListViewModelC.f7437r.getValue()).booleanValue()) {
            WidgetListOption widgetListOption = widgetListViewModelC.f7434o;
            if (widgetListOption != null && widgetListOption.getLoadSuggestion()) {
                z2 = true;
            }
            if (z2) {
                FlowKt.launchIn(FlowKt.onEach(c().f7439t, new v(this, null)), getHoneyPotScope());
            }
            FlowKt.launchIn(FlowKt.onEach(c().f7437r, new t(this, null)), getHoneyPotScope());
            return;
        }
        ArrayList arrayList = (ArrayList) widgetListViewModelC.w.getValue();
        if (arrayList != null) {
            b(arrayList);
            int i6 = widgetListViewModelC.H;
            if (i6 != -1) {
                if (!widgetListViewModelC.f7435p) {
                    i6--;
                }
                h hVar = this.f12130n;
                if (hVar != null) {
                    hVar.c((WidgetListData) arrayList.get(i6), c());
                }
                ListRecyclerView listRecyclerView = this.f12129m;
                if (listRecyclerView == null) {
                    gi.k.Z("listRecyclerView");
                    throw null;
                }
                listRecyclerView.post(new r(this, widgetListViewModelC, 0));
            }
        }
        getHoneyScreenManager().gotoScreen(widgetListViewModelC.f7433n);
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f12125i;
    }

    public final h h(ArrayList arrayList) {
        h hVar = this.f12130n;
        if (hVar == null) {
            return null;
        }
        LogTagBuildersKt.info(this, "refreshWidgetListData: " + arrayList.size());
        ArrayList arrayList2 = new ArrayList(arrayList);
        hVar.b().clear();
        hVar.b().addAll(arrayList2);
        hVar.notifyDataSetChanged();
        ListRecyclerView listRecyclerView = this.f12129m;
        if (listRecyclerView != null) {
            listRecyclerView.scrollToPosition(0);
            return hVar;
        }
        gi.k.Z("listRecyclerView");
        throw null;
    }

    public final void i(WidgetListOption widgetListOption) {
        WidgetListViewModel widgetListViewModelC = c();
        HoneyState state = widgetListOption.getState();
        widgetListViewModelC.getClass();
        gi.k.m(state, "<set-?>");
        widgetListViewModelC.f7433n = state;
        if (widgetListViewModelC.f7434o == null) {
            widgetListViewModelC.f7434o = widgetListOption;
        }
        LogTagBuildersKt.info(widgetListViewModelC, "setOptionData: " + widgetListViewModelC.f7434o);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.ui.common.entity.HoneyUIComponent, com.honeyspace.sdk.Honey
    public final void onDestroy() {
        int selectionEnd;
        super.onDestroy();
        if (!(c().f7433n instanceof AddWidgetMode)) {
            c().K = InputMethodManagerHelper.INSTANCE.isKeyboardOpen(getContext());
            WidgetListViewModel widgetListViewModelC = c();
            if (c().f7435p) {
                g0 g0Var = this.f12132p;
                if (g0Var == null) {
                    gi.k.Z("listViewBindingTablet");
                    throw null;
                }
                selectionEnd = g0Var.f9756i.f9774i.getSelectionEnd();
            } else {
                e0 e0Var = this.f12131o;
                if (e0Var == null) {
                    gi.k.Z("listViewBinding");
                    throw null;
                }
                selectionEnd = e0Var.f9738i.f9774i.getSelectionEnd();
            }
            widgetListViewModelC.L = selectionEnd;
        }
        WidgetListSpaceViewModel widgetListSpaceViewModelD = d();
        HoneyState honeyState = widgetListSpaceViewModelD.f7420j;
        if (honeyState instanceof AppScreen.AddWidgetPopupFolder ? true : gi.k.d(honeyState, HomeScreen.AddWidgetPopupFolder.INSTANCE)) {
            widgetListSpaceViewModelD.a();
            return;
        }
        if (!(honeyState instanceof WidgetListMode ? true : honeyState instanceof AddWidgetMode)) {
            widgetListSpaceViewModelD.a();
            return;
        }
        WidgetListSpaceViewModel widgetListSpaceViewModelD2 = d();
        widgetListSpaceViewModelD2.f7418h = true;
        ArrayList arrayList = (ArrayList) c().w.getValue();
        if (arrayList != null) {
            ArrayList arrayList2 = widgetListSpaceViewModelD2.f7419i;
            arrayList2.clear();
            arrayList2.addAll(arrayList);
        }
        String str = (String) c().f7443y.getValue();
        if (str == null) {
            str = "";
        }
        widgetListSpaceViewModelD2.f7421k = str;
        widgetListSpaceViewModelD2.f7422l = ((Boolean) c().f7437r.getValue()).booleanValue();
        ArrayList arrayList3 = c().f7440u;
        gi.k.m(arrayList3, "<set-?>");
        widgetListSpaceViewModelD2.f7423m = arrayList3;
        widgetListSpaceViewModelD2.f7424n = c().f7434o;
        widgetListSpaceViewModelD2.f7425o = c().H;
        WidgetListViewModel widgetListViewModelC2 = c();
        ArrayList arrayList4 = (ArrayList) widgetListViewModelC2.w.getValue();
        if (arrayList4 != null) {
            new a(2, arrayList4).mo181invoke();
        }
        new a(2, widgetListViewModelC2.f7440u).mo181invoke();
    }

    @Override // android.view.View.OnUnhandledKeyEventListener
    public final boolean onUnhandledKeyEvent(View view, KeyEvent keyEvent) {
        if (keyEvent == null) {
            return true;
        }
        if ((keyEvent.getKeyCode() != 4 && keyEvent.getKeyCode() != 111) || keyEvent.getAction() != 1) {
            return false;
        }
        SALogging sALogging = this.f12123e;
        Context context = getContext();
        String str = c().f7433n instanceof AddWidgetMode ? SALogging.Constants.Screen.WIDGET_FOLDER : SALogging.Constants.Screen.WIDGET_LIST;
        boolean z2 = c().f7433n instanceof AddWidgetMode;
        SALogging.insertEventLog$default(sALogging, context, str, SALogging.Constants.Event.WIDGET_CLOSE_SCREEN, 0L, "1", null, 40, null);
        return false;
    }
}
