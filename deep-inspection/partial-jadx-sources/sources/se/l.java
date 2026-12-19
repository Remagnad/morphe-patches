package se;

import android.graphics.drawable.Drawable;
import androidx.lifecycle.MutableLiveData;
import com.android.systemui.shared.recents.model.Task;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.data.SharedDataConstants;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import w8.h0;

/* JADX INFO: loaded from: classes2.dex */
public final class l extends kotlin.jvm.internal.k implements um.f {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ n f22506e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ee.b f22507h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l(n nVar, ee.b bVar) {
        super(3);
        this.f22506e = nVar;
        this.f22507h = bVar;
    }

    @Override // um.f
    public final Object invoke(Object obj, Object obj2, Object obj3) {
        List list = (List) obj;
        Drawable drawable = (Drawable) obj2;
        CharSequence charSequence = (CharSequence) obj3;
        gi.k.m(list, "requestedIds");
        gi.k.m(drawable, ParserConstants.ATTR_ICON);
        gi.k.m(charSequence, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
        n nVar = this.f22506e;
        ee.b bVar = nVar.f22518u;
        if (bVar == null) {
            gi.k.Z("taskData");
            throw null;
        }
        List list2 = bVar.f9705a;
        ArrayList arrayList = new ArrayList(cn.n.u0(list2, 10));
        Iterator it = list2.iterator();
        while (it.hasNext()) {
            arrayList.add(Integer.valueOf(((Task) it.next()).key.f4893id));
        }
        boolean zD = gi.k.d(arrayList, list);
        ee.b bVar2 = this.f22507h;
        if (zD) {
            h0 h0Var = bVar2.f9707c;
            nVar.a((MutableLiveData) h0Var.f24863d, (String) h0Var.f24862c, charSequence);
            nVar.f22519v.setIconData(drawable);
            nVar.l(nVar.w, charSequence, new a2.c(28, bVar2, nVar));
            nVar.f22521y.setText(charSequence);
        } else {
            List list3 = bVar2.f9705a;
            ArrayList arrayList2 = new ArrayList(cn.n.u0(list3, 10));
            Iterator it2 = list3.iterator();
            while (it2.hasNext()) {
                arrayList2.add(Integer.valueOf(((Task) it2.next()).key.f4893id));
            }
            LogTagBuildersKt.warn(nVar, "Skip to set icon and label : requestedIds = " + list + " != currentIds = " + arrayList + ", prevIds: " + arrayList2);
        }
        return mm.n.f17980a;
    }
}
