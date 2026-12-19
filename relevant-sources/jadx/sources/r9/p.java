package r9;

import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Bitmap;
import android.view.View;
import android.view.WindowInsets;
import androidx.databinding.ObservableArrayList;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.AccessibilityUtils;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.ui.common.drag.DragItem;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.iconview.FolderIconSupplier;
import com.honeyspace.ui.common.iconview.FolderIconView;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.honeypots.applist.presentation.ApplistCellLayout;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import d9.z0;
import eb.o0;
import eb.w0;
import eb.w2;
import ic.t;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.NoSuchElementException;
import ka.s;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import s9.i0;
import s9.u;

/* JADX INFO: loaded from: classes.dex */
public final class p extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f21432e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f21433h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f21434i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Object f21435j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ Object f21436k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public p(View view, View.DragShadowBuilder dragShadowBuilder, ArrayList arrayList, t tVar) {
        super(0);
        this.f21432e = 8;
        this.f21434i = view;
        this.f21433h = dragShadowBuilder;
        this.f21435j = arrayList;
        this.f21436k = tVar;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        mm.n nVar = mm.n.f17980a;
        switch (this.f21432e) {
            case 0:
                q qVar = (q) this.f21433h;
                Context context = ((View) this.f21434i).getContext();
                gi.k.l(context, "v.context");
                qVar.f(context);
                ((z0) this.f21435j).c(qVar.f21441k);
                return (WindowInsets) this.f21436k;
            case 1:
                invoke();
                return nVar;
            case 2:
                invoke();
                return nVar;
            case 3:
                invoke();
                return nVar;
            case 4:
                invoke();
                return nVar;
            case 5:
                invoke();
                return nVar;
            case 6:
                invoke();
                return nVar;
            case 7:
                invoke();
                return nVar;
            default:
                invoke();
                return nVar;
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ p(Object obj, Object obj2, Object obj3, Object obj4, int i6) {
        super(0);
        this.f21432e = i6;
        this.f21433h = obj;
        this.f21434i = obj2;
        this.f21435j = obj3;
        this.f21436k = obj4;
    }

    /* JADX WARN: Code duplicated, block: B:116:0x0228 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:119:0x01eb A[SYNTHETIC] */
    public final void invoke() {
        Object next;
        Honey honey;
        Honey honey2;
        int i6 = this.f21432e;
        int i10 = 0;
        int i11 = 1;
        Object obj = this.f21436k;
        Object obj2 = this.f21435j;
        Object obj3 = this.f21434i;
        Object obj4 = this.f21433h;
        switch (i6) {
            case 1:
                BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getDefault()), null, null, new u((u9.c) obj4, (i0) obj3, (Context) obj2, (c9.i0) obj, null), 3, null);
                return;
            case 2:
                LogTagBuildersKt.info((IconView) obj4, "playIconRemoveAnimation: finished!");
                ka.q qVar = (ka.q) obj3;
                qVar.q((ha.e) obj2);
                HoneyPot.removeHoney$default(qVar.f16330i, (Honey) obj, false, 2, null);
                return;
            case 3:
                ApplistCellLayout applistCellLayout = (ApplistCellLayout) obj4;
                LogTagBuildersKt.info(applistCellLayout, "dropToCreateFolder notifyFolderItemsChanged doOnEnd");
                ApplistCellLayout.c(applistCellLayout, (List) obj3, (List) obj2);
                FolderIconView folderIconView = (FolderIconView) obj;
                if (folderIconView != null) {
                    if (ValueAnimator.areAnimatorsEnabled()) {
                        folderIconView.post(new s(folderIconView, i10));
                        return;
                    } else {
                        folderIconView.postDelayed(new s(folderIconView, i11), 100L);
                        return;
                    }
                }
                return;
            case 4:
                ApplistCellLayout applistCellLayout2 = (ApplistCellLayout) obj4;
                LogTagBuildersKt.info(applistCellLayout2, "dropToExistFolder notifyFolderItemsChanged doOnEnd");
                ApplistCellLayout.c(applistCellLayout2, (List) obj3, (List) obj2);
                IconView iconView = (IconView) obj;
                FolderIconView folderIconView2 = iconView instanceof FolderIconView ? (FolderIconView) iconView : null;
                if (folderIconView2 != null) {
                    folderIconView2.doOnIconDropEnd();
                    return;
                }
                return;
            case 5:
                ApplistViewModel applistViewModel = (ApplistViewModel) obj4;
                ha.e eVar = (ha.e) obj2;
                applistViewModel.getClass();
                Map<IconItem, Integer> children = ((FolderItem) obj3).getChildren();
                ArrayList arrayList = new ArrayList(children.size());
                Iterator<Map.Entry<IconItem, Integer>> it = children.entrySet().iterator();
                while (it.hasNext()) {
                    IconItem key = it.next().getKey();
                    gi.k.k(key, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                    arrayList.add(new ha.c((AppItem) key, -1, -1));
                }
                if (arrayList.isEmpty()) {
                    i10 = 1;
                } else {
                    boolean zB = applistViewModel.B();
                    ObservableArrayList observableArrayList = applistViewModel.C;
                    if (!zB && (!observableArrayList.isEmpty())) {
                        if (!observableArrayList.isEmpty()) {
                            Iterator<T> it2 = observableArrayList.iterator();
                            while (it2.hasNext()) {
                                if (((ha.e) it2.next()).d() == eVar.d()) {
                                    i11 = 0;
                                }
                            }
                        }
                        if (i11 != 0) {
                            int iD = eVar.d();
                            Iterator<T> it3 = observableArrayList.iterator();
                            if (!it3.hasNext()) {
                                throw new NoSuchElementException();
                            }
                            int iD2 = ((ha.e) it3.next()).d();
                            while (it3.hasNext()) {
                                int iD3 = ((ha.e) it3.next()).d();
                                if (iD2 < iD3) {
                                    iD2 = iD3;
                                }
                            }
                            if (iD > iD2) {
                                ((ha.c) arrayList.get(0)).f12931h = eVar.d();
                                ((ha.c) arrayList.get(0)).f12932i = 0;
                            }
                        }
                    }
                    Iterator it4 = arrayList.iterator();
                    while (it4.hasNext()) {
                        applistViewModel.m(observableArrayList, (ha.c) it4.next());
                    }
                }
                if (i10 != 0) {
                    return;
                }
                applistViewModel.n0();
                ApplistViewModel.d0(applistViewModel, nm.o.f18313e, applistViewModel.C, false, false, false, 112);
                um.a aVar = (um.a) obj;
                if (aVar != null) {
                    aVar.mo181invoke();
                    return;
                }
                return;
            case 6:
                ((FolderIconSupplier) obj4).updateIconWithBg((Bitmap) obj3, (List) obj2, ((o0) obj).n().S().getIconSize());
                return;
            case 7:
                LogTagBuildersKt.info((w0) obj4, "onBackPressed");
                ((w2) obj3).e((Context) obj2, (AccessibilityUtils) obj, true);
                return;
            default:
                View view = (View) obj3;
                view.updateDragShadow((View.DragShadowBuilder) obj4);
                view.setVisibility(4);
                ArrayList<View> arrayList2 = new ArrayList();
                Iterator it5 = ((List) obj2).iterator();
                while (it5.hasNext()) {
                    View view2 = ((DragItem) it5.next()).getView();
                    if (view2 != null) {
                        arrayList2.add(view2);
                    }
                }
                t tVar = (t) obj;
                for (View view3 : arrayList2) {
                    Iterator<T> it6 = tVar.C.getHoneys().iterator();
                    do {
                        if (it6.hasNext()) {
                            next = it6.next();
                            honey2 = (Honey) next;
                            if (!(honey2 instanceof Honey)) {
                                honey2 = null;
                            }
                        } else {
                            next = null;
                        }
                        honey = (Honey) next;
                        if (honey != null) {
                            tVar.C.removeHoney(honey, true);
                        }
                    } while (!gi.k.d(honey2 != null ? honey2.getView() : null, view3));
                    honey = (Honey) next;
                    if (honey != null) {
                        tVar.C.removeHoney(honey, true);
                    }
                }
                return;
        }
    }
}
