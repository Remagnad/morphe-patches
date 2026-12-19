package eb;

import android.graphics.drawable.Drawable;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.ui.common.ModelFeature;

/* JADX INFO: loaded from: classes2.dex */
public final class a0 extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ o0 f9267e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ boolean f9268h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a0(o0 o0Var, boolean z2) {
        super(1);
        this.f9267e = o0Var;
        this.f9268h = z2;
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        bb.g gVar;
        FolderItem folderItem;
        MutableLiveData<x0.h> supplier;
        x0.h value;
        Drawable drawable;
        boolean zBooleanValue = ((Boolean) obj).booleanValue();
        o0 o0Var = this.f9267e;
        if (zBooleanValue) {
            o0Var.E(true);
        }
        if (ModelFeature.Companion.isFoldModel() && (gVar = o0Var.f9503n) != null && (folderItem = gVar.f3689h) != null && (supplier = folderItem.getSupplier()) != null && (value = supplier.getValue()) != null && (drawable = (Drawable) value.get()) != null) {
            o0.c(o0Var, drawable);
        }
        if (this.f9268h) {
            o0Var.n().h1(1);
        }
        return mm.n.f17980a;
    }
}
