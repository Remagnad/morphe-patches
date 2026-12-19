package hj;

import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import androidx.lifecycle.MutableLiveData;
import androidx.recyclerview.widget.t2;
import androidx.recyclerview.widget.w0;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.source.IconSource;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.FolderOption;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.common.iconview.LiveIconSupplier;
import com.honeyspace.ui.common.iconview.PairAppsIconSupplier;
import com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem;
import com.samsung.app.honeyspace.edge.appsedge.ui.folder.viewmodel.AppsEdgeFolderViewModel;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.Iterator;
import kotlinx.coroutines.BuildersKt__BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.flow.StateFlow;
import y0.y0;

/* JADX INFO: loaded from: classes2.dex */
public final class m0 extends w0 implements LogTag {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HoneyPot f13764h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final MutableLiveData f13765i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final StateFlow f13766j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final boolean f13767k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final HoneySystemSource f13768l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final ArrayList f13769m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final String f13770n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public ni.a f13771o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f13772p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public Honey f13773q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public um.c f13774r;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m0(HoneyPot honeyPot, MutableLiveData mutableLiveData, StateFlow stateFlow, boolean z2, HoneySystemSource honeySystemSource, ArrayList arrayList) {
        super(new nb.a(3));
        gi.k.m(honeyPot, "honeyPot");
        gi.k.m(mutableLiveData, "iconStyle");
        gi.k.m(stateFlow, "itemLayout");
        gi.k.m(honeySystemSource, "honeySystemSource");
        this.f13764h = honeyPot;
        this.f13765i = mutableLiveData;
        this.f13766j = stateFlow;
        this.f13767k = z2;
        this.f13768l = honeySystemSource;
        this.f13769m = arrayList;
        this.f13770n = android.support.v4.media.e.r("AppsEdge", z2 ? "Panel" : "Setting", ".FavoriteAdapter");
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static final PairAppsIconSupplier c(m0 m0Var, PairAppsItem pairAppsItem, View view) {
        m0Var.getClass();
        Context context = m0Var.f13764h.getContext();
        IconSource iconSource = m0Var.f13768l.getIconSource();
        IconStyle iconStyle = (IconStyle) m0Var.f13765i.getValue();
        return new PairAppsIconSupplier(context, pairAppsItem, iconSource, iconStyle != null ? iconStyle.getIconSize() : 0, view);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f13770n;
    }

