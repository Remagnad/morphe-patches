package ie;

import android.animation.AnimatorSet;
import android.app.Activity;
import android.content.ComponentName;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.databinding.DataBindingUtil;
import androidx.databinding.ViewDataBinding;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.MutableLiveData;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.t2;
import com.android.systemui.shared.recents.model.Task;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.AccessibilityUtils;
import com.honeyspace.recents.OverviewEventHandler;
import com.honeyspace.ui.common.taskChangerLayout.RecentStyler;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskViewModel;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlowKt;

/* JADX INFO: loaded from: classes2.dex */
public final class u0 extends androidx.recyclerview.widget.k1 implements qe.a, LogTag {
    public final r0 A;
    public final r0 B;
    public final r0 C;
    public final qh.a D;
    public AnimatorSet E;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f14486e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final TaskListViewModel f14487h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final TaskViewModel f14488i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final LifecycleOwner f14489j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final AccessibilityUtils f14490k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final OverviewEventHandler f14491l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final String f14492m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final mm.j f14493n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final ArrayList f14494o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public RecyclerView f14495p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f14496q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final MutableStateFlow f14497r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f14498s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public int f14499t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public um.a f14500u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public um.a f14501v;
    public um.e w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public um.a f14502x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public um.e f14503y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final qh.a f14504z;

    public u0(int i6, TaskListViewModel taskListViewModel, TaskViewModel taskViewModel, q1 q1Var, AccessibilityUtils accessibilityUtils, OverviewEventHandler overviewEventHandler) {
        gi.k.m(taskListViewModel, "taskListViewModel");
        gi.k.m(taskViewModel, "taskViewModel");
        gi.k.m(q1Var, "lifecycleOwner");
        gi.k.m(accessibilityUtils, "accessibilityUtils");
        gi.k.m(overviewEventHandler, "overviewEventHandler");
        this.f14486e = i6;
        this.f14487h = taskListViewModel;
        this.f14488i = taskViewModel;
        this.f14489j = q1Var;
        this.f14490k = accessibilityUtils;
        this.f14491l = overviewEventHandler;
        this.f14492m = "TaskAdapter";
        this.f14493n = gi.k.G(new hc.c(22, this));
        this.f14494o = new ArrayList();
        this.f14497r = StateFlowKt.MutableStateFlow(-1);
        this.f14498s = 2;
        this.f14499t = 3;
        this.f14504z = new qh.a();
        this.A = new r0(this);
        this.B = new r0(this);
        this.C = new r0(this);
        this.D = new qh.a();
    }

    public final int a(int i6) {
        boolean z2;
        ArrayList arrayList = this.f14494o;
        int size = arrayList.size();
        for (int i10 = 0; i10 < size; i10++) {
            List list = ((ee.b) arrayList.get(i10)).f9705a;
            if ((list instanceof Collection) && list.isEmpty()) {
                z2 = false;
                break;
            }
            Iterator it = list.iterator();
            do {
                if (!it.hasNext()) {
                    z2 = false;
                    break;
                }
                z2 = true;
            } while (!(((Task) it.next()).key.f4893id == i6));
            if (z2) {
                return i10;
            }
        }
        return -1;
    }

