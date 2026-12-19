package jc;

import android.content.pm.LauncherActivityInfo;
import android.view.View;
import android.widget.ImageView;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.ui.common.widget.HoneyAppWidgetHostView;
import com.honeyspace.ui.common.widget.SpannableView;
import com.honeyspace.ui.honeypots.workspace.presentation.MinusOneEditContent;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceCellLayoutContainer;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceFastRecyclerView;
import java.util.ArrayList;
import java.util.Objects;

/* JADX INFO: loaded from: classes2.dex */
public final class c0 extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f15219e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final c0 f15201h = new c0(0);

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final c0 f15202i = new c0(1);

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final c0 f15203j = new c0(2);

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final c0 f15204k = new c0(3);

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final c0 f15205l = new c0(4);

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final c0 f15206m = new c0(5);

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final c0 f15207n = new c0(6);

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final c0 f15208o = new c0(7);

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final c0 f15209p = new c0(8);

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final c0 f15210q = new c0(9);

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public static final c0 f15211r = new c0(10);

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public static final c0 f15212s = new c0(11);

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public static final c0 f15213t = new c0(12);

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public static final c0 f15214u = new c0(13);

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public static final c0 f15215v = new c0(14);
    public static final c0 w = new c0(15);

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public static final c0 f15216x = new c0(16);

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public static final c0 f15217y = new c0(17);

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public static final c0 f15218z = new c0(18);
    public static final c0 A = new c0(19);
    public static final c0 B = new c0(20);
    public static final c0 C = new c0(21);
    public static final c0 D = new c0(22);
    public static final c0 E = new c0(23);
    public static final c0 F = new c0(24);
    public static final c0 G = new c0(25);
    public static final c0 H = new c0(26);
    public static final c0 I = new c0(27);
    public static final c0 J = new c0(28);
    public static final c0 K = new c0(29);

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ c0(int i6) {
        super(1);
        this.f15219e = i6;
    }

    public final Boolean invoke(View view) {
        switch (this.f15219e) {
            case 3:
                gi.k.m(view, "it");
                return Boolean.valueOf(view instanceof ImageView);
            case 4:
                gi.k.m(view, "it");
                return Boolean.valueOf(!(view instanceof ImageView));
            case 5:
            default:
                gi.k.m(view, "it");
                return Boolean.valueOf(view instanceof ImageView);
            case 6:
                gi.k.m(view, "it");
                return Boolean.valueOf(!(view instanceof ImageView));
        }
    }

    public final Boolean invoke(ComponentKey componentKey) {
        switch (this.f15219e) {
            case 13:
                break;
            default:
                break;
        }
        return Boolean.valueOf(Objects.nonNull(componentKey));
    }

    @Override // um.c
    public final Boolean invoke(Object obj) {
        switch (this.f15219e) {
            case 5:
                return Boolean.valueOf(obj instanceof HoneyAppWidgetHostView);
            case 22:
                return Boolean.valueOf(obj instanceof WorkspaceCellLayoutContainer);
            case 23:
                return Boolean.valueOf(obj instanceof MinusOneEditContent);
            case 24:
                return Boolean.valueOf(obj instanceof SpannableView);
            case 25:
                return Boolean.valueOf(obj instanceof SpannableView);
            case 26:
                return Boolean.valueOf(obj instanceof SpannableView);
            case 27:
                return Boolean.valueOf(obj instanceof SpannableView);
            case 28:
                return Boolean.valueOf(obj instanceof SpannableView);
            default:
                return Boolean.valueOf(obj instanceof WorkspaceFastRecyclerView);
        }
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        mm.n nVar = mm.n.f17980a;
        int i6 = this.f15219e;
        switch (i6) {
            case 0:
                gi.k.m((fc.i) obj, "it");
                return nVar;
            case 1:
                gi.k.m((HoneyState) obj, "it");
                return Float.valueOf(0.0f);
            case 2:
                fc.i iVar = (fc.i) obj;
                gi.k.m(iVar, "it");
                return Boolean.valueOf(iVar instanceof fc.d);
            case 3:
                return invoke((View) obj);
            case 4:
                return invoke((View) obj);
            case 5:
                return invoke(obj);
            case 6:
                return invoke((View) obj);
            case 7:
                return invoke((View) obj);
            case 8:
                gi.k.m((cd.f) obj, "it");
                return ",";
            case 9:
                gi.k.m((AppItem) obj, "it");
                return nVar;
            case 10:
                cd.f fVar = (cd.f) obj;
                switch (i6) {
                    case 10:
                        gi.k.m(fVar, "it");
                        return nVar;
                    default:
                        gi.k.m(fVar, "it");
                        return nVar;
                }
            case 11:
                cd.f fVar2 = (cd.f) obj;
                switch (i6) {
                    case 10:
                        gi.k.m(fVar2, "it");
                        return nVar;
                    default:
                        gi.k.m(fVar2, "it");
                        return nVar;
                }
            case 12:
                return Boolean.valueOf(Objects.isNull((od.a) obj));
            case 13:
                return invoke((ComponentKey) obj);
            case 14:
                return Boolean.valueOf(((ItemData) obj).getType() != ItemType.FOLDER);
            case 15:
                return invoke((ComponentKey) obj);
            case 16:
                return Boolean.valueOf(Objects.isNull((LauncherActivityInfo) obj));
            case 17:
                ComponentKey componentKey = (ComponentKey) obj;
                gi.k.m(componentKey, "key");
                return componentKey.getComponentName().getPackageName();
            case 18:
                gi.k.m((View) obj, "it");
                return nVar;
            case 19:
                ee.b bVar = (ee.b) obj;
                gi.k.m(bVar, "it");
                return Boolean.valueOf(!gi.k.d(((MutableLiveData) bVar.f9707c.f24860a).getValue(), Boolean.TRUE));
            case 20:
                gi.k.m((ArrayList) obj, "<anonymous parameter 0>");
                return nVar;
            case 21:
                ItemGroupData itemGroupData = (ItemGroupData) obj;
                gi.k.m(itemGroupData, "it");
                return Integer.valueOf(itemGroupData.getRank());
            case 22:
                return invoke(obj);
            case 23:
                return invoke(obj);
            case 24:
                return invoke(obj);
            case 25:
                return invoke(obj);
            case 26:
                return invoke(obj);
            case 27:
                return invoke(obj);
            case 28:
                return invoke(obj);
            default:
                return invoke(obj);
        }
    }
}