    @Override // androidx.recyclerview.widget.k1
    public final void onBindViewHolder(t2 t2Var, int i6) {
        char c3;
        View view;
        int i10;
        final j0 j0Var = (j0) t2Var;
        gi.k.m(j0Var, "holder");
        LogTagBuildersKt.info(this, "onBindViewHolder : pos=" + i6);
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, ((ni.b) this.f13766j.getValue()).f18218b);
        AppsEdgeItem appsEdgeItem = (AppsEdgeItem) this.f3493e.f3232f.get(i6);
        final int i11 = 0;
        j0Var.itemView.setVisibility(0);
        FrameLayout frameLayout = j0Var.f13751i;
        frameLayout.setTag(appsEdgeItem);
        boolean zIsDummy = appsEdgeItem.isDummy();
        HoneyPot honeyPot = this.f13764h;
        if (zIsDummy) {
            View view2 = new View(honeyPot.getContext());
            view2.setTag(appsEdgeItem);
            frameLayout.removeAllViews();
            frameLayout.addView(view2, layoutParams);
            return;
        }
        boolean zIsEmpty = appsEdgeItem.isEmpty();
        View view3 = null;
        MutableLiveData<IconStyle> mutableLiveData = this.f13765i;
        final int i12 = 2;
        boolean z2 = this.f13767k;
        if (zIsEmpty) {
            IconItem item = appsEdgeItem.getItem();
            gi.k.k(item, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
            AppItem appItem = (AppItem) item;
            Object[] objArr = new Object[2];
            objArr[0] = ItemType.APP.getValue();
            appItem.setStyle(mutableLiveData);
            MutableLiveData<x0.h> supplier = appItem.getSupplier();
            Context context = honeyPot.getContext();
            IconStyle value = mutableLiveData.getValue();
            supplier.setValue(new a(context, value != null ? value.getIconSize() : 0, z2));
            appItem.setShowMinusButton(new MutableLiveData<>(Boolean.FALSE));
            objArr[1] = appItem;
            Honey honeyCreateHoney$default = HoneyPot.createHoney$default(this.f13764h, null, HoneyType.APPICON.getType(), appItem.getId(), uh.a.P(objArr), 1, null);
            if (honeyCreateHoney$default != null) {
                j0Var.f13750h = honeyCreateHoney$default;
                view3 = honeyCreateHoney$default.getView();
            }
            if (view3 != null) {
                if (z2) {
                    view3.setOnClickListener(new View.OnClickListener(this) { // from class: hj.h0

                        /* JADX INFO: renamed from: h, reason: collision with root package name */
                        public final /* synthetic */ m0 f13739h;

                        {
                            this.f13739h = this;
                        }

                        /* JADX WARN: Type inference failed for: r3v10, types: [kotlin.jvm.internal.k, um.f] */
                        /* JADX WARN: Type inference failed for: r3v4, types: [kotlin.jvm.internal.k, um.f] */
                        /* JADX WARN: Type inference failed for: r3v7, types: [kotlin.jvm.internal.k, um.f] */
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view4) {
                            ?? r10;
                            AppsEdgeItem appsEdgeItem2;
                            ?? r11;
                            ?? r12;
                            int i13 = i11;
                            m0 m0Var = this.f13739h;
                            switch (i13) {
                                case 0:
                                    gi.k.m(m0Var, "this$0");
                                    ni.a aVar = m0Var.f13771o;
                                    if (aVar != null && (r11 = ((h) aVar).f13734a) != 0) {
                                        gi.k.l(view4, "v");
                                        r11.invoke(view4, null, Boolean.FALSE);
                                        break;
                                    }
                                    break;
                                case 1:
                                    gi.k.m(m0Var, "this$0");
                                    ni.a aVar2 = m0Var.f13771o;
                                    if (aVar2 != null && (r12 = ((h) aVar2).f13734a) != 0) {
                                        Object tag = view4.getTag();
                                        appsEdgeItem2 = tag instanceof AppsEdgeItem ? (AppsEdgeItem) tag : null;
                                        if (appsEdgeItem2 != null) {
                                            r12.invoke(view4, appsEdgeItem2, Boolean.FALSE);
                                        }
                                        break;
                                    }
                                    break;
                                default:
                                    gi.k.m(m0Var, "this$0");
                                    ni.a aVar3 = m0Var.f13771o;
                                    if (aVar3 != null && (r10 = ((h) aVar3).f13734a) != 0) {
                                        Object tag2 = view4.getTag();
                                        appsEdgeItem2 = tag2 instanceof AppsEdgeItem ? (AppsEdgeItem) tag2 : null;
                                        if (appsEdgeItem2 != null) {
                                            r10.invoke(view4, appsEdgeItem2, Boolean.FALSE);
                                        }
                                        break;
                                    }
                                    break;
                            }
                        }
                    });
                }
                if (this.f13772p) {
                    j0Var.itemView.setVisibility(4);
                } else {
                    j0Var.itemView.setVisibility(0);
                }
                view3.setTag(appsEdgeItem);
                frameLayout.removeAllViews();
                frameLayout.addView(view3, layoutParams);
                return;
            }
            return;
        }
        ArrayList arrayList = this.f13769m;
        if (arrayList != null) {
            Iterator it = arrayList.iterator();
            int i13 = 0;
            while (true) {
                if (!it.hasNext()) {
                    arrayList.add(appsEdgeItem);
                    break;
                }
                Object next = it.next();
                int i14 = i13 + 1;
                if (i13 < 0) {
                    uh.a.k0();
                    throw null;
                }
                if (((AppsEdgeItem) next).getItem().getId() == appsEdgeItem.getItem().getId()) {
                    arrayList.set(i13, appsEdgeItem);
                    break;
                }
                i13 = i14;
            }
        }
        String type = appsEdgeItem.getType();
        ItemType itemType = ItemType.PAIR_APPS;
        int i15 = 14;
        if (!(gi.k.d(type, itemType.getValue()) ? true : gi.k.d(type, ItemType.APP.getValue()))) {
            ItemType itemType2 = ItemType.FOLDER;
            if (gi.k.d(type, itemType2.getValue())) {
                um.c cVar = this.f13774r;
                if (cVar != null) {
                    cVar.invoke(appsEdgeItem);
                }
                IconItem item2 = appsEdgeItem.getItem();
                gi.k.k(item2, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.FolderItem");
                FolderItem folderItem = (FolderItem) item2;
                folderItem.setStyle(mutableLiveData);
                Honey honeyCreateHoney$default2 = HoneyPot.createHoney$default(this.f13764h, null, HoneyType.EDGE_FOLDER.getType(), folderItem.getId(), uh.a.P(itemType2.getValue(), new FolderOption(folderItem, AppScreen.Normal.INSTANCE, new androidx.datastore.preferences.protobuf.g(2), 6, null, false, false, 112, null)), 1, null);
                if (honeyCreateHoney$default2 != null) {
                    j0Var.f13750h = honeyCreateHoney$default2;
                    yi.i iVar = (yi.i) honeyCreateHoney$default2;
                    iVar.n().X0 = this.f13771o;
                    AppsEdgeFolderViewModel appsEdgeFolderViewModelN = iVar.n();
                    appsEdgeFolderViewModelN.f7757f1 = z2;
                    appsEdgeFolderViewModelN.f0.setValue(Boolean.valueOf(!z2));
                    view3 = honeyCreateHoney$default2.getView();
                }
                if (view3 != null) {
                    appsEdgeItem.setPosition(i6);
                    view3.setTag(appsEdgeItem);
                    view3.setOnClickListener(new View.OnClickListener(this) { // from class: hj.h0

                        /* JADX INFO: renamed from: h, reason: collision with root package name */
                        public final /* synthetic */ m0 f13739h;

                        {
                            this.f13739h = this;
                        }

                        /* JADX WARN: Type inference failed for: r3v10, types: [kotlin.jvm.internal.k, um.f] */
                        /* JADX WARN: Type inference failed for: r3v4, types: [kotlin.jvm.internal.k, um.f] */
                        /* JADX WARN: Type inference failed for: r3v7, types: [kotlin.jvm.internal.k, um.f] */
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view4) {
                            ?? r10;
                            AppsEdgeItem appsEdgeItem2;
                            ?? r11;
                            ?? r12;
                            int i16 = i12;
                            m0 m0Var = this.f13739h;
                            switch (i16) {
                                case 0:
                                    gi.k.m(m0Var, "this$0");
                                    ni.a aVar = m0Var.f13771o;
                                    if (aVar != null && (r11 = ((h) aVar).f13734a) != 0) {
                                        gi.k.l(view4, "v");
                                        r11.invoke(view4, null, Boolean.FALSE);
                                        break;
                                    }
                                    break;
                                case 1:
                                    gi.k.m(m0Var, "this$0");
                                    ni.a aVar2 = m0Var.f13771o;
                                    if (aVar2 != null && (r12 = ((h) aVar2).f13734a) != 0) {
                                        Object tag = view4.getTag();
                                        appsEdgeItem2 = tag instanceof AppsEdgeItem ? (AppsEdgeItem) tag : null;
                                        if (appsEdgeItem2 != null) {
                                            r12.invoke(view4, appsEdgeItem2, Boolean.FALSE);
                                        }
                                        break;
                                    }
                                    break;
                                default:
                                    gi.k.m(m0Var, "this$0");
                                    ni.a aVar3 = m0Var.f13771o;
                                    if (aVar3 != null && (r10 = ((h) aVar3).f13734a) != 0) {
                                        Object tag2 = view4.getTag();
                                        appsEdgeItem2 = tag2 instanceof AppsEdgeItem ? (AppsEdgeItem) tag2 : null;
                                        if (appsEdgeItem2 != null) {
                                            r10.invoke(view4, appsEdgeItem2, Boolean.FALSE);
                                        }
                                        break;
                                    }
                                    break;
                            }
                        }
                    });
                    final int i16 = 1;
                    view3.setOnLongClickListener(new View.OnLongClickListener(this) { // from class: hj.i0

                        /* JADX INFO: renamed from: h, reason: collision with root package name */
                        public final /* synthetic */ m0 f13744h;

                        {
                            this.f13744h = this;
                        }

                        /* JADX WARN: Type inference failed for: r4v4, types: [kotlin.jvm.internal.k, um.c] */
                        /* JADX WARN: Type inference failed for: r4v9, types: [kotlin.jvm.internal.k, um.c] */
                        @Override // android.view.View.OnLongClickListener
                        public final boolean onLongClick(View view4) {
                            ?? r10;
                            ?? r11;
                            int i17 = i16;
                            j0 j0Var2 = j0Var;
                            m0 m0Var = this.f13744h;
                            switch (i17) {
                                case 0:
                                    gi.k.m(m0Var, "this$0");
                                    gi.k.m(j0Var2, "$holder");
                                    ni.a aVar = m0Var.f13771o;
                                    if (aVar == null || (r11 = ((h) aVar).f13736c) == 0) {
                                        return true;
                                    }
                                    return ((Boolean) r11.invoke(j0Var2.f13751i)).booleanValue();
                                default:
                                    gi.k.m(m0Var, "this$0");
                                    gi.k.m(j0Var2, "$holder");
                                    ni.a aVar2 = m0Var.f13771o;
                                    if (aVar2 == null || (r10 = ((h) aVar2).f13736c) == 0) {
                                        return true;
                                    }
                                    return ((Boolean) r10.invoke(j0Var2.f13751i)).booleanValue();
                            }
                        }
                    });
                    if (!z2) {
                        IconView iconView = (IconView) view3;
                        iconView.setMinusButtonCallback(new p8.t(this, iconView, i15, appsEdgeItem));
                    }
                    frameLayout.removeAllViews();
                    frameLayout.addView(view3, layoutParams);
                    view3.setVisibility(0);
                    return;
                }
                return;
            }
            return;
        }
        String type2 = appsEdgeItem.getType();
        ItemType itemType3 = ItemType.APP;
        if (gi.k.d(type2, itemType3.getValue())) {
            IconItem item3 = appsEdgeItem.getItem();
            gi.k.k(item3, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
            AppItem appItem2 = (AppItem) item3;
            appItem2.setStyle(mutableLiveData);
            Honey honeyCreateHoney$default3 = HoneyPot.createHoney$default(this.f13764h, null, HoneyType.APPICON.getType(), appItem2.getId(), uh.a.P(itemType3.getValue(), appItem2), 1, null);
            if (honeyCreateHoney$default3 != null) {
                j0Var.f13750h = honeyCreateHoney$default3;
                view = honeyCreateHoney$default3.getView();
                if (view != null) {
                    LiveIconSupplier.Companion.attach(appItem2, view);
                    view3 = view;
                }
            }
        } else {
            IconItem item4 = appsEdgeItem.getItem();
            gi.k.k(item4, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.PairAppsItem");
            PairAppsItem pairAppsItem = (PairAppsItem) item4;
            Object[] objArr2 = new Object[2];
            objArr2[0] = itemType.getValue();
            pairAppsItem.setStyle(mutableLiveData);
            if (z2) {
                c3 = 1;
            } else {
                c3 = 1;
                BuildersKt__BuildersKt.runBlocking$default(null, new l0(pairAppsItem, this, null), 1, null);
            }
            objArr2[c3] = pairAppsItem;
            Honey honeyCreateHoney$default4 = HoneyPot.createHoney$default(this.f13764h, null, HoneyType.APPICON.getType(), pairAppsItem.getId(), uh.a.Q(objArr2), 1, null);
            if (honeyCreateHoney$default4 != null) {
                j0Var.f13750h = honeyCreateHoney$default4;
                view = honeyCreateHoney$default4.getView();
                if (view != null) {
                    if (z2) {
                        BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(j0Var.f13749e), null, null, new k0(pairAppsItem, this, view, null), 3, null);
                    }
                    view3 = view;
                }
            }
        }
        if (view3 != null) {
            appsEdgeItem.setPosition(i6);
            view3.setTag(appsEdgeItem);
            final int i17 = 1;
            view3.setOnClickListener(new View.OnClickListener(this) { // from class: hj.h0

                /* JADX INFO: renamed from: h, reason: collision with root package name */
                public final /* synthetic */ m0 f13739h;

                {
                    this.f13739h = this;
                }

                /* JADX WARN: Type inference failed for: r3v10, types: [kotlin.jvm.internal.k, um.f] */
                /* JADX WARN: Type inference failed for: r3v4, types: [kotlin.jvm.internal.k, um.f] */
                /* JADX WARN: Type inference failed for: r3v7, types: [kotlin.jvm.internal.k, um.f] */
                @Override // android.view.View.OnClickListener
                public final void onClick(View view4) {
                    ?? r10;
                    AppsEdgeItem appsEdgeItem2;
                    ?? r11;
                    ?? r12;
                    int i18 = i17;
                    m0 m0Var = this.f13739h;
                    switch (i18) {
                        case 0:
                            gi.k.m(m0Var, "this$0");
                            ni.a aVar = m0Var.f13771o;
                            if (aVar != null && (r11 = ((h) aVar).f13734a) != 0) {
                                gi.k.l(view4, "v");
                                r11.invoke(view4, null, Boolean.FALSE);
                                break;
                            }
                            break;
                        case 1:
                            gi.k.m(m0Var, "this$0");
                            ni.a aVar2 = m0Var.f13771o;
                            if (aVar2 != null && (r12 = ((h) aVar2).f13734a) != 0) {
                                Object tag = view4.getTag();
                                appsEdgeItem2 = tag instanceof AppsEdgeItem ? (AppsEdgeItem) tag : null;
                                if (appsEdgeItem2 != null) {
                                    r12.invoke(view4, appsEdgeItem2, Boolean.FALSE);
                                }
                                break;
                            }
                            break;
                        default:
                            gi.k.m(m0Var, "this$0");
                            ni.a aVar3 = m0Var.f13771o;
                            if (aVar3 != null && (r10 = ((h) aVar3).f13734a) != 0) {
                                Object tag2 = view4.getTag();
                                appsEdgeItem2 = tag2 instanceof AppsEdgeItem ? (AppsEdgeItem) tag2 : null;
                                if (appsEdgeItem2 != null) {
                                    r10.invoke(view4, appsEdgeItem2, Boolean.FALSE);
                                }
                                break;
                            }
                            break;
                    }
                }
            });
            final int i18 = 0;
            view3.setOnLongClickListener(new View.OnLongClickListener(this) { // from class: hj.i0

                /* JADX INFO: renamed from: h, reason: collision with root package name */
                public final /* synthetic */ m0 f13744h;

                {
                    this.f13744h = this;
                }

                /* JADX WARN: Type inference failed for: r4v4, types: [kotlin.jvm.internal.k, um.c] */
                /* JADX WARN: Type inference failed for: r4v9, types: [kotlin.jvm.internal.k, um.c] */
                @Override // android.view.View.OnLongClickListener
                public final boolean onLongClick(View view4) {
                    ?? r10;
                    ?? r11;
                    int i19 = i18;
                    j0 j0Var2 = j0Var;
                    m0 m0Var = this.f13744h;
                    switch (i19) {
                        case 0:
                            gi.k.m(m0Var, "this$0");
                            gi.k.m(j0Var2, "$holder");
                            ni.a aVar = m0Var.f13771o;
                            if (aVar == null || (r11 = ((h) aVar).f13736c) == 0) {
                                return true;
                            }
                            return ((Boolean) r11.invoke(j0Var2.f13751i)).booleanValue();
                        default:
                            gi.k.m(m0Var, "this$0");
                            gi.k.m(j0Var2, "$holder");
                            ni.a aVar2 = m0Var.f13771o;
                            if (aVar2 == null || (r10 = ((h) aVar2).f13736c) == 0) {
                                return true;
                            }
                            return ((Boolean) r10.invoke(j0Var2.f13751i)).booleanValue();
                    }
                }
            });
            if (!z2) {
                IconView iconView2 = (IconView) view3;
                iconView2.setMinusButtonCallback(new p8.t(this, iconView2, i15, appsEdgeItem));
            }
            frameLayout.removeAllViews();
            frameLayout.addView(view3, layoutParams);
            if (appsEdgeItem.isFavorite()) {
                i10 = 0;
                j0Var.itemView.setVisibility(0);
            } else {
                i10 = 0;
                j0Var.itemView.setVisibility(4);
            }
            view3.setVisibility(i10);
            um.c cVar2 = this.f13774r;
            if (cVar2 != null) {
                cVar2.invoke(appsEdgeItem);
            }
            Context context2 = view3.getContext();
            gi.k.l(context2, "context");
            if (z2) {
                return;
            }
            y0.j(view3, new s2.a0(10, context2));
        }
    }

