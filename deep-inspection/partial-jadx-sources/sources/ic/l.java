package ic;

import android.content.Context;
import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.ui.common.model.IconItemDataCreator;
import dagger.hilt.EntryPoints;
import dagger.hilt.android.EntryPointAccessors;

/* JADX INFO: loaded from: classes2.dex */
public final class l extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f14254e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ o f14255h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ l(o oVar, int i6) {
        super(0);
        this.f14254e = i6;
        this.f14255h = oVar;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        int i6 = this.f14254e;
        o oVar = this.f14255h;
        switch (i6) {
            case 0:
                EntryPointAccessors entryPointAccessors = EntryPointAccessors.INSTANCE;
                return (IconItemDataCreator) ((gl.t) ((e) EntryPointAccessors.fromApplication(ContextExtensionKt.getHomeAppContext(oVar.f14262e), e.class))).P0.get();
            default:
                Context context = oVar.f14263h.getContext();
                gi.k.l(context, "hotseatCellLayout.context");
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), SingletonEntryPoint.class)).getOpenThemeDataSource();
        }
    }
}
