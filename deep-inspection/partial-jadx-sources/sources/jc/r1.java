package jc;

import android.content.ComponentName;
import android.view.View;
import androidx.lifecycle.ViewModelKt;
import com.honeyspace.sdk.source.entity.StackedWidgetItem;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public final class r1 extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f15377e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ int f15378h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f15379i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ r1(int i6, int i10, Object obj) {
        super(1);
        this.f15377e = i10;
        this.f15379i = obj;
        this.f15378h = i6;
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        String packageName;
        int i6 = this.f15377e;
        boolean z2 = false;
        int i10 = this.f15378h;
        Object obj2 = this.f15379i;
        switch (i6) {
            case 0:
                yc.g gVar = (yc.g) obj;
                gi.k.m(gVar, "it");
                ComponentName componentName = gVar.f26068i;
                if (((componentName == null || (packageName = componentName.getPackageName()) == null || !packageName.equals((String) obj2)) ? false : true) && gVar.f26067h == i10) {
                    z2 = true;
                }
                return Boolean.valueOf(z2);
            case 1:
                View view = (View) obj;
                gi.k.m(view, "taskView");
                return Boolean.valueOf(((ie.j0) obj2).getChildAdapterPosition(view) == i10);
            default:
                lf.i0 i0Var = (lf.i0) obj;
                gi.k.m(i0Var, "it");
                if (i0Var instanceof StackedWidgetItem) {
                    WorkspaceViewModel workspaceViewModel = (WorkspaceViewModel) obj2;
                    BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(workspaceViewModel), null, null, new pf.z0(workspaceViewModel, i10, null), 3, null);
                }
                return mm.n.f17980a;
        }
    }
}
