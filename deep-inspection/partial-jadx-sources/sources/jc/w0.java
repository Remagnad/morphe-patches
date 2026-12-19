package jc;

import android.graphics.drawable.Drawable;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.sdk.source.entity.ShortcutItem;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class w0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ HotseatViewModel f15423e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ int f15424h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ IconItem f15425i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public w0(HotseatViewModel hotseatViewModel, int i6, IconItem iconItem, Continuation continuation) {
        super(2, continuation);
        this.f15423e = hotseatViewModel;
        this.f15424h = i6;
        this.f15425i = iconItem;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new w0(this.f15423e, this.f15424h, this.f15425i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        w0 w0Var = (w0) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        w0Var.invokeSuspend(nVar);
        return nVar;
    }

    /* JADX WARN: Code duplicated, block: B:28:0x00bb  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        fc.i eVar;
        fc.i gVar;
        Drawable value;
        Drawable.ConstantState constantState;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        int i6 = this.f15424h;
        HotseatViewModel hotseatViewModel = this.f15423e;
        fc.i iVarG = hotseatViewModel.G(i6);
        if (iVarG != null) {
            LogTagBuildersKt.info(hotseatViewModel, "removeFolder folderItem=" + iVarG);
            hotseatViewModel.P.remove(iVarG);
            gc.a aVar = hotseatViewModel.f6992k;
            ((dc.m) aVar).a(iVarG, "removeFolder from hotseat");
            IconItem iconItem = this.f15425i;
            if (iconItem != null) {
                Drawable drawableNewDrawable = null;
                if (iconItem instanceof AppItem) {
                    gVar = new fc.c((AppItem) iconItem, iVarG.c());
                } else {
                    if (iconItem instanceof ShortcutItem) {
                        ShortcutItem shortcutItem = (ShortcutItem) iconItem;
                        eVar = shortcutItem.isDeepShortcut() ? new fc.e(shortcutItem, iVarG.c()) : new fc.h(shortcutItem, iVarG.c());
                    } else if (iconItem instanceof PairAppsItem) {
                        gVar = new fc.g((PairAppsItem) iconItem, iVarG.c());
                    } else {
                        LogTagBuildersKt.warn(hotseatViewModel, "removeFolder why this is not app? " + iconItem);
                        eVar = null;
                    }
                    if (((eVar instanceof fc.c) || !hotseatViewModel.H.getHiddenItems().contains(((fc.c) eVar).f10975j.getComponent())) && eVar != null) {
                        MutableLiveData<Drawable> icon = eVar.b().getIcon();
                        value = iconItem.getIcon().getValue();
                        if (value != null && (constantState = value.getConstantState()) != null) {
                            drawableNewDrawable = constantState.newDrawable();
                        }
                        icon.setValue(drawableNewDrawable);
                        eVar.b().getDrag().setValue(Boxing.boxBoolean(false));
                        hotseatViewModel.t(iVarG.c(), eVar);
                        uh.a.o0(aVar, eVar, hotseatViewModel.L, 0, 12);
                        LogTagBuildersKt.info(hotseatViewModel, "removeFolder updated into hotseat - " + iconItem.getId() + ", " + iconItem.getLabel());
                    }
                }
                eVar = gVar;
                if (eVar instanceof fc.c) {
                    MutableLiveData<Drawable> icon2 = eVar.b().getIcon();
                    value = iconItem.getIcon().getValue();
                    if (value != null) {
                        drawableNewDrawable = constantState.newDrawable();
                    }
                    icon2.setValue(drawableNewDrawable);
                    eVar.b().getDrag().setValue(Boxing.boxBoolean(false));
                    hotseatViewModel.t(iVarG.c(), eVar);
                    uh.a.o0(aVar, eVar, hotseatViewModel.L, 0, 12);
                    LogTagBuildersKt.info(hotseatViewModel, "removeFolder updated into hotseat - " + iconItem.getId() + ", " + iconItem.getLabel());
                } else {
                    MutableLiveData<Drawable> icon3 = eVar.b().getIcon();
                    value = iconItem.getIcon().getValue();
                    if (value != null) {
                        drawableNewDrawable = constantState.newDrawable();
                    }
                    icon3.setValue(drawableNewDrawable);
                    eVar.b().getDrag().setValue(Boxing.boxBoolean(false));
                    hotseatViewModel.t(iVarG.c(), eVar);
                    uh.a.o0(aVar, eVar, hotseatViewModel.L, 0, 12);
                    LogTagBuildersKt.info(hotseatViewModel, "removeFolder updated into hotseat - " + iconItem.getId() + ", " + iconItem.getLabel());
                }
            }
            HotseatViewModel.j0(hotseatViewModel, true, false, null, true, null, false, 54);
            if (iconItem != null) {
                hotseatViewModel.V();
            }
        }
        return mm.n.f17980a;
    }
}
