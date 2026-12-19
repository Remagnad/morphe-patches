package androidx.picker.widget;

import android.app.Activity;
import android.content.Context;
import android.content.res.Configuration;
import android.content.res.TypedArray;
import android.text.TextUtils;
import android.transition.ChangeBounds;
import android.transition.TransitionManager;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.TextView;
import androidx.appcompat.widget.b3;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.picker.adapter.layoutmanager.AutoFitGridLayoutManager;
import androidx.picker.model.AppData$GridRemoveAppDataBuilder;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.t2;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Set;
import kotlinx.coroutines.DisposableHandle;

/* JADX INFO: loaded from: classes.dex */
public class SeslAppPickerSelectLayout extends FrameLayout implements x1.a {
    public static final /* synthetic */ int C = 0;
    public final int A;
    public int B;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public u f2328e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final FrameLayout f2329h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final SeslAppPickerGridView f2330i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f2331j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public b f2332k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final m f2333l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final TextView f2334m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final TextView f2335n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f2336o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final ConstraintLayout f2337p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final FrameLayout f2338q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final View f2339r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public boolean f2340s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public boolean f2341t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public int f2342u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f2343v;
    public int w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final int f2344x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public t f2345y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final f0 f2346z;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public SeslAppPickerSelectLayout(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, 0, 0);
        int i6 = 0;
        this.f2331j = false;
        TypedArray typedArrayObtainStyledAttributes = null;
        this.f2332k = null;
        this.f2333l = new m();
        this.f2336o = false;
        this.f2341t = true;
        this.f2344x = getResources().getDimensionPixelOffset(R.dimen.picker_app_list_single_line_height);
        this.f2345y = null;
        this.f2346z = new f0(this);
        this.A = 1;
        this.B = 0;
        try {
            try {
                typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, s1.a.f21848d, 0, 0);
                int i10 = typedArrayObtainStyledAttributes.getInt(0, -1);
                if (i10 < 0 || i10 >= b3.i(3).length) {
                    x1.b.b(this, "AppPickerSelectLayout Type is wrong =" + i10);
                } else {
                    this.A = b3.i(3)[i10];
                }
            } catch (RuntimeException e3) {
                e3.printStackTrace();
                if (typedArrayObtainStyledAttributes != null) {
                }
                ((LayoutInflater) context.getSystemService("layout_inflater")).inflate(R.layout.picker_app_list_checkbox_container, (ViewGroup) this, true);
                this.f2337p = (ConstraintLayout) findViewById(R.id.root_app_picker_container);
                FrameLayout frameLayout = (FrameLayout) findViewById(R.id.selected_app_picker_header);
                this.f2338q = frameLayout;
                frameLayout.addOnLayoutChangeListener(new h(this, 0));
                FrameLayout frameLayout2 = (FrameLayout) findViewById(R.id.app_picker_state_view_container);
                this.f2329h = frameLayout2;
                this.f2334m = (TextView) findViewById(R.id.main_view_title);
                TextView textView = (TextView) findViewById(R.id.selected_view_title);
                this.f2335n = textView;
                textView.addOnLayoutChangeListener(new h(this, 1));
                View viewFindViewById = findViewById(R.id.no_results_found);
                this.f2339r = viewFindViewById;
                viewFindViewById.setOnTouchListener(new f(i6, this, context));
                SeslAppPickerGridView seslAppPickerGridView = (SeslAppPickerGridView) findViewById(R.id.selected_app_picker_view);
                this.f2330i = seslAppPickerGridView;
                seslAppPickerGridView.addOnLayoutChangeListener(new h(this, 2));
                seslAppPickerGridView.setAppListOrder(0);
                seslAppPickerGridView.k(this.f2333l.b());
                seslAppPickerGridView.seslSetGoToTopEnabled(false);
                seslAppPickerGridView.seslSetFastScrollerEnabled(false);
                seslAppPickerGridView.setOnItemClickEventListener(new g(i6, this, context));
                this.f2340s = l();
                q();
                d dVar = new d(context, 0);
                this.f2328e = dVar;
                frameLayout2.addView(dVar);
                this.f2328e.setOnStateChangeListener(new j(this));
            }
            typedArrayObtainStyledAttributes.recycle();
            ((LayoutInflater) context.getSystemService("layout_inflater")).inflate(R.layout.picker_app_list_checkbox_container, (ViewGroup) this, true);
            this.f2337p = (ConstraintLayout) findViewById(R.id.root_app_picker_container);
            FrameLayout frameLayout3 = (FrameLayout) findViewById(R.id.selected_app_picker_header);
            this.f2338q = frameLayout3;
            frameLayout3.addOnLayoutChangeListener(new h(this, 0));
            FrameLayout frameLayout4 = (FrameLayout) findViewById(R.id.app_picker_state_view_container);
            this.f2329h = frameLayout4;
            this.f2334m = (TextView) findViewById(R.id.main_view_title);
            TextView textView2 = (TextView) findViewById(R.id.selected_view_title);
            this.f2335n = textView2;
            textView2.addOnLayoutChangeListener(new h(this, 1));
            View viewFindViewById2 = findViewById(R.id.no_results_found);
            this.f2339r = viewFindViewById2;
            viewFindViewById2.setOnTouchListener(new f(i6, this, context));
            SeslAppPickerGridView seslAppPickerGridView2 = (SeslAppPickerGridView) findViewById(R.id.selected_app_picker_view);
            this.f2330i = seslAppPickerGridView2;
            seslAppPickerGridView2.addOnLayoutChangeListener(new h(this, 2));
            seslAppPickerGridView2.setAppListOrder(0);
            seslAppPickerGridView2.k(this.f2333l.b());
            seslAppPickerGridView2.seslSetGoToTopEnabled(false);
            seslAppPickerGridView2.seslSetFastScrollerEnabled(false);
            seslAppPickerGridView2.setOnItemClickEventListener(new g(i6, this, context));
            this.f2340s = l();
            q();
            d dVar2 = new d(context, 0);
            this.f2328e = dVar2;
            frameLayout4.addView(dVar2);
            this.f2328e.setOnStateChangeListener(new j(this));
        } catch (Throwable th2) {
            if (typedArrayObtainStyledAttributes != null) {
                typedArrayObtainStyledAttributes.recycle();
            }
            throw th2;
        }
    }

    public static n2.d e(n2.d dVar) {
        return new AppData$GridRemoveAppDataBuilder(dVar).setIcon(xn.s.R(dVar.getIcon())).setSubIcon(xn.s.R(dVar.k())).build();
    }

    public static o2.a g(ArrayList arrayList, n2.c cVar) {
        n2.d dVar;
        o2.a aVar;
        Iterator it = arrayList.iterator();
        do {
            dVar = null;
            if (!it.hasNext()) {
                return null;
            }
            aVar = (o2.a) it.next();
            for (n2.d dVar2 : aVar.f18539d) {
                if (dVar2.f().equals(cVar)) {
                    dVar = dVar2;
                    break;
                }
            }
        } while (dVar == null);
        return aVar;
    }

    public static ArrayList h(List list) {
        ArrayList arrayList = new ArrayList();
        Iterator it = list.iterator();
        while (it.hasNext()) {
            n2.b bVar = (n2.b) it.next();
            if (bVar instanceof o2.b) {
                arrayList.addAll(nm.m.F0(((o2.b) bVar).f18542c, o2.a.class));
            } else if (bVar instanceof o2.a) {
                arrayList.add((o2.a) bVar);
            }
        }
        return arrayList;
    }

    private void setItemDecoration(int i6) {
        SeslAppPickerGridView seslAppPickerGridView;
        while (true) {
            seslAppPickerGridView = this.f2330i;
            if (seslAppPickerGridView.getItemDecorationCount() <= 0) {
                break;
            } else {
                seslAppPickerGridView.removeItemDecorationAt(0);
            }
        }
        int i10 = 1;
        if (i6 == 1) {
            seslAppPickerGridView.getLayoutParams().height = -2;
            seslAppPickerGridView.addItemDecoration(new n(0));
        } else {
            seslAppPickerGridView.getLayoutParams().height = 0;
            seslAppPickerGridView.addItemDecoration(new c2.a(getResources().getDimensionPixelOffset(R.dimen.picker_app_selected_item_view_interval_vertical_on_land), i10));
        }
        seslAppPickerGridView.addItemDecoration(new c2.d(getContext()));
        seslAppPickerGridView.seslSetFillBottomEnabled(false);
    }

    public final void a(n2.d dVar) {
        boolean zJ = dVar.j();
        m mVar = this.f2333l;
        if (zJ) {
            mVar.getClass();
            n2.c cVarF = dVar.f();
            LinkedHashMap linkedHashMap = mVar.f2666e;
            if (!linkedHashMap.containsKey(cVarF)) {
                linkedHashMap.put(cVarF, dVar);
                return;
            }
            x1.b.d(mVar, dVar + " is already added");
            return;
        }
        mVar.getClass();
        n2.c cVarF2 = dVar.f();
        LinkedHashMap linkedHashMap2 = mVar.f2667h;
        if (!linkedHashMap2.containsKey(cVarF2)) {
            linkedHashMap2.put(cVarF2, dVar);
            return;
        }
        x1.b.d(mVar, dVar + " is already added");
    }

    public final void b(List list) {
        if (this.f2331j) {
            y1.a aVar = this.f2330i.f2772j;
            aVar.getClass();
            gi.k.m(list, "list");
            ArrayList arrayList = new ArrayList();
            Iterator it = list.iterator();
            while (true) {
                boolean z2 = true;
                if (!it.hasNext()) {
                    break;
                }
                Object next = it.next();
                n2.b bVar = (n2.b) next;
                List list2 = (List) aVar.f25913d;
                if (!(list2 instanceof Collection) || !list2.isEmpty()) {
                    Iterator it2 = list2.iterator();
                    while (it2.hasNext()) {
                        if (gi.k.d(((n2.b) it2.next()).f(), bVar.f())) {
                            z2 = false;
                            break;
                        }
                    }
                }
                if (z2) {
                    arrayList.add(next);
                }
            }
            if (!arrayList.isEmpty()) {
                ((List) aVar.f25913d).addAll(arrayList);
                aVar.f(nm.m.X0((List) aVar.f25913d));
            }
            post(new e(this, 3));
        }
    }

    public final void c(o2.a aVar) {
        k(aVar);
        n2.d dVarBuild = new AppData$GridRemoveAppDataBuilder(aVar.f18536a).setLabel(aVar.f18538c).setIcon(xn.s.R(aVar.f18537b)).setSelected(aVar.g()).build();
        a(dVarBuild);
        b(Arrays.asList(dVarBuild));
    }

    public final void d() {
        m mVar = this.f2333l;
        mVar.getClass();
        LinkedHashMap linkedHashMap = mVar.f2667h;
        for (n2.d dVar : new ArrayList(linkedHashMap.values())) {
            if (!dVar.j()) {
                linkedHashMap.remove(dVar.f());
            }
        }
    }

    public final int f(int i6) {
        int iG = b3.g(this.A);
        int i10 = 1;
        if (iG != 1) {
            i10 = 2;
            if (iG != 2) {
                return i6;
            }
        }
        return i10;
    }

    public List<n2.b> getAppDataList() {
        return this.f2328e.getAppDataList();
    }

    public u getAppPickerStateView() {
        return this.f2328e;
    }

    @Override // x1.a
    public String getLogTag() {
        return "SeslAppPickerSelectLayout";
    }

    /* JADX WARN: Code duplicated, block: B:9:0x002b  */
    public final void i(boolean z2) {
        boolean z3;
        int iF = f(getResources().getConfiguration().orientation);
        int i6 = 1;
        if (this.f2331j) {
            m mVar = this.f2333l;
            if (mVar.f2667h.size() + mVar.f2666e.size() <= 0 || !this.f2341t) {
                z3 = false;
            } else {
                z3 = true;
            }
        } else {
            z3 = false;
        }
        FrameLayout frameLayout = this.f2338q;
        boolean z9 = frameLayout.getChildCount() > 0 && this.f2341t;
        if (iF == 1) {
            i6 = z3 ? 5 : 4;
        } else if (z3) {
            i6 = 3;
        } else if (z9) {
            i6 = 2;
        }
        if (this.B != i6) {
            this.B = i6;
            View view = this.f2339r;
            int visibility = view.getVisibility();
            androidx.constraintlayout.widget.o oVar = new androidx.constraintlayout.widget.o();
            oVar.c(getContext(), android.support.v4.media.e.e(i6));
            ConstraintLayout constraintLayout = this.f2337p;
            oVar.a(constraintLayout);
            view.setVisibility(visibility);
            if (z2) {
                ChangeBounds changeBounds = new ChangeBounds();
                changeBounds.addListener(new k(this));
                constraintLayout.clearAnimation();
                TransitionManager.beginDelayedTransition(constraintLayout, changeBounds);
            } else {
                TransitionManager.endTransitions(constraintLayout);
            }
        }
        frameLayout.setVisibility(z9 ? 0 : 8);
    }

    public final void j(n2.d dVar) {
        Object next;
        n2.c cVarF = dVar.f();
        m mVar = this.f2333l;
        LinkedHashMap linkedHashMap = mVar.f2667h;
        if (linkedHashMap.containsKey(cVarF)) {
            linkedHashMap.remove(cVarF);
        }
        LinkedHashMap linkedHashMap2 = mVar.f2666e;
        if (linkedHashMap2.containsKey(cVarF)) {
            linkedHashMap2.remove(cVarF);
        }
        if (this.f2331j) {
            y1.a aVar = this.f2330i.f2772j;
            aVar.getClass();
            Iterator it = ((List) aVar.f25913d).iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (!gi.k.d(((n2.b) next).f(), dVar.f()));
            n2.b bVar = (n2.b) next;
            if (bVar != null) {
                ((List) aVar.f25913d).remove(bVar);
                aVar.f(nm.m.X0((List) aVar.f25913d));
            }
        }
    }

    public final void k(o2.a aVar) {
        ArrayList arrayList = new ArrayList();
        Iterator it = aVar.f18539d.iterator();
        while (it.hasNext()) {
            n2.c cVarF = ((n2.d) it.next()).f();
            m mVar = this.f2333l;
            n2.d dVarA = mVar.a(cVarF);
            if (dVarA != null) {
                n2.c cVarF2 = dVarA.f();
                LinkedHashMap linkedHashMap = mVar.f2667h;
                if (linkedHashMap.containsKey(cVarF2)) {
                    linkedHashMap.remove(cVarF2);
                }
                LinkedHashMap linkedHashMap2 = mVar.f2666e;
                if (linkedHashMap2.containsKey(cVarF2)) {
                    linkedHashMap2.remove(cVarF2);
                }
                arrayList.add(dVarA);
            }
        }
        if (this.f2331j) {
            y1.a aVar2 = this.f2330i.f2772j;
            aVar2.getClass();
            ArrayList arrayList2 = new ArrayList(cn.n.u0(arrayList, 10));
            Iterator it2 = arrayList.iterator();
            while (it2.hasNext()) {
                arrayList2.add(((n2.b) it2.next()).f());
            }
            Set setA1 = nm.m.a1(arrayList2);
            List list = (List) aVar2.f25913d;
            ArrayList arrayList3 = new ArrayList();
            for (Object obj : list) {
                if (setA1.contains(((n2.b) obj).f())) {
                    arrayList3.add(obj);
                }
            }
            if (!arrayList3.isEmpty()) {
                ((List) aVar2.f25913d).removeAll(arrayList3);
                aVar2.f(nm.m.X0((List) aVar2.f25913d));
            }
        }
    }

    public final boolean l() {
        Context context = getContext();
        Boolean boolValueOf = Boolean.FALSE;
        if (context instanceof Activity) {
            boolValueOf = Boolean.valueOf(((Activity) context).isInMultiWindowMode());
        }
        try {
            Configuration configuration = getResources().getConfiguration();
            boolValueOf = Boolean.valueOf(configuration.semIsPopOver() | boolValueOf.booleanValue());
        } catch (NoSuchMethodError unused) {
            x1.b.d(this, "Failed to call semIsPopOver");
        }
        return boolValueOf.booleanValue();
    }

    public final void m(n2.c cVar) {
        SeslAppPickerGridView seslAppPickerGridView = this.f2330i;
        seslAppPickerGridView.getClass();
        androidx.activity.l lVar = new androidx.activity.l(2, seslAppPickerGridView);
        t1.h hVar = seslAppPickerGridView.f2769e;
        if (hVar == null) {
            return;
        }
        ArrayList arrayList = hVar.f22714e.f22700h;
        gi.k.l(arrayList, "wrappedAdapter.getDataSetFiltered()");
        Iterator it = arrayList.iterator();
        int i6 = 0;
        while (true) {
            if (!it.hasNext()) {
                i6 = -1;
                break;
            } else if (gi.k.d(((p2.h) it.next()).getKey(), cVar)) {
                break;
            } else {
                i6++;
            }
        }
        int iB = i6 == -1 ? -1 : hVar.b() + i6;
        if (iB == -1) {
            return;
        }
        long itemId = seslAppPickerGridView.f2769e.getItemId(iB);
        seslAppPickerGridView.f2778p = new r(seslAppPickerGridView, itemId);
        t2 t2VarFindViewHolderForItemId = seslAppPickerGridView.findViewHolderForItemId(itemId);
        if (t2VarFindViewHolderForItemId != null && t2VarFindViewHolderForItemId.getAbsoluteAdapterPosition() != -1 && (t2VarFindViewHolderForItemId instanceof v1.l)) {
            DisposableHandle disposableHandle = seslAppPickerGridView.f2779q;
            if (disposableHandle != null) {
                disposableHandle.dispose();
            }
            seslAppPickerGridView.f2779q = (DisposableHandle) seslAppPickerGridView.f2778p.get();
        }
        seslAppPickerGridView.post(new q0.n(iB, 1, lVar));
        seslAppPickerGridView.f2769e.getItemId(iB);
    }

    public final void n(List list) {
        if (list == null) {
            return;
        }
        Iterator it = list.iterator();
        while (it.hasNext()) {
            n2.b bVar = (n2.b) it.next();
            if (bVar instanceof n2.d) {
                n2.d dVar = (n2.d) bVar;
                if (dVar.g()) {
                    a(e(dVar));
                }
            } else if (bVar instanceof o2.a) {
                o((o2.a) bVar);
            } else if (bVar instanceof o2.b) {
                for (n2.b bVar2 : ((o2.b) bVar).f18542c) {
                    if (bVar2 instanceof n2.d) {
                        n2.d dVar2 = (n2.d) bVar2;
                        if (dVar2.g()) {
                            a(e(dVar2));
                        }
                    } else if (bVar2 instanceof o2.a) {
                        o((o2.a) bVar2);
                    }
                }
            }
        }
    }

    public final void o(o2.a aVar) {
        if (aVar.g()) {
            k(aVar);
            a(new AppData$GridRemoveAppDataBuilder(aVar.f18536a).setIcon(xn.s.R(aVar.f18537b)).setLabel(aVar.f18538c).build());
            return;
        }
        for (n2.d dVar : aVar.f18539d) {
            if (dVar.g()) {
                a(e(dVar));
            }
        }
    }

    @Override // android.view.View
    public final void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        this.f2340s = l();
        if (this.A == 1) {
            q();
        }
    }

    @Override // android.widget.FrameLayout, android.view.View
    public final void onMeasure(int i6, int i10) {
        super.onMeasure(i6, i10);
    }

    @Override // android.view.View
    public final void onSizeChanged(int i6, int i10, int i11, int i12) {
        super.onSizeChanged(i6, i10, i11, i12);
        if (this.f2338q.getChildCount() > 0 || this.f2331j) {
            post(new e(this, 0));
        }
    }

    public final void p() {
        Configuration configuration = getResources().getConfiguration();
        boolean z2 = true;
        if (this.f2340s && f(configuration.orientation) != 2) {
            if (!((((getHeight() - this.f2342u) - this.w) - this.f2343v) - this.f2334m.getHeight() > this.f2344x)) {
                z2 = false;
            }
        }
        if (this.f2341t != z2) {
            this.f2341t = z2;
            post(new e(this, 2));
        }
    }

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
    public final void q() {
        LinearLayoutManager linearLayoutManager;
        int iF = f(getResources().getConfiguration().orientation);
        setItemDecoration(iF);
        SeslAppPickerGridView seslAppPickerGridView = this.f2330i;
        if (iF == 1) {
            getContext();
            LinearLayoutManager linearLayoutManager2 = new LinearLayoutManager();
            linearLayoutManager2.l1(0);
            linearLayoutManager = linearLayoutManager2;
        } else {
            AutoFitGridLayoutManager autoFitGridLayoutManager = new AutoFitGridLayoutManager(getContext());
            autoFitGridLayoutManager.R = new l(seslAppPickerGridView, autoFitGridLayoutManager);
            linearLayoutManager = autoFitGridLayoutManager;
        }
        seslAppPickerGridView.setLayoutManager(linearLayoutManager);
        i(false);
    }

    public void setAppPickerStateView(u uVar) {
        u uVar2 = this.f2328e;
        FrameLayout frameLayout = this.f2329h;
        frameLayout.removeView(uVar2);
        this.f2328e = uVar;
        uVar.setOnStateChangeListener(new j(this));
        frameLayout.addView(this.f2328e);
    }

    public void setHeader(View view) {
        FrameLayout frameLayout = this.f2338q;
        frameLayout.removeAllViews();
        if (view != null) {
            frameLayout.addView(view);
        }
        i(false);
    }

    public void setMainViewTitle(String str) {
        int i6 = 0;
        boolean z2 = str != null;
        this.f2336o = z2;
        CharSequence text = z2 ? str : getContext().getResources().getText(R.string.title_all_apps);
        TextView textView = this.f2334m;
        textView.setText(text);
        if (this.f2336o && TextUtils.isEmpty(str)) {
            i6 = 8;
        }
        textView.setVisibility(i6);
    }

    public void setOnItemClickEventListener(a aVar) {
        this.f2328e.setOnItemClickEventListener(aVar);
    }

    public void setOnStateChangeListener(b bVar) {
        this.f2332k = bVar;
    }

    public void setSearchFilter(String str) {
        this.f2328e.j(str, this.f2346z);
    }

    public void setSelectedViewTitle(String str) {
        int i6 = TextUtils.isEmpty(str) ? 8 : 0;
        TextView textView = this.f2335n;
        textView.setVisibility(i6);
        textView.setText(str);
    }

    public void setStateAll(boolean z2) {
        this.f2328e.setStateAll(z2);
    }
}
