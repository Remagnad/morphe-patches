package ne;

import android.content.Context;
import androidx.recyclerview.widget.RecyclerView;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.ui.common.taskChangerLayout.RecentStyler;
import com.honeyspace.ui.common.taskChangerLayout.RecentStylerEntryPoint;
import dagger.hilt.EntryPoints;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f18176e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ RecyclerView f18177h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ b(RecyclerView recyclerView, int i6) {
        super(0);
        this.f18176e = i6;
        this.f18177h = recyclerView;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final /* bridge */ /* synthetic */ Object mo181invoke() {
        switch (this.f18176e) {
            case 0:
                break;
            default:
                break;
        }
        return mo181invoke();
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final RecentStyler mo181invoke() {
        int i6 = this.f18176e;
        RecyclerView recyclerView = this.f18177h;
        switch (i6) {
            case 0:
                Context context = recyclerView.getContext();
                gi.k.l(context, "view.context");
                return ((RecentStylerEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), RecentStylerEntryPoint.class)).getRecentStyler();
            default:
                Context context2 = recyclerView.getContext();
                gi.k.l(context2, "view.context");
                return ((RecentStylerEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context2), RecentStylerEntryPoint.class)).getRecentStyler();
        }
    }
}
