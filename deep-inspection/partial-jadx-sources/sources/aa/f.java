package aa;

import android.content.Context;
import android.content.Intent;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.search.ui.honeypot.presentation.input.InputViewModel;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class f extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f268e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ g f269h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Context f270i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ f(g gVar, Context context, int i6) {
        super(1);
        this.f268e = i6;
        this.f269h = gVar;
        this.f270i = context;
    }

    public final void a(androidx.activity.result.a aVar) {
        Intent intent;
        String stringExtra;
        InputViewModel inputViewModel;
        Intent intent2;
        ArrayList<String> stringArrayListExtra;
        InputViewModel inputViewModel2;
        int i6 = this.f268e;
        boolean z2 = false;
        g gVar = this.f269h;
        Context context = this.f270i;
        switch (i6) {
            case 0:
                g.a(gVar, context);
                if ((aVar != null && aVar.f672e == -1) && (intent2 = aVar.f673h) != null && (stringArrayListExtra = intent2.getStringArrayListExtra("android.speech.extra.RESULTS")) != null) {
                    String str = stringArrayListExtra.get(0);
                    gi.k.l(str, "invoke$lambda$1$lambda$0");
                    if ((str.length() > 0) && (inputViewModel2 = gVar.f276l) != null) {
                        inputViewModel2.f6347i.a(str);
                    }
                }
                i9.c cVar = i9.c.f14208e;
                if (aVar != null && aVar.f672e == -1) {
                    z2 = true;
                }
                cVar.f(SALogging.Constants.Screen.HOME_QUICK_OPTIONS, z2 ? "SUCCESS" : "FAIL");
                break;
            default:
                g.a(gVar, context);
                if ((aVar != null && aVar.f672e == -1) && (intent = aVar.f673h) != null && (stringExtra = intent.getStringExtra("samsung.honeyboard.extra.RESULTS")) != null) {
                    if ((stringExtra.length() > 0) && (inputViewModel = gVar.f276l) != null) {
                        inputViewModel.f6347i.a(stringExtra);
                    }
                }
                i9.c cVar2 = i9.c.f14208e;
                if (aVar != null && aVar.f672e == -1) {
                    z2 = true;
                }
                cVar2.f(SALogging.Constants.Screen.HOME_QUICK_OPTIONS, z2 ? "SUCCESS" : "FAIL");
                break;
        }
    }

    @Override // um.c
    public final /* bridge */ /* synthetic */ Object invoke(Object obj) {
        mm.n nVar = mm.n.f17980a;
        switch (this.f268e) {
            case 0:
                a((androidx.activity.result.a) obj);
                break;
            default:
                a((androidx.activity.result.a) obj);
                break;
        }
        return nVar;
    }
}
