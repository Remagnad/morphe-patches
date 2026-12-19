package qk;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Matrix;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.lifecycle.MutableLiveData;
import androidx.recyclerview.widget.k1;
import androidx.recyclerview.widget.t2;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.EncryptionUtils;
import com.honeyspace.common.utils.MultiWindowUtils;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyData;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.common.iconview.LiveIconSupplier;
import com.samsung.app.honeyspace.edge.fromrecent.entity.FromRecentItem;
import com.samsung.app.honeyspace.edge.fromrecent.presentation.FromRecentTextView;
import com.samsung.app.honeyspace.edge.fromrecent.presentation.GridLayoutManagerWrapper;
import com.sec.android.app.launcher.R;
import eb.t1;
import eb.x;
import gi.k;
import hc.h2;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import nm.o;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends k1 implements LogTag {
    public final String[] A;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f20959e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HoneyPot f20960h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final MutableLiveData f20961i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final MutableLiveData f20962j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final MutableLiveData f20963k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final MutableLiveData f20964l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final j f20965m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final String f20966n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public d f20967o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public List f20968p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final ArrayList f20969q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public List f20970r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final ArrayList f20971s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public List f20972t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final ArrayList f20973u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public List f20974v;
    public final ArrayList w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final ArrayList f20975x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public boolean f20976y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public int f20977z;

    public b(Context context, HoneyPot honeyPot, MutableLiveData mutableLiveData, MutableLiveData mutableLiveData2, MutableLiveData mutableLiveData3, MutableLiveData mutableLiveData4, j jVar) {
        gi.k.m(context, "context");
        gi.k.m(honeyPot, "pot");
        gi.k.m(mutableLiveData, "iconStyle");
        gi.k.m(mutableLiveData2, "itemLayout");
        gi.k.m(mutableLiveData3, "thumbnailLayout");
        gi.k.m(mutableLiveData4, "searchText");
        gi.k.m(jVar, "keyAction");
        this.f20959e = context;
        this.f20960h = honeyPot;
        this.f20961i = mutableLiveData;
        this.f20962j = mutableLiveData2;
        this.f20963k = mutableLiveData3;
        this.f20964l = mutableLiveData4;
        this.f20965m = jVar;
        this.f20966n = "FromRecent.Adapter";
        o oVar = o.f18313e;
        this.f20968p = oVar;
        this.f20969q = new ArrayList();
        this.f20970r = oVar;
        this.f20971s = new ArrayList();
        this.f20972t = oVar;
        this.f20973u = new ArrayList();
        this.f20974v = oVar;
        this.w = new ArrayList();
        this.f20975x = new ArrayList();
        this.f20977z = 4;
        String[] stringArray = context.getResources().getStringArray(R.array.running_component_check_allow_list);
        gi.k.l(stringArray, "context.resources.getStr…mponent_check_allow_list)");
        this.A = stringArray;
    }

    public final void a(int i6, ArrayList arrayList) {
        int i10 = 0;
        for (Object obj : arrayList) {
            int i11 = i10 + 1;
            if (i10 < 0) {
                uh.a.k0();
                throw null;
            }
            FromRecentItem fromRecentItem = (FromRecentItem) obj;
            if (g(i6, fromRecentItem)) {
                arrayList.set(i10, fromRecentItem.copy(true));
            } else if (((FromRecentItem) arrayList.get(i10)).isSelected()) {
                arrayList.set(i10, fromRecentItem.copy(false));
            }
            i10 = i11;
        }
    }

    public final List b(int i6, int i10, ArrayList arrayList) {
        ArrayList arrayList2 = new ArrayList();
        for (Object obj : arrayList) {
            if (!g(i6, (FromRecentItem) obj)) {
                arrayList2.add(obj);
            }
        }
        return nm.m.S0(arrayList2, i10);
    }

    public final List c(ArrayList arrayList) {
        if (gi.k.d(arrayList, this.f20969q)) {
            return b(1, 8, arrayList);
        }
        if (gi.k.d(arrayList, this.f20971s)) {
            return b(4, 10, arrayList);
        }
        if (gi.k.d(arrayList, this.f20973u)) {
            a(6, arrayList);
            return arrayList;
        }
        if (gi.k.d(arrayList, this.w)) {
            a(7, arrayList);
            return arrayList;
        }
        List listEmptyList = Collections.emptyList();
        gi.k.l(listEmptyList, "emptyList()");
        return listEmptyList;
    }

    public final GridLayoutManagerWrapper d() {
        GridLayoutManagerWrapper gridLayoutManagerWrapper = new GridLayoutManagerWrapper(this.f20959e);
        gridLayoutManagerWrapper.R = new h2(this, 1);
        return gridLayoutManagerWrapper;
    }

    public final int e(List list) {
        if (list.isEmpty()) {
            return 1;
        }
        int size = list.size() / this.f20977z;
        if (size == 0 || list.size() % this.f20977z != 0) {
            size++;
        }
        return size * this.f20977z;
    }

    public final int f(int i6) {
        if (i6 == 1 || i6 == 2) {
            return 1;
        }
        if (i6 == 4) {
            return e(this.f20968p) + 2;
        }
        if (i6 == 7) {
            return 0;
        }
        return e(this.f20970r) + e(this.f20968p) + 3;
    }

    public final boolean g(int i6, FromRecentItem fromRecentItem) {
        ArrayList<mm.f> arrayList = this.f20975x;
        if (i6 == 1) {
            int taskId = fromRecentItem.getTaskId();
            for (mm.f fVar : arrayList) {
                if (taskId <= -1 || ((Number) fVar.f17967h).intValue() <= -1) {
                    if (gi.k.d(fVar.f17966e, fromRecentItem.getComponent())) {
                        return true;
                    }
                } else if (((Number) fVar.f17967h).intValue() == taskId) {
                    return true;
                }
            }
            return false;
        }
        ComponentKey component = fromRecentItem.getComponent();
        for (mm.f fVar2 : arrayList) {
            if (MultiWindowUtils.INSTANCE.isMultiInstanceComponent(this.f20959e, component.getComponentName())) {
                return false;
            }
            String packageName = ((ComponentKey) fVar2.f17966e).getPackageName();
            Object obj = fVar2.f17966e;
            ComponentKey componentKey = (ComponentKey) obj;
            int userId = componentKey.getUserId();
            if (nm.j.b1(EncryptionUtils.stringToHex(componentKey.getPackageName()), this.A)) {
                if (gi.k.d(obj, component)) {
                    return true;
                }
            } else if (gi.k.d(packageName, component.getPackageName()) && (gi.k.d(packageName, "com.samsung.knox.securefolder") || userId == component.getUserId())) {
                return true;
            }
        }
        return false;
    }

    @Override // androidx.recyclerview.widget.k1
    public final int getItemCount() {
        if (this.f20976y) {
            if (this.f20974v.isEmpty()) {
                return 1;
            }
            return 1 + e(this.f20974v);
        }
        return e(this.f20972t) + e(this.f20970r) + e(this.f20968p) + 4;
    }

    @Override // androidx.recyclerview.widget.k1
    public final int getItemViewType(int i6) {
        if (this.f20976y) {
            if (this.f20974v.isEmpty()) {
                return 8;
            }
            return i6 == e(this.f20974v) ? 9 : 7;
        }
        boolean z2 = false;
        if (i6 == 0) {
            return 0;
        }
        if (1 <= i6 && i6 <= e(this.f20968p)) {
            if (this.f20968p.isEmpty()) {
                return 8;
            }
            boolean z3 = ki.d.f16552a;
            return ki.d.f16560i ? 2 : 1;
        }
        if (i6 == e(this.f20968p) + 1) {
            return 3;
        }
        int iE = e(this.f20968p) + 2;
        if (i6 <= e(this.f20970r) + e(this.f20968p) + 1 && iE <= i6) {
            z2 = true;
        }
        if (z2) {
            return this.f20970r.isEmpty() ? 8 : 4;
        }
        if (i6 == e(this.f20970r) + e(this.f20968p) + 2) {
            return 5;
        }
        return i6 == (e(this.f20972t) + (e(this.f20970r) + e(this.f20968p))) + 3 ? 9 : 6;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f20966n;
    }

    public final void h(d dVar) {
        this.f20967o = dVar;
    }

    public final void i(t2 t2Var) {
        View view;
        if (this.f20959e.getResources().getConfiguration().hardKeyboardHidden == 2) {
            return;
        }
        if (t2Var instanceof rk.b) {
            Honey honey = ((rk.b) t2Var).f21796m;
            view = honey != null ? honey.getView() : null;
        } else {
            view = t2Var.itemView;
        }
        if (view != null) {
            view.setFocusableInTouchMode(true);
            view.requestFocus();
        }
    }

    public final void j(List list) {
        gi.k.m(list, "list");
        ArrayList arrayList = this.f20975x;
        LogTagBuildersKt.info(this, "updateShowingComponents before=" + arrayList + ", after=" + list);
        arrayList.clear();
        arrayList.addAll(list);
        this.f20968p = c(this.f20969q);
        this.f20970r = c(this.f20971s);
        this.f20972t = c(this.f20973u);
        this.f20974v = c(this.w);
        notifyDataSetChanged();
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.recyclerview.widget.k1
    public final void onBindViewHolder(t2 t2Var, int i6) {
        List list;
        View view;
        ni.b bVar;
        gi.k.m(t2Var, "holder");
        IconItem iconItem = null;
        if (t2Var instanceof rk.d) {
            rk.d dVar = (rk.d) t2Var;
            FromRecentTextView fromRecentTextView = dVar.f21800h;
            if (fromRecentTextView == null) {
                gi.k.Z("textView");
                throw null;
            }
            Context context = dVar.f21799e;
            float dimension = context.getResources().getDimension(R.dimen.section_title_text_size);
            float f10 = context.getResources().getConfiguration().fontScale;
            fromRecentTextView.setTextSize(0, dimension * (f10 <= 1.3f ? f10 : 1.3f));
            return;
        }
        if (t2Var instanceof rk.c) {
            rk.c cVar = (rk.c) t2Var;
            boolean z2 = this.f20976y;
            FromRecentTextView fromRecentTextView2 = cVar.f21798h;
            if (fromRecentTextView2 == null) {
                gi.k.Z("textView");
                throw null;
            }
            Context context2 = cVar.f21797e;
            fromRecentTextView2.setText(context2.getResources().getText(z2 ? R.string.no_results_found : R.string.no_items_text));
            FromRecentTextView fromRecentTextView3 = cVar.f21798h;
            if (fromRecentTextView3 == null) {
                gi.k.Z("textView");
                throw null;
            }
            float dimension2 = context2.getResources().getDimension(R.dimen.no_items_text_size);
            float f11 = context2.getResources().getConfiguration().fontScale;
            fromRecentTextView3.setTextSize(0, dimension2 * (f11 <= 1.3f ? f11 : 1.3f));
            return;
        }
        int i10 = 1;
        float fMax = 1.0f;
        if (!(t2Var instanceof rk.f)) {
            if (t2Var instanceof rk.b) {
                final int itemViewType = getItemViewType(i6);
                if (itemViewType == 1 || itemViewType == 2) {
                    list = this.f20968p;
                } else if (itemViewType != 4) {
                    list = itemViewType != 7 ? this.f20972t : this.f20974v;
                } else {
                    list = this.f20970r;
                }
                final int iF = i6 - f(itemViewType);
                if (iF >= list.size()) {
                    t2Var.itemView.setVisibility(4);
                    return;
                }
                t2Var.itemView.setVisibility(0);
                final rk.b bVar2 = (rk.b) t2Var;
                bVar2.q();
                FromRecentItem fromRecentItem = (FromRecentItem) list.get(iF);
                gi.k.m(fromRecentItem, "fromRecentItem");
                if (fromRecentItem.getItem() != null) {
                    Object[] objArr = new Object[2];
                    objArr[0] = ItemType.APP.getValue();
                    IconItem item = fromRecentItem.getItem();
                    if (item != null) {
                        item.setStyle(bVar2.f21791h);
                        item.setContrastWord(new MutableLiveData<>(bVar2.f21793j.getValue()));
                        iconItem = item;
                    }
                    objArr[1] = iconItem;
                    HoneyData honeyData = new HoneyData(-1, uh.a.Q(objArr), null, null, 8, null);
                    Honey honey = bVar2.f21796m;
                    if (honey != null) {
                        honey.updateData(honeyData);
                    }
                    Honey honey2 = bVar2.f21796m;
                    if (honey2 != null && (view = honey2.getView()) != null) {
                        view.setTag(fromRecentItem);
                        view.setOnClickListener(new View.OnClickListener() { // from class: rk.a
                            @Override // android.view.View.OnClickListener
                            public final void onClick(View view2) {
                                x xVar;
                                String str;
                                b bVar3 = bVar2;
                                k.m(bVar3, "this$0");
                                qk.d dVar2 = bVar3.f21794k;
                                if (dVar2 == null || (xVar = dVar2.f20993a) == null) {
                                    return;
                                }
                                Object tag = view2.getTag();
                                FromRecentItem fromRecentItem2 = tag instanceof FromRecentItem ? (FromRecentItem) tag : null;
                                if (fromRecentItem2 != null) {
                                    int i11 = itemViewType;
                                    if (i11 != 1) {
                                        str = i11 != 4 ? "Apps" : "Most";
                                    } else {
                                        str = "Recent";
                                    }
                                    xVar.invoke(fromRecentItem2, str, Integer.valueOf(iF));
                                }
                            }
                        });
                        if (fromRecentItem.isSelected()) {
                            view.setAlpha(0.3f);
                            view.setClickable(false);
                            view.setEnabled(false);
                            view.setLongClickable(false);
                            view.setFocusable(1);
                        } else {
                            view.setAlpha(1.0f);
                            view.setClickable(true);
                            view.setEnabled(true);
                            view.setLongClickable(true);
                        }
                        LiveIconSupplier.Companion companion = LiveIconSupplier.Companion;
                        IconItem item2 = fromRecentItem.getItem();
                        gi.k.k(item2, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                        companion.attach((AppItem) item2, (IconView) view);
                        view.setOnKeyListener(new t1(i10, bVar2));
                    }
                }
                if (iF == 0) {
                    if (itemViewType == 1) {
                        i(t2Var);
                        return;
                    }
                    if (itemViewType == 4) {
                        if (this.f20968p.isEmpty()) {
                            i(t2Var);
                            return;
                        }
                        return;
                    } else {
                        if (itemViewType == 6 && this.f20968p.isEmpty() && this.f20970r.isEmpty()) {
                            i(t2Var);
                            return;
                        }
                        return;
                    }
                }
                return;
            }
            return;
        }
        final int i11 = i6 - 1;
        if (i11 >= this.f20968p.size()) {
            t2Var.itemView.setVisibility(4);
            return;
        }
        t2Var.itemView.setVisibility(0);
        final rk.f fVar = (rk.f) t2Var;
        fVar.q();
        final FromRecentItem fromRecentItem2 = (FromRecentItem) this.f20968p.get(i11);
        gi.k.m(fromRecentItem2, "fromRecentItem");
        if (fromRecentItem2.getItem() != null) {
            if (fromRecentItem2.isSecuredContents()) {
                FrameLayout frameLayout = fVar.f21812n;
                if (frameLayout == null) {
                    gi.k.Z("securedContentsView");
                    throw null;
                }
                frameLayout.setVisibility(0);
                ImageView imageView = fVar.f21811m;
                if (imageView == null) {
                    gi.k.Z("thumbnailImage");
                    throw null;
                }
                imageView.setVisibility(8);
            } else {
                FrameLayout frameLayout2 = fVar.f21812n;
                if (frameLayout2 == null) {
                    gi.k.Z("securedContentsView");
                    throw null;
                }
                frameLayout2.setVisibility(8);
                ImageView imageView2 = fVar.f21811m;
                if (imageView2 == null) {
                    gi.k.Z("thumbnailImage");
                    throw null;
                }
                imageView2.setVisibility(0);
                Bitmap thumbnail = fromRecentItem2.getThumbnail();
                if (thumbnail == null) {
                    ImageView imageView3 = fVar.f21811m;
                    if (imageView3 == null) {
                        gi.k.Z("thumbnailImage");
                        throw null;
                    }
                    imageView3.setBackgroundColor(fromRecentItem2.getColorBackground());
                } else {
                    ImageView imageView4 = fVar.f21811m;
                    if (imageView4 == null) {
                        gi.k.Z("thumbnailImage");
                        throw null;
                    }
                    imageView4.setImageBitmap(fromRecentItem2.getThumbnail());
                    ImageView imageView5 = fVar.f21811m;
                    if (imageView5 == null) {
                        gi.k.Z("thumbnailImage");
                        throw null;
                    }
                    Matrix imageMatrix = imageView5.getImageMatrix();
                    MutableLiveData mutableLiveData = fVar.f21807i;
                    ni.b bVar3 = (ni.b) mutableLiveData.getValue();
                    if (bVar3 != null && (bVar = (ni.b) mutableLiveData.getValue()) != null) {
                        fMax = Math.max(bVar3.f18217a / thumbnail.getWidth(), bVar.f18218b / thumbnail.getHeight());
                    }
                    imageMatrix.setScale(fMax, fMax);
                    ImageView imageView6 = fVar.f21811m;
                    if (imageView6 == null) {
                        gi.k.Z("thumbnailImage");
                        throw null;
                    }
                    imageView6.setImageMatrix(imageMatrix);
                }
            }
            TextView textView = fVar.f21813o;
            if (textView == null) {
                gi.k.Z("textView");
                throw null;
            }
            textView.setText(fromRecentItem2.getLabel());
            fVar.f21806h.setOnClickListener(new View.OnClickListener() { // from class: rk.e
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    x xVar;
                    f fVar2 = fVar;
                    k.m(fVar2, "this$0");
                    FromRecentItem fromRecentItem3 = fromRecentItem2;
                    k.m(fromRecentItem3, "$fromRecentItem");
                    qk.d dVar2 = fVar2.f21808j;
                    if (dVar2 == null || (xVar = dVar2.f20993a) == null) {
                        return;
                    }
                    xVar.invoke(fromRecentItem3, "Recent", Integer.valueOf(i11));
                }
            });
        }
        if (i11 == 0) {
            i(t2Var);
        }
    }

    @Override // androidx.recyclerview.widget.k1
    public final t2 onCreateViewHolder(ViewGroup viewGroup, int i6) {
        gi.k.m(viewGroup, "parent");
        Context context = this.f20959e;
        if (i6 != 0 && i6 != 5) {
            if (i6 == 2) {
                View viewInflate = LayoutInflater.from(context).inflate(R.layout.from_recent_thumbnail_layout, viewGroup, false);
                gi.k.l(viewInflate, "from(context)\n          …il_layout, parent, false)");
                rk.f fVar = new rk.f(this.f20959e, viewInflate, this.f20963k, this.f20967o, this.f20965m);
                fVar.q();
                return fVar;
            }
            if (i6 != 3) {
                if (i6 == 8) {
                    View viewInflate2 = LayoutInflater.from(context).inflate(R.layout.from_recent_no_item_layout, viewGroup, false);
                    gi.k.l(viewInflate2, "from(context)\n          …em_layout, parent, false)");
                    return new rk.c(context, viewInflate2);
                }
                if (i6 == 9) {
                    View viewInflate3 = LayoutInflater.from(context).inflate(R.layout.from_recent_bottom_space_layout, viewGroup, false);
                    gi.k.l(viewInflate3, "from(context)\n          …ce_layout, parent, false)");
                    return new a(viewInflate3);
                }
                View viewInflate4 = LayoutInflater.from(context).inflate(R.layout.from_recent_app_layout, viewGroup, false);
                gi.k.l(viewInflate4, "from(context)\n          …pp_layout, parent, false)");
                rk.b bVar = new rk.b(viewInflate4, this.f20960h, this.f20961i, this.f20962j, this.f20964l, this.f20967o, this.f20965m);
                bVar.q();
                return bVar;
            }
        }
        View viewInflate5 = LayoutInflater.from(context).inflate(R.layout.from_recent_section_layout, viewGroup, false);
        gi.k.l(viewInflate5, "from(context)\n          …on_layout, parent, false)");
        return new rk.d(context, viewInflate5, i6);
    }
}