    @Override // androidx.recyclerview.widget.k1
    public final t2 onCreateViewHolder(ViewGroup viewGroup, int i6) {
        gi.k.m(viewGroup, "parent");
        LogTagBuildersKt.info(this, "onCreateViewHolder");
        View viewInflate = LayoutInflater.from(this.f13764h.getContext()).inflate(R.layout.apps_edge_item, (ViewGroup) null);
        gi.k.l(viewInflate, "view");
        return new j0(viewInflate);
    }

    @Override // androidx.recyclerview.widget.k1
    public final void onViewRecycled(t2 t2Var) {
        j0 j0Var = (j0) t2Var;
        gi.k.m(j0Var, "holder");
        super.onViewRecycled(j0Var);
        Object tag = j0Var.f13751i.getTag();
        LogTagBuildersKt.info(this, "onViewRecycled : item=" + (tag instanceof AppsEdgeItem ? (AppsEdgeItem) tag : null));
        Honey honey = j0Var.f13750h;
        if (honey != null) {
            boolean z2 = honey instanceof yi.i;
            int i6 = 2;
            HoneyPot honeyPot = this.f13764h;
            if (!z2) {
                honey.getView().setOnClickListener(null);
                HoneyPot.removeHoney$default(honeyPot, honey, false, 2, null);
            } else if (honeyPot.contains(honey)) {
                yi.i iVar = (yi.i) honey;
                if (!iVar.p().i()) {
                    HoneyPot.removeHoney$default(honeyPot, honey, false, 2, null);
                } else {
                    this.f13773q = honey;
                    iVar.A = new pf.e0(i6, this, honey);
                }
            }
        }
    }
}
