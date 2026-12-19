package i8;

import android.database.ContentObserver;
import android.os.Handler;
import com.honeyspace.common.Rune;
import com.honeyspace.common.log.LogTagBuildersKt;
import java.util.Collection;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class n extends ContentObserver {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ o f14158a;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n(o oVar, Handler handler) {
        super(handler);
        this.f14158a = oVar;
    }

    @Override // android.database.ContentObserver
    public final void onChange(boolean z2) {
        boolean z3;
        if (Rune.Companion.getSUPPORT_CAPTURED_BLUR()) {
            o oVar = this.f14158a;
            LogTagBuildersKt.info(oVar, "onChange selfChange = " + z2 + ", hasBeenResumed = " + oVar.e());
            oVar.f14174v = true;
            Collection collectionValues = oVar.f14163k.values();
            if (!(collectionValues instanceof Collection) || !collectionValues.isEmpty()) {
                Iterator it = collectionValues.iterator();
                while (true) {
                    if (!it.hasNext()) {
                        z3 = false;
                        break;
                    } else if (((j) it.next()).f14151h.getValue().equals(Float.valueOf(1.0f))) {
                        z3 = true;
                        break;
                    }
                }
            } else {
                z3 = false;
                break;
            }
            if (z3 && oVar.e()) {
                oVar.o(true, false);
                oVar.k();
            }
        }
    }
}