    public final void b(List list) {
        Iterator it = list.iterator();
        while (it.hasNext()) {
            Task task = (Task) it.next();
            RecyclerView recyclerView = this.f14495p;
            if (recyclerView == null) {
                gi.k.Z("recentsView");
                throw null;
            }
            String string = recyclerView.getContext().getResources().getString(R.string.app_closed);
            gi.k.l(string, "recentsView.context.reso…ring(R.string.app_closed)");
            Object[] objArr = new Object[1];
            String str = task.titleDescription;
            if (str == null) {
                str = "";
            }
            objArr[0] = str;
            String str2 = String.format(string, Arrays.copyOf(objArr, 1));
            gi.k.l(str2, "format(format, *args)");
            RecyclerView recyclerView2 = this.f14495p;
            if (recyclerView2 == null) {
                gi.k.Z("recentsView");
                throw null;
            }
            recyclerView2.announceForAccessibility(str2);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final boolean c(int i6) {
        Boolean bool;
        ArrayList arrayList = this.f14494o;
        if (i6 < arrayList.size() && (bool = (Boolean) ((MutableLiveData) ((ee.b) arrayList.get(i6)).f9707c.f24860a).getValue()) != null) {
            return bool.booleanValue();
        }
        return false;
    }

    public final boolean d() {
        Activity activity = this.f14491l.getCurrentActivity().get();
        if (activity != null) {
            return activity.semIsResumed();
        }
        return false;
    }

    public final boolean e(int i6) {
        ArrayList arrayList = this.f14494o;
        if (arrayList.isEmpty()) {
            return false;
        }
        List list = ((ee.b) arrayList.get(0)).f9705a;
        if ((list instanceof Collection) && list.isEmpty()) {
            return false;
        }
        Iterator it = list.iterator();
        while (it.hasNext()) {
            if (((Task) it.next()).key.f4893id == i6) {
                return true;
            }
        }
        return false;
    }

    public final void f(int i6, int i10, boolean z2) {
        if (i6 >= getItemCount() || i6 < 0) {
            LogTagBuildersKt.info(this, "onItemRemoved, invalid position " + i6);
            return;
        }
        ArrayList arrayList = this.f14494o;
        this.f14487h.n(((ee.b) arrayList.get(i6)).f9705a, z2);
        if (z2 && this.f14490k.isAccessibilityEnabled()) {
            b(((ee.b) arrayList.get(i6)).f9705a);
        }
        arrayList.remove(i6);
        notifyItemRemoved(i6);
        um.e eVar = this.w;
        if (eVar == null) {
            gi.k.Z("updateAllItemsAfterDismiss");
            throw null;
        }
        eVar.invoke(Integer.valueOf(i6), Integer.valueOf(i10));
        if (getItemCount() == 0 && d()) {
            um.a aVar = this.f14502x;
            if (aVar != null) {
                aVar.mo181invoke();
            } else {
                gi.k.Z("finishRecentsScreen");
                throw null;
            }
        }
    }

    @Override // androidx.recyclerview.widget.k1
    /* JADX INFO: renamed from: g, reason: merged with bridge method [inline-methods] */
    public final void onViewAttachedToWindow(se.r rVar) {
        um.a aVar;
        gi.k.m(rVar, "holder");
        int bindingAdapterPosition = rVar.getBindingAdapterPosition();
        if (bindingAdapterPosition == -1) {
            return;
        }
        ArrayList arrayList = this.f14494o;
        rVar.r((ee.b) arrayList.get(bindingAdapterPosition), bindingAdapterPosition);
        RecentStyler.RecentStyleData value = ((RecentStyler) this.f14493n.getValue()).getRecent().getValue();
        rVar.y(value.getIconSize(), value.getIconGravity(), value.getIconStarMargin(), value.getSceneTopMargin(), value.getSceneStartMargin(), value.getTaskViewCoordinate());
        int size = arrayList.size();
        ComponentName component = ((Task) ((ee.b) arrayList.get(bindingAdapterPosition)).f9705a.get(0)).key.getComponent();
        int i6 = this.f14498s;
        int i10 = this.f14499t;
        View view = rVar.itemView;
        StringBuilder sbS = android.support.v4.media.e.s("attach [position: ", bindingAdapterPosition, "], taskData size: ", size, ", item: ");
        sbS.append(component);
        sbS.append(", animReady: ");
        sbS.append(i6);
        sbS.append(", firstBindingComplete: ");
        sbS.append(i10);
        sbS.append(", view: ");
        sbS.append(view);
        LogTagBuildersKt.info(this, sbS.toString());
        int i11 = this.f14498s;
        if (((arrayList.size() > i11 && bindingAdapterPosition == i11 - 1) || bindingAdapterPosition == arrayList.size() - 1) && (aVar = this.f14500u) != null) {
            aVar.mo181invoke();
            this.f14500u = null;
        }
        int i12 = this.f14499t;
        if (!((arrayList.size() > i12 && bindingAdapterPosition == i12 - 1) || bindingAdapterPosition == arrayList.size() - 1) || this.f14501v == null) {
            return;
        }
        RecyclerView recyclerView = this.f14495p;
        if (recyclerView != null) {
            y0.y.a(recyclerView, new android.support.v4.media.j(recyclerView, this, 8));
        } else {
            gi.k.Z("recentsView");
            throw null;
        }
    }

    @Override // androidx.recyclerview.widget.k1
    public final int getItemCount() {
        return this.f14494o.size();
    }

    @Override // androidx.recyclerview.widget.k1
    public final int getItemViewType(int i6) {
        return this.f14486e;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f14492m;
    }

    @Override // androidx.recyclerview.widget.k1
    /* JADX INFO: renamed from: h, reason: merged with bridge method [inline-methods] */
    public final void onViewDetachedFromWindow(se.r rVar) {
        gi.k.m(rVar, "holder");
        int bindingAdapterPosition = rVar.getBindingAdapterPosition();
        if (bindingAdapterPosition != -1) {
            ArrayList arrayList = this.f14494o;
            if (bindingAdapterPosition < arrayList.size()) {
                int size = arrayList.size();
                ComponentName component = ((Task) ((ee.b) arrayList.get(bindingAdapterPosition)).f9705a.get(0)).key.getComponent();
                View view = rVar.itemView;
                StringBuilder sbS = android.support.v4.media.e.s("detach [position: ", bindingAdapterPosition, "], taskData size: ", size, ", item: ");
                sbS.append(component);
                sbS.append(", view: ");
                sbS.append(view);
                LogTagBuildersKt.info(this, sbS.toString());
            }
        }
        rVar.z();
    }

    @Override // androidx.recyclerview.widget.k1
    public final void onAttachedToRecyclerView(RecyclerView recyclerView) {
        gi.k.m(recyclerView, "recyclerView");
        this.f14495p = recyclerView;
        this.f14496q = recyclerView.getResources().getDimensionPixelSize(R.dimen.digital_well_being_height);
    }

    @Override // androidx.recyclerview.widget.k1
    public final void onBindViewHolder(t2 t2Var, int i6) {
        gi.k.m((se.r) t2Var, "holder");
    }

    @Override // androidx.recyclerview.widget.k1
    public final t2 onCreateViewHolder(ViewGroup viewGroup, int i6) {
        gi.k.m(viewGroup, "parent");
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(viewGroup.getContext());
        int i10 = 0;
        if (i6 == 0) {
            int i11 = de.i.f8783o;
            de.i iVar = (de.i) ViewDataBinding.inflateInternal(layoutInflaterFrom, R.layout.task_layout, viewGroup, false, DataBindingUtil.getDefaultComponent());
            gi.k.l(iVar, "inflate(inflater, parent, false)");
            return new se.j(iVar, this.f14489j, this.f14488i, this.f14487h, this.f14496q, this.f14504z, this.A, this.B, this.C, new s0(this, i10));
        }
        int i12 = 1;
        if (i6 == 1) {
            int i13 = de.i.f8783o;
            de.i iVar2 = (de.i) ViewDataBinding.inflateInternal(layoutInflaterFrom, R.layout.task_layout, viewGroup, false, DataBindingUtil.getDefaultComponent());
            gi.k.l(iVar2, "inflate(inflater, parent, false)");
            return new se.b(iVar2, this.f14489j, this.f14488i, this.f14487h, this.f14496q, this.f14504z, this.A, this.B, this.C, new s0(this, i12));
        }
        int i14 = 2;
        if (i6 == 2) {
            int i15 = de.i.f8783o;
            de.i iVar3 = (de.i) ViewDataBinding.inflateInternal(layoutInflaterFrom, R.layout.task_layout, viewGroup, false, DataBindingUtil.getDefaultComponent());
            gi.k.l(iVar3, "inflate(inflater, parent, false)");
            return new se.p(iVar3, this.f14489j, this.f14488i, this.f14487h, this.f14496q, this.f14504z, this.A, this.B, this.C, new s0(this, i14));
        }
        if (i6 != 3) {
            int i16 = de.g.f8770p;
            de.g gVar = (de.g) ViewDataBinding.inflateInternal(layoutInflaterFrom, R.layout.slim_list_task_layout, viewGroup, false, DataBindingUtil.getDefaultComponent());
            gi.k.l(gVar, "inflate(inflater, parent, false)");
            return new se.n(gVar, this.f14489j, this.f14488i, this.f14487h, this.f14496q, this.f14504z, this.A, this.C, this.D);
        }
        int i17 = de.s.f8815p;
        de.s sVar = (de.s) ViewDataBinding.inflateInternal(layoutInflaterFrom, R.layout.vertical_list_task_layout, viewGroup, false, DataBindingUtil.getDefaultComponent());
        gi.k.l(sVar, "inflate(inflater, parent, false)");
        return new se.w(sVar, this.f14489j, this.f14488i, this.f14487h, this.f14496q, this.f14504z, this.A, this.B, this.C, this.D);
    }
}
