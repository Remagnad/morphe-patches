package hc;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import androidx.databinding.DataBindingUtil;
import androidx.databinding.ViewDataBinding;
import androidx.lifecycle.MutableLiveData;
import androidx.recyclerview.widget.RecyclerView;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyScreen;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.RunningTaskViewModel;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes2.dex */
public final class u1 extends androidx.recyclerview.widget.k1 implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final RunningTaskViewModel f13504e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final QuickOptionUtil f13505h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final x1 f13506i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final HoneySharedData f13507j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final HoneyScreenManager f13508k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final String f13509l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final androidx.recyclerview.widget.g f13510m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public RecyclerView f13511n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public b f13512o;

    public u1(RunningTaskViewModel runningTaskViewModel, QuickOptionUtil quickOptionUtil, x1 x1Var, HoneySharedData honeySharedData, HoneyScreenManager honeyScreenManager) {
        gi.k.m(runningTaskViewModel, "viewModel");
        gi.k.m(quickOptionUtil, "quickOptionUtil");
        gi.k.m(x1Var, "parentHoney");
        gi.k.m(honeySharedData, "honeySharedData");
        gi.k.m(honeyScreenManager, "honeyScreenManager");
        this.f13504e = runningTaskViewModel;
        this.f13505h = quickOptionUtil;
        this.f13506i = x1Var;
        this.f13507j = honeySharedData;
        this.f13508k = honeyScreenManager;
        this.f13509l = "MoreTaskListAdapter";
        new ArrayList();
        this.f13510m = new androidx.recyclerview.widget.g(this, new nb.a(1));
    }

    public final void a(View view, yc.g gVar) {
        HoneyScreenManager honeyScreenManager = this.f13508k;
        if (honeyScreenManager.isAddWidgetState()) {
            honeyScreenManager.gotoScreen(honeyScreenManager.getCurrentHoneyScreen() == HoneyScreen.Name.HOME ? HomeScreen.Normal.INSTANCE : AppScreen.Normal.INSTANCE);
        }
        View childAt = ((ViewGroup) view).getChildAt(0);
        if (childAt != null && (childAt instanceof IconView)) {
            QuickOptionUtil.DefaultImpls.showForIcon$default(this.f13505h, gVar, childAt, this.f13506i, null, false, false, 56, null);
        }
    }

    @Override // androidx.recyclerview.widget.k1
    public final int getItemCount() {
        return this.f13510m.f3232f.size();
    }

    @Override // androidx.recyclerview.widget.k1
    public final long getItemId(int i6) {
        return ((yc.g) this.f13510m.f3232f.get(i6)).f26066e;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f13509l;
    }

    @Override // androidx.recyclerview.widget.k1
    public final void onAttachedToRecyclerView(RecyclerView recyclerView) {
        gi.k.m(recyclerView, "recyclerView");
        this.f13511n = recyclerView;
    }

    @Override // androidx.recyclerview.widget.k1
    public final void onBindViewHolder(androidx.recyclerview.widget.t2 t2Var, int i6) {
        MutableLiveData<CharSequence> label;
        s1 s1Var = (s1) t2Var;
        gi.k.m(s1Var, "holder");
        yc.g gVar = (yc.g) this.f13510m.f3232f.get(i6);
        if (gi.k.d(s1Var.itemView.getTag(), gVar)) {
            return;
        }
        s1Var.itemView.setTag(gVar);
        IconItem iconItem = gVar.f26073n;
        ec.c cVar = s1Var.f13475e;
        ((ec.d) cVar).f9672i = iconItem;
        View view = null;
        cVar.f9671h.setText((iconItem == null || (label = iconItem.getLabel()) == null) ? null : label.getValue());
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -1);
        IconItem iconItem2 = gVar.f26073n;
        int i10 = 2;
        if (iconItem2 != null) {
            iconItem2.setStyle(this.f13506i.f13557l);
            Honey honeyCreateHoney$default = HoneyPot.createHoney$default(this.f13506i, null, HoneyType.APPICON.getType(), 0, uh.a.Q(ItemType.APP.getValue(), iconItem2), 5, null);
            if (honeyCreateHoney$default != null) {
                view = honeyCreateHoney$default.getView();
                gi.k.k(view, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView");
                ((IconView) view).updateRunningCueVisibility(((AppItem) iconItem2).getRunningTaskId() != -1);
            }
        }
        if (view != null) {
            view.setTag(gVar);
            IconView iconView = (IconView) view;
            iconView.setDockedTaskbarChild(false);
            iconView.setTaskbarIcon(true);
            FrameLayout frameLayout = cVar.f9670e;
            gi.k.k(frameLayout, "null cannot be cast to non-null type android.view.ViewGroup");
            frameLayout.removeAllViews();
            frameLayout.addView(view, layoutParams);
        }
        View view2 = s1Var.itemView;
        gi.k.l(view2, "holder.itemView");
        view2.setOnTouchListener(new ka.b(gVar, this, i10, view2));
        view2.setOnLongClickListener(new t9.i(4, this, gVar));
        view2.setOnHoverListener(this.f13512o);
    }

    @Override // androidx.recyclerview.widget.k1
    public final androidx.recyclerview.widget.t2 onCreateViewHolder(ViewGroup viewGroup, int i6) {
        gi.k.m(viewGroup, "parent");
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(viewGroup.getContext());
        int i10 = ec.c.f9669j;
        ec.c cVar = (ec.c) ViewDataBinding.inflateInternal(layoutInflaterFrom, R.layout.more_task_item, viewGroup, false, DataBindingUtil.getDefaultComponent());
        gi.k.l(cVar, "inflate(\n            Lay…          false\n        )");
        cVar.setLifecycleOwner(this.f13506i);
        return new s1(cVar);
    }
}
