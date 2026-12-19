package af;

import android.app.ActivityManager;
import android.app.ActivityOptions;
import android.content.Context;
import android.view.View;
import android.view.ViewGroup;
import androidx.databinding.DataBindingUtil;
import androidx.databinding.ViewDataBinding;
import androidx.lifecycle.ViewModelLazy;
import androidx.recyclerview.widget.GridLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.reflection.ActivityOptionsReflection;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.entity.ViewModelRetainPolicy;
import com.honeyspace.ui.honeypots.taskswitcher.viewmodel.TaskSwitcherViewModel;
import com.sec.android.app.launcher.R;
import gi.k;
import javax.inject.Inject;
import kotlin.jvm.internal.a0;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import r9.l;

/* JADX INFO: loaded from: classes2.dex */
public final class j extends HoneyPot {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f433e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ViewModelLazy f434h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final mm.j f435i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f436j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    @Inject
    public j(Context context) {
        super(context, ViewModelRetainPolicy.HONEY_SPACE);
        k.m(context, "context");
        this.f433e = "TaskSwitcherPot";
        i iVar = new i(this);
        this.f434h = new ViewModelLazy(a0.a(TaskSwitcherViewModel.class), new l(this, 21), iVar, null, 8, null);
        this.f435i = k.G(new hc.c(28, this));
        this.f436j = true;
    }

    public final g a() {
        return (g) this.f435i.getValue();
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final View createView() {
        View viewInflate = getLayoutInflater().inflate(R.layout.task_switcher_pot_view, (ViewGroup) null, false);
        int i6 = xe.c.f25625m;
        xe.c cVar = (xe.c) ViewDataBinding.bind(DataBindingUtil.getDefaultComponent(), viewInflate, R.layout.task_switcher_pot_view);
        cVar.d((TaskSwitcherViewModel) this.f434h.getValue());
        cVar.c(new a(getContext(), getContext().getResources().getConfiguration().orientation == 2));
        g gVarA = a();
        RecyclerView recyclerView = cVar.f25628i;
        recyclerView.setAdapter(gVarA);
        getContext();
        recyclerView.setLayoutManager(new GridLayoutManager(1, 0, false));
        recyclerView.setOnKeyListener(new c(this, cVar, 1));
        cVar.setLifecycleOwner(this);
        cVar.executePendingBindings();
        k.l(viewInflate, "it");
        return viewInflate;
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f433e;
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.ui.common.entity.HoneyUIComponent, com.honeyspace.sdk.Honey
    public final void onDestroy() {
        ye.a aVar;
        int i6;
        if ((a().getItemCount() > 0 && this.f436j) && (aVar = ((TaskSwitcherViewModel) this.f434h.getValue()).f7377j) != null && (i6 = aVar.f26097a) > 0) {
            ActivityOptions activityOptionsMakeBasic = ActivityOptions.makeBasic();
            activityOptionsMakeBasic.setLaunchDisplayId(0);
            new ActivityOptionsReflection().setResumedAffordanceAnimation(activityOptionsMakeBasic);
            Context context = getContext();
            Object obj = n0.g.f17990a;
            Object objB = o0.c.b(context, ActivityManager.class);
            if (objB == null) {
                throw new IllegalStateException(android.support.v4.media.e.r("Cannot find system service ", a0.a(ActivityManager.class).b(), ".").toString());
            }
            ((ActivityManager) objB).moveTaskToFront(i6, 2, activityOptionsMakeBasic.toBundle());
        }
        super.onDestroy();
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final void onViewCreated() {
        super.onViewCreated();
        LogTagBuildersKt.info(this, "onViewCreated");
        BuildersKt__Builders_commonKt.launch$default(getHoneyPotScope(), null, null, new h(this, null), 3, null);
    }
}
