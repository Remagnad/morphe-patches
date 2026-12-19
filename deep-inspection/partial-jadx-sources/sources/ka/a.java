package ka;

import android.view.View;
import com.honeyspace.common.constants.ParserConstants;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class a implements View.OnLongClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f16219e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ q f16220h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ ha.e f16221i;

    public /* synthetic */ a(q qVar, ha.e eVar, int i6) {
        this.f16219e = i6;
        this.f16220h = qVar;
        this.f16221i = eVar;
    }

    @Override // android.view.View.OnLongClickListener
    public final boolean onLongClick(View view) {
        int i6 = this.f16219e;
        ha.e eVar = this.f16221i;
        q qVar = this.f16220h;
        switch (i6) {
            case 0:
                gi.k.m(qVar, "this$0");
                gi.k.m(eVar, "$appItem");
                la.b bVar = qVar.f16341t;
                if (bVar != null) {
                    gi.k.l(view, "it");
                    return bVar.a(view, eVar);
                }
                gi.k.Z("appListLongClickAction");
                throw null;
            default:
                gi.k.m(qVar, "this$0");
                gi.k.m(eVar, "$appListItem");
                la.b bVar2 = qVar.f16341t;
                if (bVar2 != null) {
                    gi.k.l(view, ParserConstants.ATTR_ICON);
                    return bVar2.a(view, eVar);
                }
                gi.k.Z("appListLongClickAction");
                throw null;
        }
    }
}
