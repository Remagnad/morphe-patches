package yi;

import android.content.Context;
import com.honeyspace.ui.common.model.FolderType;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ i f26129e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Context f26130h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(i iVar, Context context) {
        super(0);
        this.f26129e = iVar;
        this.f26130h = context;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        i iVar = this.f26129e;
        cb.h hVar = iVar.n().H;
        boolean zD = gi.k.d(hVar != null ? hVar.f4415i : null, FolderType.PopupType.INSTANCE);
        Context context = this.f26130h;
        if (!zD) {
            zi.b bVar = new zi.b(context, iVar.n().f7757f1, iVar.f26135v, iVar.f26136x);
            bVar.f26395i = new d(iVar, 1);
            return bVar;
        }
        zi.d dVar = new zi.d(context, iVar.n().f7757f1);
        dVar.f26395i = new d(iVar, 0);
        dVar.f26396j = new androidx.picker.features.composable.widget.b(11, iVar);
        dVar.f26407o = new e(iVar);
        return dVar;
    }
}
