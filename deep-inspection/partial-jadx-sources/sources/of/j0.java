package of;

import com.honeyspace.ui.common.util.FileUtils;
import com.honeyspace.ui.common.widget.HoneyAppWidgetHostView;
import com.honeyspace.ui.common.widget.WidgetConstant;
import com.honeyspace.ui.common.widget.WidgetPreferenceHelper;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceCellLayout;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceCellLayoutContainer;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceFastRecyclerView;
import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class j0 extends kotlin.jvm.internal.j implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f19115e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j0(int i6, Object obj) {
        super(0, obj, WorkspaceCellLayout.class, "invalidate", "invalidate()V");
        this.f19115e = i6;
        if (i6 == 1) {
            super(0, obj, WorkspaceCellLayout.class, "invalidate", "invalidate()V");
        } else if (i6 != 2) {
        } else {
            super(0, obj, b5.class, "performPreShutdownTasks", "performPreShutdownTasks()V");
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final /* bridge */ /* synthetic */ Object mo181invoke() throws IOException {
        mm.n nVar = mm.n.f17980a;
        switch (this.f19115e) {
            case 0:
                invoke();
                break;
            case 1:
                invoke();
                break;
            default:
                invoke();
                break;
        }
        return nVar;
    }

    public final void invoke() throws IOException {
        switch (this.f19115e) {
            case 0:
                ((WorkspaceCellLayout) this.receiver).invalidate();
                return;
            case 1:
                ((WorkspaceCellLayout) this.receiver).invalidate();
                return;
            default:
                b5 b5Var = (b5) this.receiver;
                b5Var.getClass();
                FileUtils fileUtils = FileUtils.INSTANCE;
                File targetDir = fileUtils.getTargetDir(b5Var.getContext(), WidgetConstant.BOOT_CACHE_WIDGET_FOLDER_NAME);
                if (targetDir != null) {
                    fileUtils.deleteFileInDir(targetDir);
                    WidgetPreferenceHelper widgetPreferenceHelper = WidgetPreferenceHelper.INSTANCE;
                    widgetPreferenceHelper.saveCurrentOrientation(b5Var.getContext());
                    widgetPreferenceHelper.saveCurrentNightMode(b5Var.getContext());
                    WorkspaceFastRecyclerView workspaceFastRecyclerView = b5Var.H;
                    if (workspaceFastRecyclerView != null) {
                        int childCount = workspaceFastRecyclerView.getChildCount();
                        if (childCount > 1) {
                            childCount = 1;
                        }
                        an.c cVarX0 = k9.c.X0(0, childCount);
                        ArrayList arrayList = new ArrayList(cn.n.u0(cVarX0, 10));
                        an.b it = cVarX0.iterator();
                        while (it.f538i) {
                            arrayList.add(workspaceFastRecyclerView.getChildAt(it.a()));
                        }
                        ArrayList arrayList2 = new ArrayList();
                        for (Object obj : arrayList) {
                            if (obj instanceof WorkspaceCellLayoutContainer) {
                                arrayList2.add(obj);
                            }
                        }
                        Iterator it2 = arrayList2.iterator();
                        while (it2.hasNext()) {
                            cn.f fVar = new cn.f(cn.m.z0(k9.a.B((WorkspaceCellLayoutContainer) it2.next()), f1.f19039i));
                            while (fVar.hasNext()) {
                                cn.f fVar2 = new cn.f(cn.m.z0(k9.a.B((WorkspaceCellLayout) fVar.next()), f1.f19040j));
                                while (fVar2.hasNext()) {
                                    ((HoneyAppWidgetHostView) fVar2.next()).captureWidgetView();
                                }
                            }
                        }
                        return;
                    }
                    gi.k.Z("workspaceFastRecyclerView");
                    throw null;
                }
                return;
        }
    }
}
