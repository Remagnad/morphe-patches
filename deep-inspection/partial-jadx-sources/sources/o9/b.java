package o9;

import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.net.Uri;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class b implements DialogInterface.OnClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f18617e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f18618h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f18619i;

    public /* synthetic */ b(int i6, Object obj, Object obj2) {
        this.f18617e = i6;
        this.f18618h = obj;
        this.f18619i = obj2;
    }

    @Override // android.content.DialogInterface.OnClickListener
    public final void onClick(DialogInterface dialogInterface, int i6) {
        int i10 = this.f18617e;
        Object obj = this.f18619i;
        Object obj2 = this.f18618h;
        switch (i10) {
            case 0:
                Context context = (Context) obj;
                gi.k.m((c) obj2, "this$0");
                gi.k.m(context, "$contextThemeWrapper");
                Intent intent = new Intent("android.settings.APPLICATION_DETAILS_SETTINGS");
                intent.addFlags(276824064);
                intent.addCategory("android.intent.category.DEFAULT");
                intent.setData(Uri.parse("package:" + context.getPackageName()));
                context.startActivity(intent);
                break;
            default:
                um.c cVar = (um.c) obj2;
                um.a aVar = (um.a) obj;
                gi.k.m(cVar, "$setEnableSearchForPlaces");
                gi.k.m(aVar, "$setPregrantBranchTipConfirmed");
                cVar.invoke(Boolean.TRUE);
                aVar.mo181invoke();
                break;
        }
    }
}
